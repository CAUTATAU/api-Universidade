"""
Leitura dos titulos financeiros sincronizados do UnifOR.

O extrato do portal tem duas situacoes: "Aberto" e "Baixado" (pago). Nao existe
mais status "Atrasado" - titulo vencido e um "Aberto" com vencimento no passado,
entao o atraso e derivado da data, nao de um campo.
"""
from __future__ import annotations

from datetime import date
from decimal import Decimal

from fastapi import status
from sqlalchemy import select
from sqlalchemy.orm import Session

from app.core.errors import ApiError
from app.models.models import Aluno, Financeiro
from app.schemas.schemas import FinanceiroOutput, ResumoFinanceiroOutput

SITUACAO_ABERTO = "Aberto"
SITUACAO_BAIXADO = "Baixado"


def _get_aluno(db: Session, nr_matricula: int) -> Aluno:
    aluno = db.get(Aluno, nr_matricula)
    if not aluno:
        raise ApiError(status.HTTP_404_NOT_FOUND, "ALUNO_NAO_ENCONTRADO", "Aluno não encontrado")
    return aluno


def _titulos(db: Session, nr_matricula: int, apenas_abertos: bool = False) -> list[Financeiro]:
    stmt = select(Financeiro).where(Financeiro.nr_matricula == nr_matricula)
    if apenas_abertos:
        stmt = stmt.where(Financeiro.situacao == SITUACAO_ABERTO)
    return list(db.execute(stmt.order_by(Financeiro.vencimento.desc())).scalars().all())


def get_mensalidades(db: Session, nr_matricula: int) -> list[FinanceiroOutput]:
    _get_aluno(db, nr_matricula)
    return [FinanceiroOutput.model_validate(t) for t in _titulos(db, nr_matricula)]


def get_mensalidades_pendentes(db: Session, nr_matricula: int) -> list[FinanceiroOutput]:
    _get_aluno(db, nr_matricula)
    return [FinanceiroOutput.model_validate(t) for t in _titulos(db, nr_matricula, apenas_abertos=True)]


def obter_proximo_vencimento(db: Session, nr_matricula: int) -> Financeiro | None:
    """Título em aberto com o vencimento mais próximo (inclui os já vencidos)."""
    _get_aluno(db, nr_matricula)
    return db.execute(
        select(Financeiro)
        .where(
            Financeiro.nr_matricula == nr_matricula,
            Financeiro.situacao == SITUACAO_ABERTO,
        )
        .order_by(Financeiro.vencimento.asc())
        .limit(1)
    ).scalar_one_or_none()


def get_resumo_financeiro(db: Session, nr_matricula: int) -> ResumoFinanceiroOutput:
    _get_aluno(db, nr_matricula)
    titulos = _titulos(db, nr_matricula)

    total_aberto = sum(
        (t.vl_a_pagar for t in titulos if t.situacao == SITUACAO_ABERTO), Decimal("0")
    )
    total_pago = sum(
        (t.vl_titulo for t in titulos if t.situacao == SITUACAO_BAIXADO), Decimal("0")
    )
    em_aberto = [t for t in titulos if t.situacao == SITUACAO_ABERTO]

    return ResumoFinanceiroOutput(
        total_aberto=total_aberto,
        total_pago=total_pago,
        qtd_titulos=len(titulos),
        qtd_em_aberto=len(em_aberto),
        titulos=[FinanceiroOutput.model_validate(t) for t in titulos],
    )


def esta_vencido(titulo: Financeiro, hoje: date | None = None) -> bool:
    """Título em aberto cujo vencimento já passou."""
    return titulo.situacao == SITUACAO_ABERTO and titulo.vencimento < (hoje or date.today())
