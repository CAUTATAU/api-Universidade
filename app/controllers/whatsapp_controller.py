from fastapi import APIRouter, Depends, status

from app.core.errors import ApiError
from fastapi.security import HTTPAuthorizationCredentials

from app.core.security import http_bearer, verify_token
from app.schemas.schemas import (
    ErroOutput,
    WhatsappSessionInput,
    WhatsappSessionOutput,
    WhatsappSessionRemovidaOutput,
)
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


@router.delete(
    "/session",
    response_model=WhatsappSessionRemovidaOutput,
    responses={
        401: {"model": ErroOutput, "description": "Token ausente, invalido ou expirado (`TOKEN_INVALIDO`)"},
        502: {"model": ErroOutput, "description": "DynamoDB indisponivel (`DYNAMODB_INDISPONIVEL`)"},
    },
    summary="Desvincular o WhatsApp da matricula",
    description=(
        "Remove **todas** as vinculacoes telefone -> matricula do aluno autenticado. Depois "
        "disso, uma mensagem no WhatsApp volta a receber o link de login.\n\n"
        "Nao recebe telefone: quem trocou de numero ou perdeu o aparelho nao sabe sob qual "
        "telefone a vinculacao ficou — e o caso que importa e justamente desfazer um vinculo "
        "que outra pessoa criou. So apaga vinculo da propria matricula do token."
    ),
)
def remover_whatsapp_session(
    credentials: HTTPAuthorizationCredentials = Depends(http_bearer),
):
    current_user = verify_token(credentials.credentials)
    matricula = current_user.get("sub")

    if not matricula:
        raise ApiError(
            status.HTTP_401_UNAUTHORIZED,
            "TOKEN_SEM_MATRICULA",
            "Token sem matricula do usuario",
            headers={"WWW-Authenticate": "Bearer"},
        )

    telefones = whatsapp_session_service.remover_sessoes(str(matricula))
    return WhatsappSessionRemovidaOutput(
        message=("Vinculacao removida" if telefones else "Nenhuma vinculacao ativa para esta matricula"),
        matricula=str(matricula),
        telefones_removidos=telefones,
    )
