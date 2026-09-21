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


class WhatsappSessionRemovidaOutput(BaseModel):
    message: str
    matricula: str
    telefones_removidos: List[str] = Field(
        ..., description="Telefones que estavam vinculados a esta matricula")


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
    # compatibilidade: nomes que o agente (agente-strands) le hoje
    semestre_atual: Optional[str] = Field(
        None, examples=["2026.2"], description="Espelha `semestre_corrente` (compatibilidade)")
    status_aluno: Optional[str] = Field(
        None, description="Nao existe no UnifOR raspado; sempre null (compatibilidade)")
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

    # compatibilidade com o agente: mesmos valores, nomes antigos
    codDisciplina: Optional[str] = Field(None, description="Espelha `cd_disciplina` (compatibilidade)")
    nome: Optional[str] = Field(None, description="Espelha `nm_disciplina` (compatibilidade)")
    tipo_disciplina: Optional[str] = Field(
        None, examples=["Obrigatoria"], description="Vem da grade curricular quando conhecida")
    professor: Optional[str] = Field(None, description="Nao existe no UnifOR raspado; sempre null")
    horario: Optional[str] = Field(
        None, examples=["N24AB"],
        description="Codigo do portal (turno + dias + bloco) no semestre corrente; /aluno/horarios traz a grade legivel")
    cd_sala: Optional[str] = Field(None, examples=["C28"], description="Sala no semestre corrente")
    st_matricula: Optional[str] = Field(
        None, examples=["NOR"], description="NOR (normal), RET (retirada) ou TRC (trancada)")
    tipo_avaliacao: Optional[str] = Field(None, description="Nao existe no UnifOR raspado; sempre null")
    data_prova_av1: Optional[date] = Field(None, description="Nao existe no UnifOR raspado; sempre null")
    data_prova_av2: Optional[date] = Field(None, description="Nao existe no UnifOR raspado; sempre null")
    data_prova_av3: Optional[date] = Field(None, description="Nao existe no UnifOR raspado; sempre null")

    model_config = {"from_attributes": True}



# ─── DESEMPENHO ──────────────────────────────────────────────────────────────

class DesempenhoOutput(BaseModel):
    disciplina: DisciplinaOutput
    cd_periodo: int = Field(..., examples=[261], description="Código do período no UnifOR")
    ds_periodo: str = Field(..., examples=["2026.1"])
    # float, nao Decimal: o Pydantic serializa Decimal como string no JSON, e quem
    # consome (o agente, por exemplo) faz conta com estes campos
    nota_parcial1: Optional[float] = None
    nota_parcial2: Optional[float] = None
    nota_final: Optional[float] = None
    media: Optional[float] = None
    pc_frequencia: Optional[int] = Field(None, description="Percentual de frequência (0-100)")
    st_historico: Optional[str] = Field(None, examples=["APR"], description="APR/REF/REP/TRC")
    situacao: Optional[str] = Field(None, examples=["Aprovado"], description="st_historico por extenso")
    risco_reprovacao: Optional[str] = Field(None, examples=["BAIXO"], description="ALTO/MÉDIO/BAIXO")

    # compatibilidade com o agente. No UnifOR, notaParcial1/notaParcial2/notaFinal sao
    # exatamente AV1/AV2/AV3: a media do portal confere com ((AV1+AV2)/2 + AV3)/2.
    nota_av1: Optional[float] = Field(None, description="Espelha `nota_parcial1`")
    nota_av2: Optional[float] = Field(None, description="Espelha `nota_parcial2`")
    nota_av3: Optional[float] = Field(None, description="Espelha `nota_final` (a AV3 do UnifOR)")
    frequencia: Optional[float] = Field(None, description="Espelha `pc_frequencia`")
    num_faltas: Optional[int] = Field(
        None, description="Faltas do semestre corrente; null para periodos ja encerrados")
    semestre_letivo: Optional[int] = Field(None, examples=[261], description="Espelha `cd_periodo`")

    model_config = {"from_attributes": True}


class HistoricoPeriodoOutput(BaseModel):
    cd_periodo: int
    ds_periodo: str
    semestre_letivo: Optional[int] = Field(None, description="Espelha `cd_periodo` (compatibilidade)")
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


class AvaliacaoOutput(BaseModel):
    """Uma prova do semestre corrente (tela "Data das avaliacoes")."""
    cd_disciplina: str
    nm_disciplina: str
    codigo: str = Field(..., description="Espelha cd_disciplina (compatibilidade)")
    disciplina: str = Field(..., description="Espelha nm_disciplina (compatibilidade)")
    tipo_prova: Optional[str] = Field(None, examples=["AV2"], description="AV1, AV2 ou AV3")
    nr_sequencia: Optional[int] = Field(None, examples=[1])
    data_prova: Optional[date] = Field(None, description="Nula = prova ainda sem data marcada")
    futura: bool = Field(False, description="Data hoje ou no futuro")
    situacao: Optional[str] = Field(None, examples=["CRS"], description="CRS=cursando, PRO=vai p/ final ou nota unica")


