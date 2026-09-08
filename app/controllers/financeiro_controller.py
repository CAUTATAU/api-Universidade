from fastapi import APIRouter, Depends

from app.core.errors import ApiError
from sqlalchemy.orm import Session
from typing import List

from app.db.session import get_db
from app.core.security import get_current_user
from app.schemas.schemas import ErroOutput, FinanceiroOutput, ResumoFinanceiroOutput
from app.services import financeiro_service

router = APIRouter()

ERRO_ALUNO = {
    401: {"model": ErroOutput, "description": "Token ausente, inválido ou expirado (`TOKEN_INVALIDO`)"},
    404: {"model": ErroOutput, "description": "Aluno não encontrado (`ALUNO_NAO_ENCONTRADO`)"},
}


@router.get(
    "/mensalidades",
    response_model=List[FinanceiroOutput],
    responses=ERRO_ALUNO,
    summary="Todos os títulos financeiros do aluno",
    description=(
        "Títulos do extrato do UnifOR (mensalidade, processo, negociação), abertos e baixados, "
        "do vencimento mais recente para o mais antigo."
    ),
)
def mensalidades(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return financeiro_service.get_mensalidades(db, int(current_user["sub"]))


@router.get(
    "/mensalidades/pendentes",
    response_model=List[FinanceiroOutput],
    responses=ERRO_ALUNO,
    summary="Títulos em aberto",
    description=(
        "Apenas os títulos com situação `Aberto` no UnifOR. Título vencido é um aberto com "
        "`vencimento` no passado — não existe status `Atrasado` no extrato."
    ),
)
def mensalidades_pendentes(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return financeiro_service.get_mensalidades_pendentes(db, int(current_user["sub"]))


@router.get(
    "/proximo-vencimento",
    response_model=FinanceiroOutput,
    responses={**ERRO_ALUNO, 404: {"model": ErroOutput, "description": "Aluno (`ALUNO_NAO_ENCONTRADO`) ou nenhum título em aberto (`SEM_MENSALIDADE_EM_ABERTO`)"}},
    summary="Próximo vencimento financeiro",
    description="Título em aberto com o vencimento mais próximo, incluindo os já vencidos.",
)
def proximo_vencimento(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    titulo = financeiro_service.obter_proximo_vencimento(db, int(current_user["sub"]))
    if not titulo:
        raise ApiError(404, "SEM_MENSALIDADE_EM_ABERTO", "Nenhum título em aberto encontrado")
    return titulo


@router.get(
    "/resumo",
    response_model=ResumoFinanceiroOutput,
    responses=ERRO_ALUNO,
    summary="Resumo financeiro do aluno",
    description="Total em aberto (soma de `vl_a_pagar`), total pago (soma de `vl_titulo` dos baixados), contagens e a lista completa.",
)
def resumo(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return financeiro_service.get_resumo_financeiro(db, int(current_user["sub"]))
