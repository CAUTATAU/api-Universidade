import json
import logging
from typing import Any, Dict

import boto3

from app.core.config import settings

logger = logging.getLogger(__name__)

_sqs_client = None


def _get_client():
    global _sqs_client
    if _sqs_client is None:
        _sqs_client = boto3.client("sqs", region_name=settings.AWS_REGION)
    return _sqs_client


def publish_whatsapp_message(payload: Dict[str, Any]) -> str:
    client = _get_client()
    response = client.send_message(
        QueueUrl=settings.SQS_QUEUE_URL,
        MessageBody=json.dumps(payload),
    )
    message_id: str = response["MessageId"]
    logger.info("Mensagem publicada no SQS. MessageId=%s", message_id)
    return message_id
