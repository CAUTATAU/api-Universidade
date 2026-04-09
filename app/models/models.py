from sqlalchemy import Column, Integer, String, Float, Date, ForeignKey, Enum, DateTime
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func

from app.db.session import Base


class Usuario(Base):
    __tablename__ = "usuarios"

    id = Column(Integer, primary_key=True, index=True)
    nome = Column(String(100), nullable=False)
    email = Column(String(150), unique=True, index=True, nullable=False)
    senha_hash = Column(String(255), nullable=False)
    tipo = Column(Enum("aluno", "admin"), default="aluno", nullable=False)
    criado_em = Column(DateTime, server_default=func.now())

    aluno = relationship("Aluno", back_populates="usuario", uselist=False)


class Aluno(Base):
    __tablename__ = "alunos"

    id = Column(Integer, primary_key=True, index=True)
    usuario_id = Column(Integer, ForeignKey("usuarios.id"), unique=True, nullable=False)
    matricula = Column(String(20), unique=True, nullable=False)
    curso = Column(String(100), nullable=False)
    periodo = Column(Integer, nullable=False)

    usuario = relationship("Usuario", back_populates="aluno")
    notas = relationship("Nota", back_populates="aluno")
    boletos = relationship("Boleto", back_populates="aluno")


class Disciplina(Base):
    __tablename__ = "disciplinas"

    id = Column(Integer, primary_key=True, index=True)
    nome = Column(String(100), nullable=False)
    codigo = Column(String(20), unique=True, nullable=False)
    carga_horaria = Column(Integer, nullable=False)
    professor = Column(String(100))

    notas = relationship("Nota", back_populates="disciplina")


class Nota(Base):
    __tablename__ = "notas"

    id = Column(Integer, primary_key=True, index=True)
    aluno_id = Column(Integer, ForeignKey("alunos.id"), nullable=False)
    disciplina_id = Column(Integer, ForeignKey("disciplinas.id"), nullable=False)
    nota1 = Column(Float)
    nota2 = Column(Float)
    nota3 = Column(Float)
    media = Column(Float)
    situacao = Column(Enum("aprovado", "reprovado", "cursando"), default="cursando")

    aluno = relationship("Aluno", back_populates="notas")
    disciplina = relationship("Disciplina", back_populates="notas")


class Boleto(Base):
    __tablename__ = "boletos"

    id = Column(Integer, primary_key=True, index=True)
    aluno_id = Column(Integer, ForeignKey("alunos.id"), nullable=False)
    descricao = Column(String(200), nullable=False)
    valor = Column(Float, nullable=False)
    vencimento = Column(Date, nullable=False)
    status = Column(Enum("pendente", "pago", "vencido"), default="pendente")

    aluno = relationship("Aluno", back_populates="boletos")
