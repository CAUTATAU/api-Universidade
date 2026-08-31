from fastapi import APIRouter, Depends, Path
from sqlalchemy.orm import Session
from typing import List

from app.db.session import get_db
from app.core.security import get_current_user
from app.schemas.schemas import (
    AlunoOutput,
    AvaliacaoOutput,
    DesempenhoOutput,
    DisciplinaOutput,
    ErroOutput,
    HistoricoSemestreOutput,
    HorarioOutput,
    SituacaoAcademicaOutput,
)
from app.services import aluno_service

router = APIRouter()

# Respostas de erro documentadas em todas as rotas autenticadas
ERRO_AUTENTICACAO = {
    401: {"model": ErroOutput, "description": "Token ausente, inválido ou expirado (`TOKEN_INVALIDO`)"},
}
ERRO_ALUNO = {
    **ERRO_AUTENTICACAO,
    404: {"model": ErroOutput, "description": "Aluno não encontrado (`ALUNO_NAO_ENCONTRADO`)"},
}


@router.get(
    "/perfil",
    response_model=AlunoOutput,
    responses=ERRO_ALUNO,
    summary="Perfil do aluno autenticado",
    description="Retorna os dados cadastrais do aluno logado.",
)
def perfil(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_perfil(db, int(current_user["sub"]))


@router.get(
    "/historico",
    response_model=List[HistoricoSemestreOutput],
    responses=ERRO_ALUNO,
    summary="Histórico acadêmico completo",
    description=(
        "Retorna todas as disciplinas cursadas, agrupadas por semestre letivo. "
        "Cada item traz o objeto `disciplina` aninhado. [RF01]"
    ),
)
def historico(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_historico(db, int(current_user["sub"]))


@router.get(
    "/disciplinas",
    response_model=List[DisciplinaOutput],
    responses=ERRO_ALUNO,
    summary="Disciplinas do semestre atual",
    description=(
        "Retorna as disciplinas do semestre atual do aluno. Devolve o **cadastro** da "
        "disciplina (código, nome, professor, horário, carga horária, datas de prova) — "
        "sem notas. Para notas use `/aluno/desempenho`."
    ),
)
def disciplinas(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_disciplinas_semestre_atual(db, int(current_user["sub"]))


@router.get(
    "/disciplinas/{codigo}",
    response_model=DesempenhoOutput,
    responses={
        **ERRO_AUTENTICACAO,
        404: {
            "model": ErroOutput,
            "description": "Aluno (`ALUNO_NAO_ENCONTRADO`) ou disciplina não cursada por ele "
                           "(`DISCIPLINA_NAO_ENCONTRADA`)",
        },
    },
    summary="Desempenho do aluno em uma disciplina",
    description=(
        "Retorna **desempenho** (notas, frequência, situação, risco) do aluno na disciplina "
        "informada, com o cadastro da disciplina no campo aninhado `disciplina`.\n\n"
        "Atenção: o corpo é um `DesempenhoOutput`, **não** um `DisciplinaOutput` — os dados "
        "da disciplina ficam em `disciplina.codDisciplina`, `disciplina.nome`, "
        "`disciplina.professor`, `disciplina.horario` etc. [RF02]"
    ),
)
def disciplina_por_codigo(
    codigo: str = Path(..., examples=["T335R"], description="Código da disciplina"),
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    return aluno_service.get_disciplina_por_codigo(db, int(current_user["sub"]), codigo)


@router.get(
    "/desempenho",
    response_model=List[DesempenhoOutput],
    responses=ERRO_ALUNO,
    summary="Desempenho no semestre atual",
    description=(
        "Retorna notas, frequência, faltas, situação e risco de reprovação de cada disciplina "
        "do semestre atual. A carga horária vem em `disciplina.carga_horaria`. [RF03]"
    ),
)
def desempenho(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_desempenho_semestre_atual(db, int(current_user["sub"]))


@router.get(
    "/horarios",
    response_model=List[HorarioOutput],
    responses=ERRO_ALUNO,
    summary="Grade de horários do semestre atual",
    description=(
        "Grade do semestre atual: `disciplina` (nome), `codigo`, `horario`, `professor`, "
        "`tipo_avaliacao` e as datas de prova. Note que aqui o nome vem em `disciplina` e o "
        "código em `codigo` — diferente de `/aluno/disciplinas`, que usa `nome` e `codDisciplina`."
    ),
)
def horarios(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_horarios(db, int(current_user["sub"]))


@router.get(
    "/calendario-avaliacoes",
    response_model=List[AvaliacaoOutput],
    responses=ERRO_ALUNO,
    summary="Calendário de avaliações",
    description=(
        "Datas de AV1, AV2 e AV3 das disciplinas do semestre atual, ordenadas pela data da AV1. "
        "Mesma convenção de nomes de `/aluno/horarios`: `disciplina` (nome) e `codigo`. [RF05]"
    ),
)
def calendario_avaliacoes(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_calendario_avaliacoes(db, int(current_user["sub"]))


@router.get(
    "/situacao-academica",
    response_model=SituacaoAcademicaOutput,
    responses={
        **ERRO_AUTENTICACAO,
        404: {
            "model": ErroOutput,
            "description": "Aluno (`ALUNO_NAO_ENCONTRADO`) ou situação não cadastrada "
                           "(`SITUACAO_ACADEMICA_NAO_ENCONTRADA`)",
        },
    },
    summary="Situação acadêmica",
    description=(
        "Carga horária obtida vs exigida (obrigatória e optativa) com percentual de progresso. [RF04]"
    ),
)
def situacao_academica(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_situacao_academica(db, int(current_user["sub"]))
