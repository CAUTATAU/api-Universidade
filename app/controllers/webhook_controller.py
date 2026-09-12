import hmac
import logging
from typing import Any, Dict

from fastapi import APIRouter, Body, Header, Request

from app.core.errors import ApiError

from app.core.config import settings
from app.core.seguranca_http import (
    LimitadorDeTaxa,
    exigir_dentro_do_limite,
    exigir_origem_permitida,
)
from app.schemas.webhook_schemas import WhatsappMessageEvent
from app.services import sqs_service

logger = logging.getLogger(__name__)

router = APIRouter(prefix="/webhook")

# uma mensagem no webhook custa uma chamada ao agente (e ao Bedrock); o teto
# existe para o caso de o segredo vazar, nao para limitar o uso normal - o pico
# medido em uso real foi 6 por minuto
_limite_webhook = LimitadorDeTaxa(settings.WEBHOOK_REQUISICOES_POR_MINUTO, 60)


@router.post(
    "/whatsapp",
    summary="Receber webhook do Evolution API",
    description="Recebe eventos do Evolution API, filtra mensagens de texto e publica na fila SQS.",
    tags=["Webhook"],
)
def whatsapp_webhook(
    request: Request,
    body: Dict[str, Any] = Body(...),
    x_webhook_secret: str = Header(default=""),
):
    # quem nao vem da maquina da Evolution nem chega a ser autenticado: o
    # segredo e compartilhado e ja circulou em arquivo, a origem nao
    exigir_origem_permitida(request, settings.WEBHOOK_IPS_PERMITIDOS, "ORIGEM_NAO_AUTORIZADA")
    exigir_dentro_do_limite(
        [(_limite_webhook, "webhook")],
        "MUITAS_REQUISICOES",
        "Requisicoes demais no webhook",
    )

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
