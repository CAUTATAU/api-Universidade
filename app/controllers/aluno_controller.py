from fastapi import APIRouter, Depends, Path
from sqlalchemy.orm import Session
from typing import List

from app.db.session import get_db
from app.core.security import get_current_user
from app.schemas.schemas import (
    AlunoOutput,
    AulaOutput,
    AvaliacaoOutput,
    NotaEmCursoOutput,
    DesempenhoOutput,
    DisciplinaOutput,
    ErroOutput,
    FrequenciaDisciplinaOutput,
    HistoricoPeriodoOutput,
    SincronizacaoOutput,
    SituacaoAcademicaOutput,
)
from app.services import aluno_service

router = APIRouter()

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
    description=(
        "Dados cadastrais vindos do UnifOR, o último período com notas no histórico e o "
        "semestre em andamento (deduzido da frequência)."
    ),
)
def perfil(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_perfil(db, int(current_user["sub"]))


@router.get(
    "/historico",
    response_model=List[HistoricoPeriodoOutput],
    responses=ERRO_ALUNO,
    summary="Histórico acadêmico completo",
    description=(
        "Todas as disciplinas já cursadas, agrupadas por período letivo (`ds_periodo`, ex: "
        "\"2022.1\"). Cada item traz o objeto `disciplina` aninhado, as notas parciais, a "
        "nota final, a média e a situação. [RF01]"
    ),
)
def historico(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_historico(db, int(current_user["sub"]))


@router.get(
    "/disciplinas",
    response_model=List[DisciplinaOutput],
    responses=ERRO_ALUNO,
    summary="Disciplinas do semestre corrente",
    description=(
        "Disciplinas em que o aluno está matriculado **agora**. Vêm da frequência, que é o "
        "único dado do UnifOR sobre o semestre em andamento — o histórico só ganha a linha "
        "da disciplina quando o período fecha.\n\n"
        "Por isso estas disciplinas ainda não têm nota: para notas, use `/aluno/desempenho`, "
        "que devolve o último período já lançado."
    ),
)
def disciplinas(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_disciplinas_semestre_corrente(db, int(current_user["sub"]))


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
        "Desempenho **mais recente** do aluno na disciplina informada — se ele cursou a "
        "mesma disciplina em mais de um período, vence o período maior.\n\n"
        "Atenção: o corpo é um `DesempenhoOutput`, **não** um `DisciplinaOutput` — o cadastro "
        "da disciplina fica no campo aninhado `disciplina`. [RF02]"
    ),
)
def disciplina_por_codigo(
    codigo: str = Path(..., examples=["T335"], description="Código da disciplina no UnifOR"),
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    return aluno_service.get_disciplina_por_codigo(db, int(current_user["sub"]), codigo)


@router.get(
    "/desempenho",
    response_model=List[DesempenhoOutput],
    responses=ERRO_ALUNO,
    summary="Desempenho no último período lançado",
    description=(
        "Notas, média, frequência, situação e risco de cada disciplina do **último período "
        "com notas no histórico** — que normalmente é o semestre anterior, não o que está em "
        "curso. O período de cada item vem em `ds_periodo`.\n\n"
        "Enquanto o semestre corrente não fecha, o UnifOR não lança nada dele no histórico; "
        "o que existe é a frequência (`/aluno/frequencia`). [RF03]"
    ),
)
def desempenho(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_desempenho_ultimo_periodo(db, int(current_user["sub"]))


@router.get(
    "/frequencia",
    response_model=List[FrequenciaDisciplinaOutput],
    responses=ERRO_ALUNO,
    summary="Frequência do semestre corrente",
    description=(
        "Faltas e presenças por disciplina no semestre corrente, com o detalhamento mês a "
        "mês. Uma disciplina com mais de um encontro semanal tem mais de uma turma no "
        "UnifOR: as turmas já vêm somadas aqui."
    ),
)
def frequencia(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_frequencia(db, int(current_user["sub"]))


@router.get(
    "/horarios",
    response_model=List[AulaOutput],
    responses=ERRO_ALUNO,
    summary="Grade de horários do semestre corrente",
    description=(
        "Aulas da semana com dia, horário de início e fim, turma e sala, vindas do Mapa de "
        "Disciplinas do UnifOR.\n\n"
        "Disciplinas sem horário fixo (EAD, atividades complementares) aparecem no fim da "
        "lista com `sem_horario_fixo: true` e dia/horário nulos — elas contam como matrícula, "
        "mas não ocupam lugar na grade."
    ),
)
def horarios(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_horarios(db, int(current_user["sub"]))


@router.get(
    "/notas",
    response_model=List[NotaEmCursoOutput],
    responses=ERRO_ALUNO,
    summary="Notas parciais do semestre corrente",
    description=(
        "Notas AV1/AV2/AV3 do semestre em andamento (tela \"Notas\" do UnifOR). É a fonte "
        "para \"como estou nesse semestre\": `/aluno/desempenho` traz o último período já "
        "fechado, não o atual. Avaliação ainda não lançada vem nula."
    ),
)
def notas(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_notas_em_curso(db, int(current_user["sub"]))


@router.get(
    "/calendario-avaliacoes",
    response_model=List[AvaliacaoOutput],
    responses=ERRO_ALUNO,
    summary="Datas de prova do semestre corrente",
    description=(
        "Datas de AV1/AV2/AV3 do semestre em andamento (tela \"Data das avaliações\"), "
        "ordenadas por data: as futuras primeiro (campo `futura=true`), depois as já "
        "realizadas, e por último as sem data marcada (`data_prova` nula). Para \"minhas "
        "próximas provas\", filtre `futura=true`; se nenhuma for futura, não há prova marcada."
    ),
)
def calendario_avaliacoes(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_avaliacoes(db, int(current_user["sub"]))


@router.get(
    "/situacao-academica",
    response_model=SituacaoAcademicaOutput,
    responses={
        **ERRO_AUTENTICACAO,
        404: {
            "model": ErroOutput,
            "description": "Aluno (`ALUNO_NAO_ENCONTRADO`) ou grade curricular ainda não "
                           "sincronizada (`SITUACAO_ACADEMICA_NAO_ENCONTRADA`)",
        },
    },
    summary="Situação acadêmica",
    description=(
        "Progresso no curso, calculado a partir da grade curricular e do histórico: carga "
        "obrigatória exigida vs obtida, carga optativa obtida, disciplinas aprovadas e "
        "pendentes.\n\n"
        "A carga **optativa exigida** vem `null`: o UnifOR ainda não expõe esse número "
        "(gap conhecido do schema). [RF04]"
    ),
)
def situacao_academica(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_situacao_academica(db, int(current_user["sub"]))


@router.get(
    "/sincronizacoes",
    response_model=List[SincronizacaoOutput],
    responses=ERRO_ALUNO,
    summary="Estado da última sincronização com o UnifOR",
    description=(
        "Última tentativa de cada tipo de sincronização (financeiro, histórico, fluxograma, "
        "frequência), com sucesso/erro e horário — serve para saber a idade do cache que "
        "alimenta as respostas."
    ),
)
def sincronizacoes(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    return aluno_service.get_sincronizacoes(db, int(current_user["sub"]))
