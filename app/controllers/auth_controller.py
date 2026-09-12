from fastapi import APIRouter, BackgroundTasks, Depends, Request, status
from sqlalchemy.orm import Session

from app.core.config import settings
from app.core.errors import ApiError
from app.core.seguranca_http import (
    LimitadorDeTaxa,
    exigir_dentro_do_limite,
    ip_do_cliente,
)
from app.db.session import get_db
from app.schemas.schemas import ErroOutput, LoginInput, RegisterInput, TokenOutput
from app.scraping.sync_service import sincronizar_em_background
from app.services import auth_service

router = APIRouter()

# Cada login bate no portal da UNIFOR. Sem teto, a API vira proxy de forca
# bruta contra a universidade - e as tentativas saem do nosso IP.
_limite_por_matricula = LimitadorDeTaxa(
    settings.LOGIN_TENTATIVAS_POR_MATRICULA, settings.LOGIN_JANELA_MATRICULA_SEGUNDOS)
_limite_por_ip = LimitadorDeTaxa(
    settings.LOGIN_TENTATIVAS_POR_IP, settings.LOGIN_JANELA_IP_SEGUNDOS)


@router.post(
    "/login",
    response_model=TokenOutput,
    responses={
        401: {"model": ErroOutput, "description": "Matrícula ou senha incorretos (`CREDENCIAIS_INVALIDAS`)"},
        429: {"model": ErroOutput, "description": "Tentativas demais em pouco tempo (`MUITAS_TENTATIVAS`)"},
        502: {"model": ErroOutput, "description": "UnifOR Online fora do ar (`UNIFOR_INDISPONIVEL`)"},
    },
    summary="Login e geração de token JWT",
    description=(
        "Autentica a matrícula e a senha **no UnifOR Online** e devolve o Bearer Token da "
        "aplicação com os dados do aluno. Não existe senha armazenada nesta API.\n\n"
        "Depois de responder, dispara em segundo plano a sincronização do histórico, "
        "fluxograma, frequência e financeiro do aluno — a resposta do login não espera por isso."
    ),
)
def login(
    dados: LoginInput,
    tarefas: BackgroundTasks,
    request: Request,
    db: Session = Depends(get_db),
):
    exigir_dentro_do_limite(
        [
            (_limite_por_matricula, f"matricula:{dados.matricula}"),
            (_limite_por_ip, f"ip:{ip_do_cliente(request)}"),
        ],
        "MUITAS_TENTATIVAS",
        "Tentativas de login demais em pouco tempo. Espere um minuto e tente de novo.",
    )

    token = auth_service.login_aluno(db, dados)
    # a senha fica só em memória, o tempo da tarefa; nada dela vai para o banco
    tarefas.add_task(sincronizar_em_background, dados.matricula, dados.senha)
    return token


@router.post(
    "/register",
    responses={410: {"model": ErroOutput, "description": "Cadastro desativado (`CADASTRO_DESATIVADO`)"}},
    summary="Cadastrar novo aluno (desativado)",
    description=(
        "Mantido apenas para não quebrar clientes antigos. O cadastro agora vem do UnifOR "
        "Online no primeiro login, então não há mais registro local com senha."
    ),
    status_code=410,
)
def register(dados: RegisterInput):
    raise ApiError(
        status.HTTP_410_GONE,
        "CADASTRO_DESATIVADO",
        "O cadastro agora e feito automaticamente no primeiro login com a matricula do UnifOR.",
    )
