"""
Autenticacao delegada ao UnifOR Online.

Nao existe mais senha no banco: `/auth/login` valida a credencial no portal da
UNIFOR e, se ela for aceita, cria/atualiza o aluno e emite o JWT proprio da
aplicacao. O contrato do endpoint (entrada, resposta e formato de erro) e o
mesmo de antes - so a implementacao mudou.
"""
from __future__ import annotations

import logging

import requests
from fastapi import status
from sqlalchemy.orm import Session

from app.core.errors import ApiError
from app.core.security import create_access_token
from app.models.models import Aluno
from app.schemas.schemas import AlunoBasicInfo, LoginInput, TokenOutput
from app.scraping import sync_service
from app.scraping.unifor_client import UniforAuthError

logger = logging.getLogger(__name__)


def autenticar_no_unifor(matricula: int, senha: str):
    """Faz login no UnifOR e devolve a sessao autenticada.

    Traduz os erros do portal para o formato de erro da API: credencial
    recusada vira 401 (mesma mensagem de sempre, para o front nao mudar) e
    portal fora do ar vira 502 - que e diferente de "senha errada" e nao deve
    fazer o usuario achar que digitou errado.
    """
    try:
        return sync_service.unifor_client.login(str(matricula), senha)
    except UniforAuthError as exc:
        logger.info("login recusado pelo UnifOR para a matricula %s: %s", matricula, exc)
        raise ApiError(
            status.HTTP_401_UNAUTHORIZED,
            "CREDENCIAIS_INVALIDAS",
            "Matrícula ou senha incorretos",
        ) from exc
    except (requests.RequestException, ValueError) as exc:
        logger.warning("UnifOR indisponivel no login da matricula %s: %s", matricula, exc)
        raise ApiError(
            status.HTTP_502_BAD_GATEWAY,
            "UNIFOR_INDISPONIVEL",
            "Nao foi possivel falar com o UnifOR Online. Tente novamente em instantes.",
        ) from exc


def login_aluno(db: Session, dados: LoginInput) -> TokenOutput:
    sessao = autenticar_no_unifor(dados.matricula, dados.senha)

    try:
        aluno = sync_service.upsert_aluno(db, sessao, dados.matricula)
        db.commit()
    except Exception as exc:
        # credencial ja foi aceita; se o cadastro nao respondeu, seguimos com o
        # que o banco tem - so falha se for o primeiro login deste aluno
        db.rollback()
        logger.warning("nao consegui atualizar o cadastro da matricula %s: %s", dados.matricula, exc)
        aluno = db.get(Aluno, dados.matricula)
        if aluno is None:
            raise ApiError(
                status.HTTP_502_BAD_GATEWAY,
                "UNIFOR_INDISPONIVEL",
                "Nao foi possivel carregar seus dados no UnifOR. Tente novamente em instantes.",
            ) from exc

    token = create_access_token(data={
        "sub": str(aluno.nr_matricula),
        "nome": aluno.nm_pessoa,
        "curso": aluno.nm_curso or "",
    })
    return TokenOutput(
        access_token=token,
        aluno=AlunoBasicInfo(
            matricula=aluno.nr_matricula,
            nome=aluno.nm_pessoa,
            curso=aluno.nm_curso or "",
        ),
    )
