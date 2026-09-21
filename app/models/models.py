"""
Models do banco, espelhando os dados reais raspados do UnifOR Online.

Ver schema-novo-banco.md para a origem de cada campo. Substituiu o modelo
ficticio anterior (Aluno com senha bcrypt, Disciplina com horario/datas de
prova, Situacao_Academica) - nada daquilo tinha origem no sistema da UNIFOR.
"""
from __future__ import annotations

from datetime import date, datetime
from decimal import Decimal

from sqlalchemy import (
    Boolean,
    Date,
    DateTime,
    ForeignKey,
    Integer,
    Numeric,
    String,
    UniqueConstraint,
    func,
)
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.session import Base


class Aluno(Base):
    """Aluno autenticado pelo UnifOR. Sem senha: a autenticacao e delegada."""

    __tablename__ = "aluno"

    nr_matricula: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=False)
    id_pessoa: Mapped[int] = mapped_column(Integer, unique=True, nullable=False)
    nm_pessoa: Mapped[str] = mapped_column(String(200), nullable=False)
    cpf: Mapped[str | None] = mapped_column(String(11))
    sexo: Mapped[str | None] = mapped_column(String(20))
    cd_curso: Mapped[str | None] = mapped_column(String(10))
    cd_habilitacao: Mapped[str | None] = mapped_column(String(10))
    nm_curso: Mapped[str | None] = mapped_column(String(150))
    telefone: Mapped[str | None] = mapped_column(String(20), unique=True)
    criado_em: Mapped[datetime] = mapped_column(DateTime, server_default=func.now())
    atualizado_em: Mapped[datetime | None] = mapped_column(DateTime, onupdate=func.now())

    desempenhos: Mapped[list["Desempenho"]] = relationship(back_populates="aluno")
    frequencias: Mapped[list["FrequenciaMensal"]] = relationship(back_populates="aluno")
    financeiros: Mapped[list["Financeiro"]] = relationship(back_populates="aluno")


class Disciplina(Base):
    """Catalogo de disciplinas (nao e por aluno)."""

    __tablename__ = "disciplina"

    cd_disciplina: Mapped[str] = mapped_column(String(10), primary_key=True)
    nm_disciplina: Mapped[str] = mapped_column(String(150), nullable=False)
    carga_horaria: Mapped[int | None] = mapped_column(Integer)
    nr_creditos_teoricos: Mapped[int | None] = mapped_column(Integer)
    nr_creditos_praticos: Mapped[int | None] = mapped_column(Integer)


