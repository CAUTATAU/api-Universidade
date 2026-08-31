from typing import Optional
from sqlalchemy.orm import Session
from fastapi import status

from app.core.errors import ApiError

from app.models.models import Aluno, Desempenho, Disciplina, SituacaoAcademica
from app.schemas.schemas import (
    DesempenhoOutput,
    DisciplinaOutput,
    HistoricoSemestreOutput,
    SituacaoAcademicaOutput,
)


def _get_aluno(db: Session, aluno_id: int) -> Aluno:
    aluno = db.query(Aluno).filter(Aluno.id == aluno_id).first()
    if not aluno:
        raise ApiError(status.HTTP_404_NOT_FOUND, "ALUNO_NAO_ENCONTRADO", "Aluno não encontrado")
    return aluno


def _calcular_risco(d: Desempenho) -> Optional[str]:
    if d.situacao in ("APROVADO", "REPROVADO"):
        return None

    if d.frequencia is not None and d.frequencia < 75:
        return "ALTO"

    tipo = d.disciplina.tipo_avaliacao if d.disciplina else None

    if tipo == "Unica":
        if d.nota_av1 is None:
            return None
        return "ALTO" if d.nota_av1 < 7.0 else "BAIXO"

    notas = [n for n in [d.nota_av1, d.nota_av2, d.nota_av3] if n is not None]
    if not notas:
        return None
    media = sum(notas) / len(notas)
    if media < 5.0:
        return "ALTO"
    if media < 7.0:
        return "MÉDIO"
    return "BAIXO"


def _to_desempenho_output(d: Desempenho) -> dict:
    return {
        "disciplina": d.disciplina,
        "nota_av1": d.nota_av1,
        "nota_av2": d.nota_av2,
        "nota_av3": d.nota_av3,
        "frequencia": float(d.frequencia) if d.frequencia is not None else None,
        "num_faltas": d.num_faltas,
        "semestre_letivo": d.semestre_letivo,
        "situacao": d.situacao,
        "risco_reprovacao": _calcular_risco(d),
    }


def get_perfil(db: Session, aluno_id: int) -> Aluno:
    return _get_aluno(db, aluno_id)


def get_historico(db: Session, aluno_id: int) -> list:
    _get_aluno(db, aluno_id)
    desempenhos = (
        db.query(Desempenho)
        .filter(Desempenho.matricula_aluno == aluno_id)
        .order_by(Desempenho.semestre_letivo)
        .all()
    )

    semestres: dict[int, list] = {}
    for d in desempenhos:
        sem = d.semestre_letivo
        semestres.setdefault(sem, []).append(_to_desempenho_output(d))

    return [
        HistoricoSemestreOutput(semestre_letivo=sem, disciplinas=items)
        for sem, items in sorted(semestres.items())
    ]


def _semestre_atual(db: Session, aluno_id: int) -> int:
    result = (
        db.query(Desempenho.semestre_letivo)
        .filter(Desempenho.matricula_aluno == aluno_id)
        .order_by(Desempenho.semestre_letivo.desc())
        .first()
    )
    return result[0] if result else 0


def get_desempenho_semestre_atual(db: Session, aluno_id: int) -> list:
    _get_aluno(db, aluno_id)
    sem = _semestre_atual(db, aluno_id)
    desempenhos = db.query(Desempenho).filter(
        Desempenho.matricula_aluno == aluno_id,
        Desempenho.semestre_letivo == sem,
    ).all()
    return [_to_desempenho_output(d) for d in desempenhos]


def get_disciplinas_semestre_atual(db: Session, aluno_id: int) -> list:
    _get_aluno(db, aluno_id)
    sem = _semestre_atual(db, aluno_id)
    desempenhos = db.query(Desempenho).filter(
        Desempenho.matricula_aluno == aluno_id,
        Desempenho.semestre_letivo == sem,
    ).all()
    return [d.disciplina for d in desempenhos]


