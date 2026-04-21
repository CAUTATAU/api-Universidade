from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from typing import List

from app.db.session import get_db
from app.core.security import get_current_user
from app.schemas.schemas import (
    AlunoOutput,
    DesempenhoOutput,
    DisciplinaOutput,
    HistoricoSemestreOutput,
    SituacaoAcademicaOutput,
)
from app.services import aluno_service

router = APIRouter()


@router.get(
    "/perfil",
    response_model=AlunoOutput,
    summary="Perfil do aluno autenticado",
    description="Retorna os dados cadastrais do aluno logado.",
)
def perfil(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_perfil(db, int(current_user["sub"]))


@router.get(
    "/historico",
    response_model=List[HistoricoSemestreOutput],
    summary="Histórico acadêmico completo",
    description="Retorna todas as disciplinas cursadas, agrupadas por semestre letivo. [RF01]",
)
def historico(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_historico(db, int(current_user["sub"]))


@router.get(
    "/disciplinas/{codigo}",
    response_model=DesempenhoOutput,
    summary="Desempenho em uma disciplina específica",
    description="Retorna notas, frequência e situação do aluno em uma disciplina pelo código. [RF02]",
)
def disciplina_por_codigo(
    codigo: str,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    return aluno_service.get_disciplina_por_codigo(db, int(current_user["sub"]), codigo)


@router.get(
    "/disciplinas",
    response_model=List[DisciplinaOutput],
    summary="Disciplinas do semestre atual",
    description="Retorna as disciplinas em que o aluno está matriculado no semestre atual.",
)
def disciplinas(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_disciplinas_semestre_atual(db, int(current_user["sub"]))


@router.get(
    "/desempenho",
    response_model=List[DesempenhoOutput],
    summary="Desempenho no semestre atual",
    description="Retorna notas, frequência e risco de reprovação de cada disciplina do semestre atual. [RF03]",
)
def desempenho(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_desempenho_semestre_atual(db, int(current_user["sub"]))


@router.get(
    "/horarios",
    summary="Grade de horários do semestre atual",
    description="Retorna os horários das disciplinas do semestre atual com datas de provas.",
)
def horarios(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_horarios(db, int(current_user["sub"]))


@router.get(
    "/calendario-avaliacoes",
    summary="Calendário de avaliações",
    description="Retorna as datas de AV1, AV2 e AV3 de todas as disciplinas do semestre atual, ordenadas por data. [RF05]",
)
def calendario_avaliacoes(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_calendario_avaliacoes(db, int(current_user["sub"]))


@router.get(
    "/situacao-academica",
    response_model=SituacaoAcademicaOutput,
    summary="Situação acadêmica",
    description="Retorna a carga horária obtida vs exigida (obrigatória e optativa) com percentual de progresso. [RF04]",
)
def situacao_academica(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_situacao_academica(db, int(current_user["sub"]))
