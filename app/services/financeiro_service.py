from sqlalchemy.orm import Session
from fastapi import status

from app.core.errors import ApiError

from app.models.models import Aluno, Financeiro
from app.schemas.schemas import FinanceiroOutput, ResumoFinanceiroOutput

# TODO RF07: O documento técnico prevê PUT /financeiro/mensalidades/{id}/vencimento
# para alterar data de vencimento. Porém a tabela Financeiro no banco atual NÃO possui
# coluna data_vencimento. Este RF não pode ser implementado sem alteração do schema.
# Pendência: alinhar com João Gabriel (responsável pelo BD) para adicionar a coluna.


def _get_aluno(db: Session, aluno_id: int) -> Aluno:
    aluno = db.query(Aluno).filter(Aluno.id == aluno_id).first()
    if not aluno:
        raise ApiError(status.HTTP_404_NOT_FOUND, "ALUNO_NAO_ENCONTRADO", "Aluno não encontrado")
    return aluno


def _to_output(f: Financeiro) -> FinanceiroOutput:
    return FinanceiroOutput(
        id=f.id,
        fk_matricula_aluno=f.fk_matricula_aluno,
        mes_referencia=f.mes_referencia,
        valor_integral=f.valor_integral,
        valor_desconto=f.valor_desconto,
        valor_final=f.valor_final,
        status_pagamento=f.status_pagamento,
        data_vencimento=f.data_vencimento,
    )


def get_mensalidades(db: Session, aluno_id: int) -> list:
    _get_aluno(db, aluno_id)
    faturas = (
        db.query(Financeiro)
        .filter(Financeiro.fk_matricula_aluno == aluno_id)
        .order_by(Financeiro.mes_referencia.desc())
        .all()
    )
    return [_to_output(f) for f in faturas]


def get_mensalidades_pendentes(db: Session, aluno_id: int) -> list:
    _get_aluno(db, aluno_id)
    faturas = db.query(Financeiro).filter(
        Financeiro.fk_matricula_aluno == aluno_id,
        Financeiro.status_pagamento.in_(["Aberto", "Em aberto", "Atrasado"]),
    ).all()
    return [_to_output(f) for f in faturas]


def obter_proximo_vencimento(db: Session, matricula: int):
    """Retorna o próximo boleto não-Pago do aluno, ordenado por data_vencimento ASC."""
    return (
        db.query(Financeiro)
        .filter(Financeiro.fk_matricula_aluno == matricula)
        .filter(Financeiro.status_pagamento != "Pago")
        .order_by(Financeiro.data_vencimento.asc())
        .first()
    )


def get_resumo_financeiro(db: Session, aluno_id: int) -> ResumoFinanceiroOutput:
    _get_aluno(db, aluno_id)
    faturas = db.query(Financeiro).filter(Financeiro.fk_matricula_aluno == aluno_id).all()

    total_pago = sum(f.valor_integral - f.valor_desconto for f in faturas if f.status_pagamento == "Pago")
    total_aberto = sum(
        f.valor_integral - f.valor_desconto
        for f in faturas
        if f.status_pagamento in ("Aberto", "Em aberto")
    )
    total_atrasado = sum(f.valor_integral - f.valor_desconto for f in faturas if f.status_pagamento == "Atrasado")

    return ResumoFinanceiroOutput(
        total_pago=total_pago,
        total_aberto=total_aberto,
        total_atrasado=total_atrasado,
        qtd_mensalidades=len(faturas),
        mensalidades=[_to_output(f) for f in faturas],
    )
