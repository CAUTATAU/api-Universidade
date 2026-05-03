from fastapi import APIRouter, Depends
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
    "/resumo",
    response_model=ResumoFinanceiroOutput,
    summary="Resumo financeiro do aluno",
    description="Retorna totais por status (pago, aberto, atrasado) e lista completa de mensalidades.",
)
def resumo(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return financeiro_service.get_resumo_financeiro(db, int(current_user["sub"]))
