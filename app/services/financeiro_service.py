from sqlalchemy.orm import Session
from fastapi import HTTPException, status
from datetime import date

from app.models.models import Aluno, Boleto
from app.schemas.schemas import ResumoFinanceiroOutput


def get_aluno_by_usuario_id(db: Session, usuario_id: int) -> Aluno:
    aluno = db.query(Aluno).filter(Aluno.usuario_id == usuario_id).first()
    if not aluno:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Aluno não encontrado")
    return aluno


def get_boletos(db: Session, usuario_id: int) -> list:
    aluno = get_aluno_by_usuario_id(db, usuario_id)
    return db.query(Boleto).filter(Boleto.aluno_id == aluno.id).all()


def get_boletos_pendentes(db: Session, usuario_id: int) -> list:
    aluno = get_aluno_by_usuario_id(db, usuario_id)
    return db.query(Boleto).filter(
        Boleto.aluno_id == aluno.id,
        Boleto.status == "pendente"
    ).all()


def get_resumo_financeiro(db: Session, usuario_id: int) -> ResumoFinanceiroOutput:
    aluno = get_aluno_by_usuario_id(db, usuario_id)
    boletos = db.query(Boleto).filter(Boleto.aluno_id == aluno.id).all()

    hoje = date.today()
    total_pendente = sum(b.valor for b in boletos if b.status == "pendente")
    total_vencido = sum(b.valor for b in boletos if b.status == "vencido" or
                        (b.status == "pendente" and b.vencimento < hoje))
    abertos = len([b for b in boletos if b.status in ("pendente", "vencido")])

    return ResumoFinanceiroOutput(
        total_pendente=total_pendente,
        total_vencido=total_vencido,
        boletos_abertos=abertos,
        boletos=boletos,
    )
