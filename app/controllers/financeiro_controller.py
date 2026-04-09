from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from typing import List

from app.db.session import get_db
from app.core.security import get_current_user
from app.schemas.schemas import BoletoOutput, ResumoFinanceiroOutput
from app.services import financeiro_service

router = APIRouter()


@router.get("/boletos", response_model=List[BoletoOutput], summary="Todos os boletos do aluno")
def boletos(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """
    Endpoint 7 — Retorna todos os boletos (pagos, pendentes e vencidos).
    """
    return financeiro_service.get_boletos(db, int(current_user["sub"]))


@router.get("/boletos/pendentes", response_model=List[BoletoOutput], summary="Boletos pendentes")
def boletos_pendentes(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """
    Endpoint 8 — Retorna apenas os boletos com status pendente.
    """
    return financeiro_service.get_boletos_pendentes(db, int(current_user["sub"]))


@router.get("/resumo", response_model=ResumoFinanceiroOutput, summary="Resumo financeiro do aluno")
def resumo(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """
    Endpoint 9 — Retorna o resumo financeiro com totais pendentes e vencidos.
    """
    return financeiro_service.get_resumo_financeiro(db, int(current_user["sub"]))
