import logging
from datetime import datetime, timedelta, timezone

import boto3
from botocore.exceptions import BotoCoreError, ClientError
from fastapi import status

from app.core.errors import ApiError

from app.core.config import settings

logger = logging.getLogger(__name__)

_dynamodb_resource = None


def _get_table():
    global _dynamodb_resource
    if _dynamodb_resource is None:
        _dynamodb_resource = boto3.resource("dynamodb", region_name=settings.AWS_REGION)
    return _dynamodb_resource.Table(settings.DYNAMODB_TABLE_NAME)


def remover_sessoes(matricula: str) -> list[str]:
    """Apaga toda vinculacao telefone -> matricula deste aluno.

    Sem parametro de telefone de proposito: quem perdeu o aparelho ou trocou de
    numero nao sabe sob qual telefone a vinculacao ficou, e o caso perigoso e
    justamente alguem ter vinculado outro numero a matricula dele.

    A tabela tem `phone` como unica chave, entao a busca por matricula e um
    scan com filtro. Ela guarda uma linha por aluno logado - dezenas, nao
    milhares -, entao isso e barato; se um dia crescer, o certo e um indice
    secundario por matricula.
    """
    tabela = _get_table()
    try:
        resposta = tabela.scan(
            FilterExpression="matricula = :m",
            ExpressionAttributeValues={":m": str(matricula)},
            ProjectionExpression="phone",
        )
        telefones = [item["phone"] for item in resposta.get("Items", []) if item.get("phone")]
        for phone in telefones:
            tabela.delete_item(Key={"phone": phone})
    except (BotoCoreError, ClientError) as exc:
        # sem isto, um AccessDenied da role vira a mesma mensagem generica de um
        # timeout - e diagnosticar exige reproduzir a chamada por fora
        logger.error("falha ao remover sessao da matricula %s: %s", matricula, exc)
        raise ApiError(
            status.HTTP_502_BAD_GATEWAY,
            "DYNAMODB_INDISPONIVEL",
            "Nao foi possivel remover a sessao do WhatsApp. Tente novamente.",
        ) from exc

    return telefones


def save_session(phone: str, matricula: str, access_token: str) -> dict:
    """Grava a sessao telefone -> matricula + token, com validade de um dia.

    O TTL do DynamoDB apaga o item sozinho depois de WHATSAPP_SESSION_TTL_HORAS
    (24h por padrao), e o `expires_at` deixa a data explicita para quem le antes
    da varredura do TTL acontecer. Expirar todo dia forca o aluno a refazer o
    login pelo link, e cada login ressincroniza os dados do UnifOR - o cache
    nunca fica mais de um dia velho para quem usa o WhatsApp.
    """
    now = datetime.now(timezone.utc)
    expires_at = int((now + timedelta(hours=settings.WHATSAPP_SESSION_TTL_HORAS)).timestamp())
    now_iso = now.isoformat()

    item = {
        "phone": phone,
        "matricula": matricula,
        "access_token": access_token,
        "login_state": "authenticated",
        "created_at": now_iso,
        "updated_at": now_iso,
        "expires_at": expires_at,
        "ttl_horas": settings.WHATSAPP_SESSION_TTL_HORAS,
    }

    try:
        _get_table().put_item(Item=item)
    except (BotoCoreError, ClientError) as exc:
        logger.error("falha ao salvar sessao do telefone %s: %s", phone, exc)
        raise ApiError(
            status.HTTP_502_BAD_GATEWAY,
            "DYNAMODB_INDISPONIVEL",
            "Nao foi possivel salvar a sessao do WhatsApp. Tente novamente.",
        ) from exc

    return item
