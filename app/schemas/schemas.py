from pydantic import BaseModel, Field
from typing import List, Optional
from datetime import date, datetime
from decimal import Decimal


# --- ERRO (formato unico de erro da API) ---

class ErroDetalhe(BaseModel):
    codigo: str = Field(..., examples=["DISCIPLINA_NAO_ENCONTRADA"],
                        description="Codigo estavel do erro; use este campo, nao o texto da mensagem")
    mensagem: str = Field(..., examples=["Disciplina T999 nao encontrada para este aluno"])
    campos: Optional[List[dict]] = Field(
        default=None, description="Preenchido apenas em erros de validacao (422)")


class ErroOutput(BaseModel):
    erro: ErroDetalhe
    detail: str = Field(..., description="Repete erro.mensagem; mantido por compatibilidade")


# ─── AUTH ────────────────────────────────────────────────────────────────────

class LoginInput(BaseModel):
    matricula: int = Field(..., examples=[2013702], description="Matrícula do aluno no UnifOR")
    senha: str = Field(..., examples=["senha-do-unifor"], description="Senha do UnifOR Online")


class RegisterInput(BaseModel):
    """Mantido só para o endpoint desativado /auth/register continuar documentado."""
    nome: str = Field(..., examples=["Lucas Silva Gomes"])
    cpf: str = Field(..., examples=["10000000003"])
    senha: str = Field(..., examples=["123456"], min_length=6)
    curso: str = Field(..., examples=["Medicina"])
    semestre_atual: str = Field(..., examples=["2026.1"])


class AlunoBasicInfo(BaseModel):
    matricula: int
    nome: str
    curso: str


class TokenOutput(BaseModel):
    access_token: str
    token_type: str = "bearer"
    aluno: AlunoBasicInfo


class WhatsappSessionInput(BaseModel):
    phone: str = Field(..., examples=["558582136179"], min_length=8)


class WhatsappSessionOutput(BaseModel):
    message: str
    phone: str
    matricula: str
    expires_at: int


# ─── ALUNO ───────────────────────────────────────────────────────────────────

class AlunoOutput(BaseModel):
    matricula: int = Field(..., description="nr_matricula do UnifOR")
    nome: str
    cpf: Optional[str] = None
    sexo: Optional[str] = None
    curso: Optional[str] = None
    cd_curso: Optional[str] = None
    cd_habilitacao: Optional[str] = None
    ultimo_periodo_com_notas: Optional[str] = Field(
        None, examples=["2026.1"],
        description="Período mais recente do histórico — o último já encerrado e lançado")
    semestre_corrente: Optional[str] = Field(
        None, examples=["2026.2"],
        description="Semestre em andamento, deduzido da frequência (ainda sem notas no histórico)")


# ─── DISCIPLINA ──────────────────────────────────────────────────────────────

class DisciplinaOutput(BaseModel):
    cd_disciplina: str = Field(..., examples=["T335"])
    nm_disciplina: str
    carga_horaria: Optional[int] = None
    nr_creditos_teoricos: Optional[int] = None
    nr_creditos_praticos: Optional[int] = None

    model_config = {"from_attributes": True}


# ─── DESEMPENHO ──────────────────────────────────────────────────────────────

class DesempenhoOutput(BaseModel):
    disciplina: DisciplinaOutput
    cd_periodo: int = Field(..., examples=[261], description="Código do período no UnifOR")
    ds_periodo: str = Field(..., examples=["2026.1"])
    nota_parcial1: Optional[Decimal] = None
    nota_parcial2: Optional[Decimal] = None
    nota_final: Optional[Decimal] = None
    media: Optional[Decimal] = None
    pc_frequencia: Optional[int] = Field(None, description="Percentual de frequência (0-100)")
    st_historico: Optional[str] = Field(None, examples=["APR"], description="APR/REF/REP/TRC")
    situacao: Optional[str] = Field(None, examples=["Aprovado"], description="st_historico por extenso")
    risco_reprovacao: Optional[str] = Field(None, examples=["BAIXO"], description="ALTO/MÉDIO/BAIXO")

    model_config = {"from_attributes": True}


class HistoricoPeriodoOutput(BaseModel):
    cd_periodo: int
    ds_periodo: str
    disciplinas: List[DesempenhoOutput]