class GradeCurricular(Base):
    """Curriculo do curso: obrigatorias e optativas previstas por semestre."""

    __tablename__ = "grade_curricular"
    __table_args__ = (
        UniqueConstraint("cd_curso", "cd_habilitacao", "cd_disciplina", name="uq_grade_curricular"),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    cd_curso: Mapped[str] = mapped_column(String(10), nullable=False)
    cd_habilitacao: Mapped[str] = mapped_column(String(10), nullable=False)
    cd_disciplina: Mapped[str] = mapped_column(ForeignKey("disciplina.cd_disciplina"), nullable=False)
    semestre: Mapped[int | None] = mapped_column(Integer)
    ds_semestre: Mapped[str | None] = mapped_column(String(50))
    tp_disciplina: Mapped[int | None] = mapped_column(Integer)  # 1=obrigatoria, 3=optativa

    disciplina: Mapped["Disciplina"] = relationship()


class Desempenho(Base):
    """Uma disciplina cursada num periodo, com nota, frequencia e situacao."""

    __tablename__ = "desempenho"
    __table_args__ = (
        UniqueConstraint("nr_matricula", "cd_disciplina", "cd_periodo", name="uq_desempenho"),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    nr_matricula: Mapped[int] = mapped_column(ForeignKey("aluno.nr_matricula"), nullable=False)
    cd_disciplina: Mapped[str] = mapped_column(ForeignKey("disciplina.cd_disciplina"), nullable=False)
    cd_periodo: Mapped[int] = mapped_column(Integer, nullable=False)
    ds_periodo: Mapped[str] = mapped_column(String(10), nullable=False)  # "2022.1"

    # valor cru do portal: "----" (nao lancada), "ZERO" ou o numero
    nota_parcial1_raw: Mapped[str | None] = mapped_column(String(10))
    nota_parcial2_raw: Mapped[str | None] = mapped_column(String(10))
    nota_final_raw: Mapped[str | None] = mapped_column(String(10))
    # os _raw guardam o texto do portal; estes ja saem parseados
    nota_parcial1: Mapped[Decimal | None] = mapped_column(Numeric(4, 2))
    nota_parcial2: Mapped[Decimal | None] = mapped_column(Numeric(4, 2))
    nota_final: Mapped[Decimal | None] = mapped_column(Numeric(4, 2))
    media: Mapped[Decimal | None] = mapped_column(Numeric(4, 2))

    pc_frequencia: Mapped[int | None] = mapped_column(Integer)
    st_historico: Mapped[str | None] = mapped_column(String(5))  # APR/REF/REP/TRC
    nr_cred_validados: Mapped[int | None] = mapped_column(Integer)
    qt_creditos_obtidos_periodo: Mapped[int | None] = mapped_column(Integer)

    aluno: Mapped["Aluno"] = relationship(back_populates="desempenhos")
    disciplina: Mapped["Disciplina"] = relationship()

    @property
    def aprovado(self) -> bool:
        return self.st_historico == "APR"


class FrequenciaMensal(Base):
    """Frequencia do semestre corrente, por disciplina/turma/mes.

    Uma disciplina com mais de um encontro semanal vira mais de uma turma, cada
    uma com sua contagem - para o numero da disciplina, somar as turmas.
    """

    __tablename__ = "frequencia_mensal"
    __table_args__ = (
        UniqueConstraint(
            "nr_matricula", "cd_disciplina", "nr_turma", "ano", "nr_mes",
            name="uq_frequencia_mensal",
        ),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    nr_matricula: Mapped[int] = mapped_column(ForeignKey("aluno.nr_matricula"), nullable=False)
    cd_disciplina: Mapped[str] = mapped_column(ForeignKey("disciplina.cd_disciplina"), nullable=False)
    nr_turma: Mapped[int] = mapped_column(Integer, nullable=False)
    ano: Mapped[int] = mapped_column(Integer, nullable=False)  # injetado pelo sync
    nr_mes: Mapped[int] = mapped_column(Integer, nullable=False)  # 1-12

    nr_faltas: Mapped[int | None] = mapped_column(Integer)
    nr_presencas: Mapped[int | None] = mapped_column(Integer)
    pc_frequencia: Mapped[int | None] = mapped_column(Integer)
    mes_disponivel: Mapped[bool] = mapped_column(Boolean, default=False)

    aluno: Mapped["Aluno"] = relationship(back_populates="frequencias")
    disciplina: Mapped["Disciplina"] = relationship()


class DisciplinaEmCurso(Base):
    """Matricula do aluno numa turma no semestre corrente.

    Vem da tela "Disciplinas em curso" (HTML, sem DWR) - a unica fonte
    confirmada da carga horaria do semestre em andamento, e a unica que diz se
    a disciplina foi retirada ou trancada (st_matricula).
    """

    __tablename__ = "disciplina_em_curso"
    __table_args__ = (
        UniqueConstraint("nr_matricula", "cd_disciplina", "nr_turma", name="uq_disciplina_em_curso"),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    nr_matricula: Mapped[int] = mapped_column(ForeignKey("aluno.nr_matricula"), nullable=False)
    cd_disciplina: Mapped[str] = mapped_column(ForeignKey("disciplina.cd_disciplina"), nullable=False)
    nr_turma: Mapped[int | None] = mapped_column(Integer)
    cd_sala: Mapped[str | None] = mapped_column(String(20))
    horario: Mapped[str | None] = mapped_column(String(20))          # "N24AB" ou "A FIXAR"
    st_matricula: Mapped[str | None] = mapped_column(String(5))      # NOR / RET / TRC
    tipo_aula: Mapped[str | None] = mapped_column(String(30))

    aluno: Mapped["Aluno"] = relationship()
    disciplina: Mapped["Disciplina"] = relationship()


class DisciplinaConcluida(Base):
    """Disciplina que o fluxograma do aluno marca como cursada (flVerificaCursada='s').

    E POR ALUNO - o fluxograma e pessoal, diferente da grade_curricular (por
    curso). Captura o que o historico (st_historico='APR') nao ve: aproveitamento
    de disciplina de OUTRO curso, que entra no fluxograma como concluida mas com
    codigo/curso que nao casa com o desempenho do curso atual.
    """

    __tablename__ = "disciplina_concluida"
    __table_args__ = (
        UniqueConstraint("nr_matricula", "cd_disciplina", name="uq_disciplina_concluida"),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    nr_matricula: Mapped[int] = mapped_column(ForeignKey("aluno.nr_matricula"), nullable=False)
    cd_disciplina: Mapped[str] = mapped_column(ForeignKey("disciplina.cd_disciplina"), nullable=False)
    aproveitada: Mapped[bool] = mapped_column(Boolean, default=False)   # aproveitamento (carga/creditos aproveitados)

    aluno: Mapped["Aluno"] = relationship()
    disciplina: Mapped["Disciplina"] = relationship()


class AulaHorario(Base):
    """Uma aula na grade semanal: disciplina/turma num dia e slot de horario.

    Vem do Mapa de Disciplinas. Disciplina sem horario fixo (EAD, atividade
    complementar) entra com dia e horario nulos e `sem_horario_fixo=True`, para
    nao sumir de "quais aulas eu tenho" nem poluir a grade visual.
    """

    __tablename__ = "aula_horario"
    __table_args__ = (
        UniqueConstraint(
            "nr_matricula", "cd_disciplina", "nr_turma", "nr_dia_semana", "turno_hora",
            name="uq_aula_horario",
        ),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    nr_matricula: Mapped[int] = mapped_column(ForeignKey("aluno.nr_matricula"), nullable=False)
    cd_disciplina: Mapped[str] = mapped_column(ForeignKey("disciplina.cd_disciplina"), nullable=False)
    nr_turma: Mapped[int | None] = mapped_column(Integer)

    nr_dia_semana: Mapped[int | None] = mapped_column(Integer)  # 1=segunda ... 6=sabado
    dia_semana: Mapped[str | None] = mapped_column(String(10))
    turno_hora: Mapped[str | None] = mapped_column(String(4))   # "NA", "MB", ...
    hr_inicio: Mapped[str | None] = mapped_column(String(5))    # "19:00"
    hr_fim: Mapped[str | None] = mapped_column(String(5))
    cd_sala: Mapped[str | None] = mapped_column(String(20))
    sem_horario_fixo: Mapped[bool] = mapped_column(Boolean, default=False)

    aluno: Mapped["Aluno"] = relationship()
    disciplina: Mapped["Disciplina"] = relationship()


class Financeiro(Base):
    """Titulo financeiro (mensalidade, processo, negociacao...) do aluno."""

    __tablename__ = "financeiro"

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=False)  # id do UnifOR
    nr_matricula: Mapped[int] = mapped_column(ForeignKey("aluno.nr_matricula"), nullable=False)
    id_pessoa: Mapped[int] = mapped_column(Integer, nullable=False)

    competencia: Mapped[date] = mapped_column(Date, nullable=False)
    vencimento: Mapped[date] = mapped_column(Date, nullable=False)
    especie: Mapped[str] = mapped_column(String(100), nullable=False)
    situacao: Mapped[str] = mapped_column(String(20), nullable=False)
    vl_titulo: Mapped[Decimal] = mapped_column(Numeric(10, 2), nullable=False)
    vl_a_pagar: Mapped[Decimal] = mapped_column(Numeric(10, 2), nullable=False)
    nm_modalidade_cobranca: Mapped[str | None] = mapped_column(String(100))
    has_checkout: Mapped[bool] = mapped_column(Boolean, default=False)
    bordero: Mapped[int | None] = mapped_column(Integer)

    aluno: Mapped["Aluno"] = relationship(back_populates="financeiros")

    @property
    def em_aberto(self) -> bool:
        return self.situacao == "Aberto"


class NotaEmCurso(Base):
    """Notas parciais (AV1/AV2/AV3) do semestre em andamento, da tela "Notas".

    E a unica fonte da nota do semestre corrente: o Historico (desempenho) so
    recebe nota quando o periodo fecha. Substituida inteira a cada sync.
    """

    __tablename__ = "nota_em_curso"
    __table_args__ = (
        UniqueConstraint("nr_matricula", "cd_disciplina", "nr_turma", name="uq_nota_em_curso"),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    nr_matricula: Mapped[int] = mapped_column(ForeignKey("aluno.nr_matricula"), nullable=False)
    cd_disciplina: Mapped[str] = mapped_column(ForeignKey("disciplina.cd_disciplina"), nullable=False)
    nr_turma: Mapped[int | None] = mapped_column(Integer)
    nota_av1: Mapped[Decimal | None] = mapped_column(Numeric(4, 2))
    nota_av2: Mapped[Decimal | None] = mapped_column(Numeric(4, 2))
    nota_av3: Mapped[Decimal | None] = mapped_column(Numeric(4, 2))

    aluno: Mapped["Aluno"] = relationship()
    disciplina: Mapped["Disciplina"] = relationship()


class Avaliacao(Base):
    """Uma prova (AV1/AV2/AV3, com sequencia) do semestre corrente, da tela
    "Data das avaliacoes". A data pode ser nula (prova ainda sem data marcada)."""

    __tablename__ = "avaliacao"
    # sem unique: o portal traz varias datas para o mesmo (prova, sequencia) - ex.:
    # duas AV2 seq 1 em datas diferentes. O sync apaga tudo do aluno e reinsere,
    # entao nao ha risco de acumular entre execucoes.

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    nr_matricula: Mapped[int] = mapped_column(ForeignKey("aluno.nr_matricula"), nullable=False)
    cd_disciplina: Mapped[str] = mapped_column(ForeignKey("disciplina.cd_disciplina"), nullable=False)
    nr_turma: Mapped[int | None] = mapped_column(Integer)
    tipo_prova: Mapped[str | None] = mapped_column(String(5))     # AV1 / AV2 / AV3
    nr_sequencia: Mapped[int | None] = mapped_column(Integer)
    data_prova: Mapped[date | None] = mapped_column(Date)
    situacao: Mapped[str | None] = mapped_column(String(5))       # PRO / CRS / vazio

    aluno: Mapped["Aluno"] = relationship()
    disciplina: Mapped["Disciplina"] = relationship()


class SituacaoAcademica(Base):
    """Numeros oficiais do curso, da tela "Situacao academica" do UnifOR.

    Uma linha por aluno. Substitui o calculo que a API fazia a partir do
    fluxograma - aquele dava 2628/2952 onde o portal diz 2700/3204, porque a
    regua da UNIFOR nao e uma soma simples da carga das disciplinas.
    """

    __tablename__ = "situacao_academica"

    nr_matricula: Mapped[int] = mapped_column(
        ForeignKey("aluno.nr_matricula"), primary_key=True, autoincrement=False)
    carga_horaria_obtida: Mapped[int | None] = mapped_column(Integer)
    carga_horaria_cursando: Mapped[int | None] = mapped_column(Integer)
    carga_horaria_total: Mapped[int | None] = mapped_column(Integer)
    carga_horaria_minima_exigida: Mapped[int | None] = mapped_column(Integer)
    semestre_aluno: Mapped[int | None] = mapped_column(Integer)
    semestre_referencia: Mapped[int | None] = mapped_column(Integer)
    performance_media_global: Mapped[float | None] = mapped_column(Numeric(4, 2))
    atualizado_em: Mapped[datetime | None] = mapped_column(DateTime, server_default=func.now(), onupdate=func.now())

    aluno: Mapped["Aluno"] = relationship()


class SincronizacaoLog(Base):
    """Uma linha por tentativa de sincronizacao, para debug e para saber a idade do cache."""

    __tablename__ = "sincronizacao_log"

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    nr_matricula: Mapped[int] = mapped_column(ForeignKey("aluno.nr_matricula"), nullable=False)
    tipo: Mapped[str] = mapped_column(String(20), nullable=False)  # historico/fluxograma/frequencia/financeiro
    executado_em: Mapped[datetime] = mapped_column(DateTime, server_default=func.now())
    sucesso: Mapped[bool] = mapped_column(Boolean, nullable=False)
    erro: Mapped[str | None] = mapped_column(String(500))