class NotaEmCursoOutput(BaseModel):
    """Notas parciais do semestre em andamento (tela "Notas")."""
    cd_disciplina: str
    nm_disciplina: str
    codigo: str = Field(..., description="Espelha cd_disciplina (compatibilidade)")
    disciplina: str = Field(..., description="Espelha nm_disciplina (compatibilidade)")
    nr_turma: Optional[int] = None
    nota_av1: Optional[float] = None
    nota_av2: Optional[float] = None
    nota_av3: Optional[float] = None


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

    # compatibilidade com o agente
    disciplina: Optional[str] = Field(None, description="Espelha `nm_disciplina`")
    codigo: Optional[str] = Field(None, description="Espelha `cd_disciplina`")
    horario: Optional[str] = Field(
        None, examples=["segunda 19:00-19:50"], description="Dia e faixa ja legiveis")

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
    # numeros oficiais da tela "Situacao academica" do UnifOR
    carga_horaria_cursando: Optional[int] = Field(
        None, examples=[504], description="Carga das disciplinas do semestre corrente")
    carga_horaria_total: Optional[int] = Field(None, examples=[3204])
    semestre_aluno: Optional[int] = Field(None, examples=[8], description="Semestre em que o aluno está")
    semestre_referencia: Optional[int] = Field(
        None, examples=[8],
        description="Semestre de enquadramento, pelas obrigatórias que faltam (regra da UNIFOR)")
    performance_media_global: Optional[float] = Field(None, examples=[7.95], description="PMG do curso")
    fonte: str = Field(
        "unifor", examples=["unifor"],
        description="`unifor` = números oficiais da tela; `calculado` = derivado da grade (aproximação)")
    disciplinas_obrigatorias_total: int = Field(..., description="Obrigatórias previstas no currículo")
    disciplinas_obrigatorias_aprovadas: int = Field(
        ..., description="Obrigatórias já cumpridas: aprovadas no histórico OU aproveitadas "
                         "(aproveitamento de outro curso, que o histórico não mostra como APR)")
    disciplinas_obrigatorias_cursando: int = Field(
        0, description="Obrigatórias que o aluno está cursando agora (semestre corrente, "
                       "matrícula ativa) — já iniciadas, ainda sem nota final")
    disciplinas_aprovadas: int = Field(
        ..., description="Total cumprido (aprovadas + aproveitadas), incluindo optativas")
    disciplinas_pendentes: int = Field(
        ..., description="Obrigatórias que faltam começar: nem aprovadas nem em curso "
                         "(= total − aprovadas − cursando)")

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

    # compatibilidade com o agente
    mes_referencia: Optional[str] = Field(None, examples=["08/2026"], description="Competencia em MM/AAAA")
    valor_integral: Optional[float] = Field(None, description="Espelha `vl_titulo` (float, contrato antigo)")
    valor_desconto: Optional[float] = Field(None, description="`vl_titulo` - `vl_a_pagar`")
    valor_final: Optional[float] = Field(None, description="Espelha `vl_a_pagar` (float, contrato antigo)")
    data_vencimento: Optional[date] = Field(None, description="Espelha `vencimento`")
    status_pagamento: Optional[str] = Field(
        None, examples=["Em aberto"],
        description="Pago (baixado), Atrasado (aberto e vencido) ou Em aberto")

    model_config = {"from_attributes": True}


class ResumoFinanceiroOutput(BaseModel):
    total_aberto: float = Field(..., description="Soma de vl_a_pagar dos títulos em aberto")
    total_pago: float = Field(..., description="Soma de vl_titulo dos títulos baixados")
    qtd_titulos: int
    qtd_em_aberto: int
    titulos: List[FinanceiroOutput]

    # compatibilidade com o agente
    total_atrasado: float = Field(..., description="Soma dos titulos abertos ja vencidos")
    qtd_mensalidades: int = Field(..., description="Espelha `qtd_titulos`")
    mensalidades: List[FinanceiroOutput] = Field(..., description="Espelha `titulos`")


# ─── SINCRONIZAÇÃO ───────────────────────────────────────────────────────────

class SincronizacaoOutput(BaseModel):
    tipo: str = Field(..., examples=["historico"])
    executado_em: Optional[datetime] = None
    sucesso: bool
    erro: Optional[str] = None

    model_config = {"from_attributes": True}
