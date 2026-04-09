from pydantic import BaseModel, EmailStr, field_validator
from typing import Optional, List
from datetime import date


# ─── AUTH ────────────────────────────────────────────────────────────────────

class LoginInput(BaseModel):
    email: EmailStr
    senha: str


class TokenOutput(BaseModel):
    access_token: str
    token_type: str = "bearer"


class RegisterInput(BaseModel):
    nome: str
    email: EmailStr
    senha: str
    matricula: str
    curso: str
    periodo: int

    @field_validator("periodo")
    @classmethod
    def periodo_valido(cls, v):
        if v < 1 or v > 12:
            raise ValueError("Período deve estar entre 1 e 12")
        return v


# ─── USUÁRIO ─────────────────────────────────────────────────────────────────

class UsuarioOutput(BaseModel):
    id: int
    nome: str
    email: str
    tipo: str

    model_config = {"from_attributes": True}


# ─── DISCIPLINA ──────────────────────────────────────────────────────────────

class DisciplinaOutput(BaseModel):
    id: int
    nome: str
    codigo: str
    carga_horaria: int
    professor: Optional[str]

    model_config = {"from_attributes": True}


# ─── NOTAS ───────────────────────────────────────────────────────────────────

class NotaOutput(BaseModel):
    id: int
    disciplina: DisciplinaOutput
    nota1: Optional[float]
    nota2: Optional[float]
    nota3: Optional[float]
    media: Optional[float]
    situacao: str

    model_config = {"from_attributes": True}


# ─── ALUNO ───────────────────────────────────────────────────────────────────

class AlunoOutput(BaseModel):
    id: int
    matricula: str
    curso: str
    periodo: int
    usuario: UsuarioOutput

    model_config = {"from_attributes": True}


# ─── FINANCEIRO ──────────────────────────────────────────────────────────────

class BoletoOutput(BaseModel):
    id: int
    descricao: str
    valor: float
    vencimento: date
    status: str

    model_config = {"from_attributes": True}


class ResumoFinanceiroOutput(BaseModel):
    total_pendente: float
    total_vencido: float
    boletos_abertos: int
    boletos: List[BoletoOutput]
