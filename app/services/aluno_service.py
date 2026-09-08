"""
Leitura dos dados academicos ja sincronizados do UnifOR.

Nada aqui chama o portal: tudo sai do cache que app/scraping/sync_service.py
popula. "Periodo atual" e o maior cd_periodo que o aluno tem no historico.
"""
from __future__ import annotations

from collections import defaultdict
from typing import Optional

from fastapi import status
from sqlalchemy import func, select
from sqlalchemy.orm import Session, joinedload

from app.core.errors import ApiError
from app.models.models import (
    Aluno,
    Desempenho,
    Disciplina,
    FrequenciaMensal,
    GradeCurricular,
    SincronizacaoLog,
)
from app.schemas.schemas import (
    AlunoOutput,
    DesempenhoOutput,
    DisciplinaOutput,
    FrequenciaDisciplinaOutput,
    FrequenciaMesOutput,
    HistoricoPeriodoOutput,
    SituacaoAcademicaOutput,
)

# st_historico do UnifOR por extenso
SITUACAO_POR_STATUS = {
    "APR": "Aprovado",
    "REP": "Reprovado",
    "REF": "Reprovado por falta",
    "TRC": "Trancado",
    "CUR": "Cursando",
}

_STATUS_CONCLUIDOS = ("APR", "REP", "REF", "TRC")


def _get_aluno(db: Session, nr_matricula: int) -> Aluno:
    aluno = db.get(Aluno, nr_matricula)
    if not aluno:
        raise ApiError(status.HTTP_404_NOT_FOUND, "ALUNO_NAO_ENCONTRADO", "Aluno não encontrado")
    return aluno


def _periodo_atual(db: Session, nr_matricula: int) -> Optional[int]:
    return db.execute(
        select(func.max(Desempenho.cd_periodo)).where(Desempenho.nr_matricula == nr_matricula)
    ).scalar()


def _calcular_risco(d: Desempenho) -> Optional[str]:
    """Risco de reprovacao para disciplina ainda em andamento.

    Disciplina ja encerrada (APR/REP/REF/TRC) nao tem risco a calcular.
    Frequencia abaixo de 75% ja reprova por falta, entao vira ALTO direto.
    """
    if d.st_historico in _STATUS_CONCLUIDOS:
        return None

    if d.pc_frequencia is not None and d.pc_frequencia < 75:
        return "ALTO"

    notas = [float(n) for n in (d.nota_parcial1, d.nota_parcial2, d.nota_final) if n is not None]
    if not notas:
        return None

    media = sum(notas) / len(notas)
    if media < 5.0:
        return "ALTO"
    if media < 7.0:
        return "MÉDIO"
    return "BAIXO"


def _to_desempenho_output(d: Desempenho) -> DesempenhoOutput:
    return DesempenhoOutput(
        disciplina=DisciplinaOutput.model_validate(d.disciplina),
        cd_periodo=d.cd_periodo,
        ds_periodo=d.ds_periodo,
        nota_parcial1=d.nota_parcial1,
        nota_parcial2=d.nota_parcial2,
        nota_final=d.nota_final,
        media=d.media,
        pc_frequencia=d.pc_frequencia,
        st_historico=d.st_historico,
        situacao=SITUACAO_POR_STATUS.get(d.st_historico or "", d.st_historico),
        risco_reprovacao=_calcular_risco(d),
    )


def _desempenhos(db: Session, nr_matricula: int, cd_periodo: Optional[int] = None) -> list[Desempenho]:
    stmt = (
        select(Desempenho)
        .options(joinedload(Desempenho.disciplina))
        .where(Desempenho.nr_matricula == nr_matricula)
        .order_by(Desempenho.cd_periodo, Desempenho.cd_disciplina)
    )
    if cd_periodo is not None:
        stmt = stmt.where(Desempenho.cd_periodo == cd_periodo)
    return list(db.execute(stmt).scalars().all())


# --- endpoints ---


