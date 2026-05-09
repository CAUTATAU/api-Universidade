from datetime import date

from sqlalchemy import Column, Integer, String, Float, ForeignKey, Enum, Date
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.session import Base


class Aluno(Base):
    __tablename__ = "Aluno"

    id = Column(Integer, primary_key=True, index=True, autoincrement=True)
    nome = Column(String(255), nullable=False)
    CPF = Column(String(14), nullable=False)
    senha = Column(String(255), nullable=False)
    curso = Column(String(255), nullable=False)
    semestre_atual = Column(String(255), nullable=False)
    status_aluno = Column(String(20))

    desempenhos = relationship("Desempenho", back_populates="aluno")
    situacao_academica = relationship("SituacaoAcademica", back_populates="aluno", uselist=False)
    financeiros = relationship("Financeiro", back_populates="aluno")


class Disciplina(Base):
    __tablename__ = "Disciplina"

    codDisciplina = Column(String(20), primary_key=True)
    nome = Column(String(100), nullable=False)
    professor = Column(String(100))
    horario = Column(String(50))
    data_prova_av1 = Column(Date)
    data_prova_av2 = Column(Date)
    data_prova_av3 = Column(Date)
    carga_horaria = Column(Integer, nullable=False)
    tipo_disciplina = Column(String(20))
    tipo_avaliacao = Column(String(20))

    desempenhos = relationship("Desempenho", back_populates="disciplina")


class Desempenho(Base):
    __tablename__ = "Desempenho"

    id = Column(Integer, primary_key=True, autoincrement=True)
    codigo_disciplina = Column(String(20), ForeignKey("Disciplina.codDisciplina"), nullable=False)
    matricula_aluno = Column(Integer, ForeignKey("Aluno.id"), nullable=False)
    nota_av1 = Column(Float)
    nota_av2 = Column(Float)
    nota_av3 = Column(Float)
    frequencia = Column(Float)
    num_faltas = Column(Integer)
    semestre_letivo = Column(Integer, nullable=False)
    situacao = Column(String(20))

    aluno = relationship("Aluno", back_populates="desempenhos")
    disciplina = relationship("Disciplina", back_populates="desempenhos")


class SituacaoAcademica(Base):
    __tablename__ = "Situacao_Academica"

    id = Column(Integer, primary_key=True, autoincrement=True)
    fk_matricula_aluno = Column(Integer, ForeignKey("Aluno.id"), nullable=False)
    carga_horaria_obrigatoria_obtida = Column(Integer, nullable=False)
    carga_horaria_obrigatoria_exigida = Column(Integer, nullable=False)
    carga_horaria_optativa_exigida = Column(Integer, nullable=False)
    carga_horaria_optativa_obtida = Column(Integer, nullable=False)

    aluno = relationship("Aluno", back_populates="situacao_academica")


class Financeiro(Base):
    __tablename__ = "Financeiro"

    id = Column(Integer, primary_key=True, autoincrement=True)
    fk_matricula_aluno = Column(Integer, ForeignKey("Aluno.id"), nullable=False)
    mes_referencia = Column(String(10))
    valor_integral = Column(Float, nullable=False)
    valor_desconto = Column(Float, nullable=False)
    status_pagamento = Column(String(20))
    data_vencimento: Mapped[date] = mapped_column(Date, nullable=False)

    aluno = relationship("Aluno", back_populates="financeiros")

    @property
    def valor_final(self) -> float:
        return self.valor_integral - self.valor_desconto
