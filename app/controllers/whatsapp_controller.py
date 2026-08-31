from fastapi import APIRouter, Depends, status

from app.core.errors import ApiError
from fastapi.security import HTTPAuthorizationCredentials

from app.core.security import http_bearer, verify_token
from app.schemas.schemas import WhatsappSessionInput, WhatsappSessionOutput
from app.services import whatsapp_session_service

router = APIRouter()


@router.post(
    "/session",
    response_model=WhatsappSessionOutput,
    summary="Vincular telefone WhatsApp ao aluno autenticado",
    description="Salva a sessao autenticada do WhatsApp no DynamoDB usando o token Bearer do aluno.",
)
def create_whatsapp_session(
    dados: WhatsappSessionInput,
    credentials: HTTPAuthorizationCredentials = Depends(http_bearer),
):
    access_token = credentials.credentials
    current_user = verify_token(access_token)
    matricula = current_user.get("sub")

    if not matricula:
        raise ApiError(
            status.HTTP_401_UNAUTHORIZED,
            "TOKEN_SEM_MATRICULA",
            "Token sem matricula do usuario",
            headers={"WWW-Authenticate": "Bearer"},
        )

    session = whatsapp_session_service.save_session(
        phone=dados.phone,
        matricula=str(matricula),
        access_token=access_token,
    )

    return WhatsappSessionOutput(
        message="Sessao do WhatsApp salva com sucesso",
        phone=session["phone"],
        matricula=session["matricula"],
        expires_at=session["expires_at"],
    )
