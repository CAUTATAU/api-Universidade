from pydantic import BaseModel


class WhatsappMessageEvent(BaseModel):
    phone: str
    message: str
    instance: str
    timestamp: str
    evolution_message_id: str
