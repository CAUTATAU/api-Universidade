from datetime import datetime, timedelta, timezone

import boto3
from botocore.exceptions import BotoCoreError, ClientError
from fastapi import status

from app.core.errors import ApiError

from app.core.config import settings

_dynamodb_resource = None


def _get_table():
    global _dynamodb_resource
    if _dynamodb_resource is None:
        _dynamodb_resource = boto3.resource("dynamodb", region_name=settings.AWS_REGION)
    return _dynamodb_resource.Table(settings.DYNAMODB_TABLE_NAME)


def save_session(phone: str, matricula: str, access_token: str) -> dict:
    now = datetime.now(timezone.utc)
    expires_at = int((now + timedelta(days=2)).timestamp())
    now_iso = now.isoformat()

    item = {
        "phone": phone,
        "matricula": matricula,
        "access_token": access_token,
        "login_state": "authenticated",
        "created_at": now_iso,
        "updated_at": now_iso,
        "expires_at": expires_at,
    }

    try:
        _get_table().put_item(Item=item)
    except (BotoCoreError, ClientError) as exc:
        raise ApiError(
            status.HTTP_502_BAD_GATEWAY,
            "DYNAMODB_INDISPONIVEL",
            "Nao foi possivel salvar a sessao do WhatsApp. Tente novamente.",
        ) from exc

    return item