# ─── FREQUÊNCIA ──────────────────────────────────────────────────────────────

class FrequenciaMesOutput(BaseModel):
    nr_mes: int = Field(..., ge=1, le=12)
    nr_faltas: Optional[int] = None
    nr_presencas: Optional[int] = None
    mes_disponivel: bool = False


class FrequenciaDisciplinaOutput(BaseModel):
    cd_disciplina: str
    nm_disciplina: str
    ano: int
    nr_faltas: int = Field(..., description="Soma das faltas de todas as turmas da disciplina")
    nr_presencas: int = Field(..., description="Soma das presenças de todas as turmas")
    pc_frequencia: Optional[int] = None
    meses: List[FrequenciaMesOutput]


# --- HORARIO DE AULA ---

class AulaOutput(BaseModel):
    cd_disciplina: str
    nm_disciplina: str
    nr_turma: Optional[int] = None
    nr_dia_semana: Optional[int] = Field(None, ge=1, le=6, description="1 = segunda ... 6 = sabado")
    dia_semana: Optional[str] = Field(None, examples=["quinta"])
    turno_hora: Optional[str] = Field(None, examples=["NA"], description="Slot do UnifOR: turno + letra")
    hr_inicio: Optional[str] = Field(None, examples=["19:00"])
    hr_fim: Optional[str] = Field(None, examples=["19:50"])
    cd_sala: Optional[str] = None
    sem_horario_fixo: bool = Field(
        False, description="Disciplina EAD ou atividade: nao ocupa lugar na grade semanal")

    model_config = {"from_attributes": True}


# ─── SITUAÇÃO ACADÊMICA ──────────────────────────────────────────────────────

class SituacaoAcademicaOutput(BaseModel):
    carga_horaria_obrigatoria_obtida: int = Field(
        ..., description="Soma da carga das obrigatórias já aprovadas")
    carga_horaria_obrigatoria_exigida: Optional[int] = Field(
        None,
        description="Carga total do currículo. Vem `null` quando o fluxograma não informa a "
                    "carga de alguma disciplina ainda não cursada — o UnifOR só preenche esse "
                    "campo para disciplina já cursada")
    progresso_obrigatoria_pct: Optional[float] = Field(
        None, examples=[88.9],
        description="Percentual **de disciplinas** obrigatórias aprovadas (não de carga horária)")
    carga_horaria_optativa_obtida: int
    carga_horaria_optativa_exigida: Optional[int] = Field(
        None, description="Não disponível no UnifOR (gap 2 do schema); vem null")
    progresso_optativa_pct: Optional[float] = None
    disciplinas_obrigatorias_total: int = Field(..., description="Obrigatórias previstas no currículo")
    disciplinas_obrigatorias_aprovadas: int
    disciplinas_aprovadas: int = Field(..., description="Total aprovado, incluindo optativas")
    disciplinas_pendentes: int = Field(..., description="Obrigatórias que faltam")

    model_config = {"from_attributes": True}


# ─── FINANCEIRO ──────────────────────────────────────────────────────────────

class FinanceiroOutput(BaseModel):
    id: int = Field(..., description="Id do título no UnifOR")
    nr_matricula: int
    competencia: date
    vencimento: date
    especie: str = Field(..., examples=["Mensalidade Acadêmica"])
    situacao: str = Field(..., examples=["Aberto"], description="Aberto ou Baixado")
    vl_titulo: Decimal
    vl_a_pagar: Decimal
    nm_modalidade_cobranca: Optional[str] = None
    has_checkout: bool = False
    bordero: Optional[int] = None

    model_config = {"from_attributes": True}


class ResumoFinanceiroOutput(BaseModel):
    total_aberto: Decimal = Field(..., description="Soma de vl_a_pagar dos títulos em aberto")
    total_pago: Decimal = Field(..., description="Soma de vl_titulo dos títulos baixados")
    qtd_titulos: int
    qtd_em_aberto: int
    titulos: List[FinanceiroOutput]


# ─── SINCRONIZAÇÃO ───────────────────────────────────────────────────────────

class SincronizacaoOutput(BaseModel):
    tipo: str = Field(..., examples=["historico"])
    executado_em: Optional[datetime] = None
    sucesso: bool
    erro: Optional[str] = None

    model_config = {"from_attributes": True}