def get_perfil(db: Session, nr_matricula: int) -> AlunoOutput:
    aluno = _get_aluno(db, nr_matricula)
    cd_periodo = _periodo_atual(db, nr_matricula)
    ds_periodo = None
    if cd_periodo is not None:
        ds_periodo = db.execute(
            select(Desempenho.ds_periodo).where(
                Desempenho.nr_matricula == nr_matricula,
                Desempenho.cd_periodo == cd_periodo,
            ).limit(1)
        ).scalar()

    return AlunoOutput(
        matricula=aluno.nr_matricula,
        nome=aluno.nm_pessoa,
        cpf=aluno.cpf,
        sexo=aluno.sexo,
        curso=aluno.nm_curso,
        cd_curso=aluno.cd_curso,
        cd_habilitacao=aluno.cd_habilitacao,
        periodo_atual=ds_periodo,
    )


def get_historico(db: Session, nr_matricula: int) -> list[HistoricoPeriodoOutput]:
    _get_aluno(db, nr_matricula)

    periodos: dict[int, list[DesempenhoOutput]] = defaultdict(list)
    descricoes: dict[int, str] = {}
    for d in _desempenhos(db, nr_matricula):
        periodos[d.cd_periodo].append(_to_desempenho_output(d))
        descricoes.setdefault(d.cd_periodo, d.ds_periodo)

    return [
        HistoricoPeriodoOutput(
            cd_periodo=cd_periodo,
            ds_periodo=descricoes[cd_periodo],
            disciplinas=itens,
        )
        for cd_periodo, itens in sorted(periodos.items())
    ]


def get_desempenho_periodo_atual(db: Session, nr_matricula: int) -> list[DesempenhoOutput]:
    _get_aluno(db, nr_matricula)
    cd_periodo = _periodo_atual(db, nr_matricula)
    if cd_periodo is None:
        return []
    return [_to_desempenho_output(d) for d in _desempenhos(db, nr_matricula, cd_periodo)]


def get_disciplinas_periodo_atual(db: Session, nr_matricula: int) -> list[DisciplinaOutput]:
    _get_aluno(db, nr_matricula)
    cd_periodo = _periodo_atual(db, nr_matricula)
    if cd_periodo is None:
        return []
    return [
        DisciplinaOutput.model_validate(d.disciplina)
        for d in _desempenhos(db, nr_matricula, cd_periodo)
    ]


def get_disciplina_por_codigo(db: Session, nr_matricula: int, codigo: str) -> DesempenhoOutput:
    """Desempenho mais recente do aluno na disciplina informada."""
    _get_aluno(db, nr_matricula)
    d = db.execute(
        select(Desempenho)
        .options(joinedload(Desempenho.disciplina))
        .where(
            Desempenho.nr_matricula == nr_matricula,
            func.upper(Desempenho.cd_disciplina) == codigo.strip().upper(),
        )
        .order_by(Desempenho.cd_periodo.desc())
        .limit(1)
    ).scalar_one_or_none()

    if d is None:
        raise ApiError(
            status.HTTP_404_NOT_FOUND,
            "DISCIPLINA_NAO_ENCONTRADA",
            f"Disciplina {codigo} não encontrada para este aluno",
        )
    return _to_desempenho_output(d)


def get_frequencia(db: Session, nr_matricula: int, ano: Optional[int] = None) -> list[FrequenciaDisciplinaOutput]:
    """Frequência do semestre corrente, agregada por disciplina.

    Uma disciplina com mais de um encontro semanal tem mais de uma turma, cada
    uma com sua contagem — por isso as turmas são somadas aqui.
    """
    _get_aluno(db, nr_matricula)

    if ano is None:
        ano = db.execute(
            select(func.max(FrequenciaMensal.ano)).where(FrequenciaMensal.nr_matricula == nr_matricula)
        ).scalar()
    if ano is None:
        return []

    linhas = list(db.execute(
        select(FrequenciaMensal, Disciplina)
        .join(Disciplina, Disciplina.cd_disciplina == FrequenciaMensal.cd_disciplina)
        .where(FrequenciaMensal.nr_matricula == nr_matricula, FrequenciaMensal.ano == ano)
        .order_by(FrequenciaMensal.cd_disciplina, FrequenciaMensal.nr_mes)
    ).all())

    por_disciplina: dict[str, dict] = {}
    for freq, disciplina in linhas:
        agrupado = por_disciplina.setdefault(freq.cd_disciplina, {
            "nm_disciplina": disciplina.nm_disciplina,
            "faltas": 0,
            "presencas": 0,
            "pc": None,
            "meses": defaultdict(lambda: {"faltas": 0, "presencas": 0, "disponivel": False}),
        })
        agrupado["faltas"] += freq.nr_faltas or 0
        agrupado["presencas"] += freq.nr_presencas or 0
        if freq.pc_frequencia is not None:
            agrupado["pc"] = freq.pc_frequencia
        mes = agrupado["meses"][freq.nr_mes]
        mes["faltas"] += freq.nr_faltas or 0
        mes["presencas"] += freq.nr_presencas or 0
        mes["disponivel"] = mes["disponivel"] or bool(freq.mes_disponivel)

    return [
        FrequenciaDisciplinaOutput(
            cd_disciplina=cd_disciplina,
            nm_disciplina=dados["nm_disciplina"],
            ano=ano,
            nr_faltas=dados["faltas"],
            nr_presencas=dados["presencas"],
            pc_frequencia=dados["pc"],
            meses=[
                FrequenciaMesOutput(
                    nr_mes=nr_mes,
                    nr_faltas=valores["faltas"],
                    nr_presencas=valores["presencas"],
                    mes_disponivel=valores["disponivel"],
                )
                for nr_mes, valores in sorted(dados["meses"].items())
            ],
        )
        for cd_disciplina, dados in sorted(por_disciplina.items())
    ]


