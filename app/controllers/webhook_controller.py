import hmac
import logging
from typing import Any, Dict

from fastapi import APIRouter, Header, Body

from app.core.errors import ApiError

from app.core.config import settings
from app.schemas.webhook_schemas import WhatsappMessageEvent
from app.services import sqs_service

logger = logging.getLogger(__name__)

router = APIRouter(prefix="/webhook")


@router.post(
    "/whatsapp",
    summary="Receber webhook do Evolution API",
    description="Recebe eventos do Evolution API, filtra mensagens de texto e publica na fila SQS.",
    tags=["Webhook"],
)
def whatsapp_webhook(
    body: Dict[str, Any] = Body(...),
    x_webhook_secret: str = Header(default=""),
):
    if not x_webhook_secret or not hmac.compare_digest(
        x_webhook_secret, settings.WEBHOOK_SECRET
    ):
        raise ApiError(401, "WEBHOOK_SECRET_INVALIDO", "Header X-Webhook-Secret ausente ou incorreto")

    event = body.get("event")
    message_type = body.get("data", {}).get("messageType")

    if event != "messages.upsert":
        return {"status": "ignored", "reason": f"event={event}"}

    if message_type != "conversation":
        return {"status": "ignored", "reason": f"messageType={message_type}"}

    try:
        data = body["data"]
        phone = data["key"]["remoteJid"].replace("@s.whatsapp.net", "")
        message = data["message"]["conversation"]
        instance = body.get("instance", "")
        timestamp = str(data.get("messageTimestamp", ""))
        evolution_message_id = data["key"]["id"]
    except KeyError as exc:
        logger.warning("Payload do webhook com campo ausente: %s", exc)
        raise ApiError(422, "PAYLOAD_INCOMPLETO", f"Campo ausente no payload: {exc}")

    event_payload = WhatsappMessageEvent(
        phone=phone,
        message=message,
        instance=instance,
        timestamp=timestamp,
        evolution_message_id=evolution_message_id,
    )

    try:
        message_id = sqs_service.publish_whatsapp_message(event_payload.model_dump())
    except Exception as exc:
        logger.error("Falha ao publicar mensagem no SQS: %s", exc)
        raise ApiError(500, "FALHA_AO_PUBLICAR_NA_FILA", "Erro interno ao publicar na fila")

    return {"status": "queued", "message_id": message_id}