def get_disciplina_por_codigo(db: Session, aluno_id: int, codigo: str) -> dict:
    _get_aluno(db, aluno_id)
    d = db.query(Desempenho).filter(
        Desempenho.matricula_aluno == aluno_id,
        Desempenho.codigo_disciplina == codigo,
    ).first()
    if not d:
        raise ApiError(
            status.HTTP_404_NOT_FOUND,
            "DISCIPLINA_NAO_ENCONTRADA",
            f"Disciplina {codigo} não encontrada para este aluno",
        )
    return _to_desempenho_output(d)


def get_horarios(db: Session, aluno_id: int) -> list:
    _get_aluno(db, aluno_id)
    sem = _semestre_atual(db, aluno_id)
    desempenhos = db.query(Desempenho).filter(
        Desempenho.matricula_aluno == aluno_id,
        Desempenho.semestre_letivo == sem,
    ).all()

    return [
        {
            "disciplina": d.disciplina.nome,
            "codigo": d.disciplina.codDisciplina,
            "horario": d.disciplina.horario,
            "professor": d.disciplina.professor,
            "data_prova_av1": str(d.disciplina.data_prova_av1) if d.disciplina.data_prova_av1 else None,
            "data_prova_av2": str(d.disciplina.data_prova_av2) if d.disciplina.data_prova_av2 else None,
            "data_prova_av3": str(d.disciplina.data_prova_av3) if d.disciplina.data_prova_av3 else None,
            "tipo_avaliacao": d.disciplina.tipo_avaliacao,
        }
        for d in desempenhos
    ]


def get_calendario_avaliacoes(db: Session, aluno_id: int) -> list:
    _get_aluno(db, aluno_id)
    sem = _semestre_atual(db, aluno_id)
    desempenhos = (
        db.query(Desempenho)
        .filter(
            Desempenho.matricula_aluno == aluno_id,
            Desempenho.semestre_letivo == sem,
        )
        .order_by(Desempenho.codigo_disciplina)
        .all()
    )

    return sorted(
        [
            {
                "disciplina": d.disciplina.nome,
                "codigo": d.disciplina.codDisciplina,
                "data_prova_av1": str(d.disciplina.data_prova_av1) if d.disciplina.data_prova_av1 else None,
                "data_prova_av2": str(d.disciplina.data_prova_av2) if d.disciplina.data_prova_av2 else None,
                "data_prova_av3": str(d.disciplina.data_prova_av3) if d.disciplina.data_prova_av3 else None,
                "tipo_avaliacao": d.disciplina.tipo_avaliacao,
            }
            for d in desempenhos
        ],
        key=lambda x: x["data_prova_av1"] or "",
    )


def get_situacao_academica(db: Session, aluno_id: int) -> SituacaoAcademicaOutput:
    _get_aluno(db, aluno_id)
    sit = db.query(SituacaoAcademica).filter(
        SituacaoAcademica.fk_matricula_aluno == aluno_id
    ).first()
    if not sit:
        raise ApiError(
            status.HTTP_404_NOT_FOUND,
            "SITUACAO_ACADEMICA_NAO_ENCONTRADA",
            "Situação acadêmica não encontrada para este aluno",
        )

    prog_obrig = round(sit.carga_horaria_obrigatoria_obtida / sit.carga_horaria_obrigatoria_exigida * 100, 1)
    prog_opt = round(sit.carga_horaria_optativa_obtida / sit.carga_horaria_optativa_exigida * 100, 1)

    return SituacaoAcademicaOutput(
        carga_horaria_obrigatoria_obtida=sit.carga_horaria_obrigatoria_obtida,
        carga_horaria_obrigatoria_exigida=sit.carga_horaria_obrigatoria_exigida,
        progresso_obrigatoria_pct=prog_obrig,
        carga_horaria_optativa_obtida=sit.carga_horaria_optativa_obtida,
        carga_horaria_optativa_exigida=sit.carga_horaria_optativa_exigida,
        progresso_optativa_pct=prog_opt,
    )