def get_situacao_academica(db: Session, nr_matricula: int) -> SituacaoAcademicaOutput:
    """Progresso no curso, derivado da grade curricular + histórico.

    O UnifOR não expõe carga exigida vs obtida pronta (gap 2 do schema), então
    o obrigatório é calculado aqui: exigido = soma da carga das disciplinas
    obrigatórias da grade; obtido = soma das que o aluno já tem aprovadas.
    A carga optativa exigida continua desconhecida e sai como `null`.
    """
    aluno = _get_aluno(db, nr_matricula)

    cd_curso = aluno.cd_curso
    cd_habilitacao = aluno.cd_habilitacao
    grade = list(db.execute(
        select(GradeCurricular, Disciplina)
        .join(Disciplina, Disciplina.cd_disciplina == GradeCurricular.cd_disciplina)
        .where(
            GradeCurricular.cd_curso == cd_curso,
            GradeCurricular.cd_habilitacao == cd_habilitacao,
        )
    ).all()) if cd_curso and cd_habilitacao else []

    if not grade:
        raise ApiError(
            status.HTTP_404_NOT_FOUND,
            "SITUACAO_ACADEMICA_NAO_ENCONTRADA",
            "Grade curricular ainda não sincronizada para este aluno",
        )

    aprovadas = {
        d.cd_disciplina
        for d in _desempenhos(db, nr_matricula)
        if d.st_historico == "APR"
    }

    obrig_exigida = obrig_obtida = optativa_obtida = 0
    pendentes = 0
    for item, disciplina in grade:
        carga = disciplina.carga_horaria or 0
        obrigatoria = item.tp_disciplina == 1
        if obrigatoria:
            obrig_exigida += carga
            if disciplina.cd_disciplina in aprovadas:
                obrig_obtida += carga
            else:
                pendentes += 1
        elif disciplina.cd_disciplina in aprovadas:
            optativa_obtida += carga

    progresso = round(obrig_obtida / obrig_exigida * 100, 1) if obrig_exigida else None

    return SituacaoAcademicaOutput(
        carga_horaria_obrigatoria_obtida=obrig_obtida,
        carga_horaria_obrigatoria_exigida=obrig_exigida,
        progresso_obrigatoria_pct=progresso,
        carga_horaria_optativa_obtida=optativa_obtida,
        carga_horaria_optativa_exigida=None,
        progresso_optativa_pct=None,
        disciplinas_aprovadas=len(aprovadas),
        disciplinas_pendentes=pendentes,
    )


def get_sincronizacoes(db: Session, nr_matricula: int) -> list[SincronizacaoLog]:
    """Última tentativa de sincronização de cada tipo — para saber a idade do cache."""
    _get_aluno(db, nr_matricula)
    linhas = list(db.execute(
        select(SincronizacaoLog)
        .where(SincronizacaoLog.nr_matricula == nr_matricula)
        .order_by(SincronizacaoLog.executado_em.desc(), SincronizacaoLog.id.desc())
    ).scalars().all())

    ultimas: dict[str, SincronizacaoLog] = {}
    for linha in linhas:
        ultimas.setdefault(linha.tipo, linha)
    return list(ultimas.values())
