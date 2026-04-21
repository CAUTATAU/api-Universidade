from pydantic import BaseModel, Field
from typing import Optional, List
from datetime import date


# ─── AUTH ────────────────────────────────────────────────────────────────────

class LoginInput(BaseModel):
    cpf: str = Field(..., examples=["10000000003"], description="CPF do aluno (apenas números)")
    senha: str = Field(..., examples=["123456"])


class RegisterInput(BaseModel):
    nome: str = Field(..., examples=["Lucas Silva Gomes"])
    cpf: str = Field(..., examples=["10000000003"])
    senha: str = Field(..., examples=["123456"], min_length=6)
    curso: str = Field(..., examples=["Medicina"])
    semestre_atual: str = Field(..., examples=["2026.1"])


class TokenOutput(BaseModel):
    access_token: str
    token_type: str = "bearer"


# ─── ALUNO ───────────────────────────────────────────────────────────────────

class AlunoOutput(BaseModel):
    id: int
    nome: str
    CPF: str
    curso: str
    semestre_atual: str
    status_aluno: Optional[str]

    model_config = {"from_attributes": True}


# ─── DISCIPLINA ──────────────────────────────────────────────────────────────

class DisciplinaOutput(BaseModel):
    codDisciplina: str
    nome: str
    professor: Optional[str]
    horario: Optional[str]
    data_prova_av1: Optional[date]
    data_prova_av2: Optional[date]
    data_prova_av3: Optional[date]
    carga_horaria: int
    tipo_disciplina: Optional[str]
    tipo_avaliacao: Optional[str]

    model_config = {"from_attributes": True}


# ─── DESEMPENHO ──────────────────────────────────────────────────────────────

class DesempenhoOutput(BaseModel):
    disciplina: DisciplinaOutput
    nota_av1: Optional[float]
    nota_av2: Optional[float]
    nota_av3: Optional[float]
    frequencia: Optional[float]
    num_faltas: Optional[int]
    semestre_letivo: int
    situacao: Optional[str]
    risco_reprovacao: Optional[str]

    model_config = {"from_attributes": True}


class HistoricoSemestreOutput(BaseModel):
    semestre_letivo: int
    disciplinas: List[DesempenhoOutput]


# ─── SITUAÇÃO ACADÊMICA ──────────────────────────────────────────────────────

class SituacaoAcademicaOutput(BaseModel):
    carga_horaria_obrigatoria_obtida: int
    carga_horaria_obrigatoria_exigida: int
    progresso_obrigatoria_pct: float
    carga_horaria_optativa_obtida: int
    carga_horaria_optativa_exigida: int
    progresso_optativa_pct: float

    model_config = {"from_attributes": True}


# ─── FINANCEIRO ──────────────────────────────────────────────────────────────

class FinanceiroOutput(BaseModel):
    id: int
    mes_referencia: Optional[str]
    valor_integral: float
    valor_desconto: float
    valor_final: float
    status_pagamento: Optional[str]

    model_config = {"from_attributes": True}


class ResumoFinanceiroOutput(BaseModel):
    total_pago: float
    total_aberto: float
    total_atrasado: float
    qtd_mensalidades: int
    mensalidades: List[FinanceiroOutput]
