from fastapi import APIRouter, Depends

from app.core.errors import ApiError
from sqlalchemy.orm import Session
from typing import List

from app.db.session import get_db
from app.core.security import get_current_user
from app.schemas.schemas import FinanceiroOutput, ResumoFinanceiroOutput
from app.services import financeiro_service

router = APIRouter()


@router.get(
    "/mensalidades",
    response_model=List[FinanceiroOutput],
    summary="Todas as mensalidades do aluno",
    description="Retorna todas as mensalidades (pagas, em aberto e atrasadas), ordenadas da mais recente.",
)
def mensalidades(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return financeiro_service.get_mensalidades(db, int(current_user["sub"]))


@router.get(
    "/mensalidades/pendentes",
    response_model=List[FinanceiroOutput],
    summary="Mensalidades pendentes",
    description="Retorna apenas as mensalidades com status 'Em aberto' ou 'Atrasado'.",
)
def mensalidades_pendentes(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return financeiro_service.get_mensalidades_pendentes(db, int(current_user["sub"]))


@router.get(
    "/proximo-vencimento",
    response_model=FinanceiroOutput,
    summary="Próximo vencimento financeiro",
    description="Retorna o próximo boleto não pago do aluno autenticado.",
)
def proximo_vencimento(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    boleto = financeiro_service.obter_proximo_vencimento(db, int(current_user["sub"]))
    if not boleto:
        raise ApiError(404, "SEM_MENSALIDADE_EM_ABERTO", "Nenhuma mensalidade em aberto encontrada")
    return boleto


@router.get(
    "/resumo",
    response_model=ResumoFinanceiroOutput,
    summary="Resumo financeiro do aluno",
    description="Retorna totais por status (pago, aberto, atrasado) e lista completa de mensalidades.",
)
def resumo(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return financeiro_service.get_resumo_financeiro(db, int(current_user["sub"]))
