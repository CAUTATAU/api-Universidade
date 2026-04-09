from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from typing import List

from app.db.session import get_db
from app.core.security import get_current_user
from app.schemas.schemas import AlunoOutput, NotaOutput, DisciplinaOutput
from app.services import aluno_service

router = APIRouter()


@router.get("/perfil", response_model=AlunoOutput, summary="Perfil do aluno autenticado")
def perfil(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """
    Endpoint 3 — Retorna os dados do perfil do aluno logado.
    """
    return aluno_service.get_perfil(db, int(current_user["sub"]))


@router.get("/notas", response_model=List[NotaOutput], summary="Notas do aluno")
def notas(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """
    Endpoint 4 — Retorna todas as notas do aluno por disciplina.
    """
    return aluno_service.get_notas(db, int(current_user["sub"]))


@router.get("/disciplinas", response_model=List[DisciplinaOutput], summary="Disciplinas matriculadas")
def disciplinas(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """
    Endpoint 5 — Retorna as disciplinas em que o aluno está matriculado.
    """
    return aluno_service.get_disciplinas(db, int(current_user["sub"]))


@router.get("/horarios", summary="Grade de horários do aluno")
def horarios(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """
    Endpoint 6 — Retorna a grade de horários das disciplinas cursando.
    """
    return aluno_service.get_horarios(db, int(current_user["sub"]))
