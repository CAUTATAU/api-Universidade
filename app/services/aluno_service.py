"""
Leitura dos dados academicos ja sincronizados do UnifOR.

Nada aqui chama o portal: tudo sai do cache que app/scraping/sync_service.py
popula. "Periodo atual" e o maior cd_periodo que o aluno tem no historico.
"""
from __future__ import annotations

from collections import defaultdict
from typing import Optional

from fastapi import status
from sqlalchemy import func, select
from sqlalchemy.orm import Session, joinedload

from app.core.errors import ApiError
from app.models.models import (
    Aluno,
    AulaHorario,
    Avaliacao,
    Desempenho,
    NotaEmCurso,
    Disciplina,
    DisciplinaConcluida,
    DisciplinaEmCurso,
    FrequenciaMensal,
    GradeCurricular,
    SincronizacaoLog,
    SituacaoAcademica as SituacaoAcademicaModel,
)
from app.schemas.schemas import (
    AlunoOutput,
    AulaOutput,
    AvaliacaoOutput,
    NotaEmCursoOutput,
    DesempenhoOutput,
    DisciplinaOutput,
    FrequenciaDisciplinaOutput,
    FrequenciaMesOutput,
    HistoricoPeriodoOutput,
    SituacaoAcademicaOutput,
)

# st_historico do UnifOR por extenso
SITUACAO_POR_STATUS = {
    "APR": "Aprovado",
    "REP": "Reprovado",
    "REF": "Reprovado por falta",
    "TRC": "Trancado",
    "CUR": "Cursando",
}

_STATUS_CONCLUIDOS = ("APR", "REP", "REF", "TRC")


def _get_aluno(db: Session, nr_matricula: int) -> Aluno:
    aluno = db.get(Aluno, nr_matricula)
    if not aluno:
        raise ApiError(status.HTTP_404_NOT_FOUND, "ALUNO_NAO_ENCONTRADO", "Aluno não encontrado")
    return aluno


def _ultimo_periodo_com_notas(db: Session, nr_matricula: int) -> Optional[int]:
    """Maior cd_periodo do historico - o ultimo semestre ja encerrado e lancado.

    Nao confundir com o semestre corrente: enquanto o periodo esta em andamento,
    o Historico do UnifOR nao traz nenhuma linha dele. O que existe do semestre
    atual e a frequencia (ver _semestre_corrente).
    """
    return db.execute(
        select(func.max(Desempenho.cd_periodo)).where(Desempenho.nr_matricula == nr_matricula)
    ).scalar()


def _semestre_corrente(db: Session, nr_matricula: int) -> Optional[str]:
    """Semestre em andamento, deduzido da frequencia: ano do dado + metade do ano.

    O payload da Frequencia nao traz o periodo letivo, traz o mes. Meses a partir
    de julho sao do segundo semestre.
    """
    linha = db.execute(
        select(func.max(FrequenciaMensal.ano), func.max(FrequenciaMensal.nr_mes))
        .where(FrequenciaMensal.nr_matricula == nr_matricula)
    ).first()
    if not linha or linha[0] is None:
        return None
    ano, mes = linha
    return f"{ano}.{2 if (mes or 1) >= 7 else 1}"


def _calcular_risco(d: Desempenho) -> Optional[str]:
    """Risco de reprovacao para disciplina ainda em andamento.

    Disciplina ja encerrada (APR/REP/REF/TRC) nao tem risco a calcular.
    Frequencia abaixo de 75% ja reprova por falta, entao vira ALTO direto.
    """
    if d.st_historico in _STATUS_CONCLUIDOS:
        return None

    if d.pc_frequencia is not None and d.pc_frequencia < 75:
        return "ALTO"

    notas = [float(n) for n in (d.nota_parcial1, d.nota_parcial2, d.nota_final) if n is not None]
    if not notas:
        return None

    media = sum(notas) / len(notas)
    if media < 5.0:
        return "ALTO"
    if media < 7.0:
        return "MÉDIO"
    return "BAIXO"


def _horario_legivel(dia: Optional[str], inicio: Optional[str], fim: Optional[str],
                     sala: Optional[str]) -> Optional[str]:
    """"terca 19:00-20:40 sala:K09".

    Sem espaco depois de "sala:" de proposito: o agente passa esta string por um
    decodificador que quebra em espacos e junta com virgula, entao cada pedaco
    precisa se sustentar sozinho.
    """
    if not dia or not inicio:
        return f"sala:{sala}" if sala else None
    texto = f"{dia} {inicio}-{fim}" if fim else f"{dia} {inicio}"
    return f"{texto} sala:{sala}" if sala else texto


def _to_disciplina_output(disciplina: Disciplina, tipo: Optional[str] = None,
                          matricula: Optional[DisciplinaEmCurso] = None,
                          horario_legivel: Optional[str] = None) -> DisciplinaOutput:
    """Cadastro da disciplina, com os nomes novos e os que o agente le hoje.

    `matricula` traz sala, horario e status quando a disciplina e do semestre
    corrente (tela "Disciplinas em curso").
    """
    return DisciplinaOutput(
        cd_disciplina=disciplina.cd_disciplina,
        nm_disciplina=disciplina.nm_disciplina,
        carga_horaria=disciplina.carga_horaria,
        nr_creditos_teoricos=disciplina.nr_creditos_teoricos,
        nr_creditos_praticos=disciplina.nr_creditos_praticos,
        codDisciplina=disciplina.cd_disciplina,
        nome=disciplina.nm_disciplina,
        tipo_disciplina=tipo,
        horario=horario_legivel if horario_legivel else (matricula.horario if matricula else None),
        cd_sala=matricula.cd_sala if matricula else None,
        st_matricula=matricula.st_matricula if matricula else None,
    )


def _faltas_por_disciplina(db: Session, nr_matricula: int) -> dict[str, int]:
    """Faltas do semestre corrente por disciplina, somando as turmas.

    So existe para o semestre em andamento: o Historico do UnifOR nao traz
    numero de faltas, so o percentual de frequencia.
    """
    ano = db.execute(
        select(func.max(FrequenciaMensal.ano)).where(FrequenciaMensal.nr_matricula == nr_matricula)
    ).scalar()
    if ano is None:
        return {}
    linhas = db.execute(
        select(FrequenciaMensal.cd_disciplina, func.sum(FrequenciaMensal.nr_faltas))
        .where(FrequenciaMensal.nr_matricula == nr_matricula, FrequenciaMensal.ano == ano)
        .group_by(FrequenciaMensal.cd_disciplina)
    ).all()
    return {cd: int(total) for cd, total in linhas if total is not None}


def _tipos_da_grade(db: Session, aluno: Aluno) -> dict[str, str]:
    """cd_disciplina -> "Obrigatoria"/"Optativa", quando a grade ja foi sincronizada."""
    if not (aluno.cd_curso and aluno.cd_habilitacao):
        return {}
    linhas = db.execute(
        select(GradeCurricular.cd_disciplina, GradeCurricular.tp_disciplina).where(
            GradeCurricular.cd_curso == aluno.cd_curso,
            GradeCurricular.cd_habilitacao == aluno.cd_habilitacao,
        )
    ).all()
    return {cd: ("Obrigatoria" if tp == 1 else "Optativa") for cd, tp in linhas if tp is not None}


def _to_desempenho_output(d: Desempenho, faltas: Optional[dict[str, int]] = None,
                          tipos: Optional[dict[str, str]] = None) -> DesempenhoOutput:
    return DesempenhoOutput(
        disciplina=_to_disciplina_output(d.disciplina, (tipos or {}).get(d.cd_disciplina)),
        cd_periodo=d.cd_periodo,
        ds_periodo=d.ds_periodo,
        nota_parcial1=d.nota_parcial1,
        nota_parcial2=d.nota_parcial2,
        nota_final=d.nota_final,
        media=d.media,
        pc_frequencia=d.pc_frequencia,
        st_historico=d.st_historico,
        situacao=SITUACAO_POR_STATUS.get(d.st_historico or "", d.st_historico),
        risco_reprovacao=_calcular_risco(d),
        # compatibilidade: no UnifOR, parcial1/parcial2/final sao AV1/AV2/AV3
        nota_av1=float(d.nota_parcial1) if d.nota_parcial1 is not None else None,
        nota_av2=float(d.nota_parcial2) if d.nota_parcial2 is not None else None,
        nota_av3=float(d.nota_final) if d.nota_final is not None else None,
        frequencia=float(d.pc_frequencia) if d.pc_frequencia is not None else None,
        num_faltas=(faltas or {}).get(d.cd_disciplina),
        semestre_letivo=d.cd_periodo,
    )


def _desempenhos(db: Session, nr_matricula: int, cd_periodo: Optional[int] = None) -> list[Desempenho]:
    stmt = (
        select(Desempenho)
        .options(joinedload(Desempenho.disciplina))
        .where(Desempenho.nr_matricula == nr_matricula)
        .order_by(Desempenho.cd_periodo, Desempenho.cd_disciplina)
    )
    if cd_periodo is not None:
        stmt = stmt.where(Desempenho.cd_periodo == cd_periodo)
    return list(db.execute(stmt).scalars().all())


# --- endpoints ---


def get_perfil(db: Session, nr_matricula: int) -> AlunoOutput:
    aluno = _get_aluno(db, nr_matricula)
    cd_periodo = _ultimo_periodo_com_notas(db, nr_matricula)
    ds_periodo = None
    if cd_periodo is not None:
        ds_periodo = db.execute(
            select(Desempenho.ds_periodo).where(
                Desempenho.nr_matricula == nr_matricula,
                Desempenho.cd_periodo == cd_periodo,
            ).limit(1)
        ).scalar()

    semestre_corrente = _semestre_corrente(db, nr_matricula)
    return AlunoOutput(
        matricula=aluno.nr_matricula,
        nome=aluno.nm_pessoa,
        cpf=aluno.cpf,
        sexo=aluno.sexo,
        curso=aluno.nm_curso,
        cd_curso=aluno.cd_curso,
        cd_habilitacao=aluno.cd_habilitacao,
        ultimo_periodo_com_notas=ds_periodo,
        semestre_corrente=semestre_corrente,
        semestre_atual=semestre_corrente,   # compatibilidade com o agente
        status_aluno=None,                  # nao existe no UnifOR raspado
    )


def get_historico(db: Session, nr_matricula: int) -> list[HistoricoPeriodoOutput]:
    _get_aluno(db, nr_matricula)

    aluno = _get_aluno(db, nr_matricula)
    faltas = _faltas_por_disciplina(db, nr_matricula)
    tipos = _tipos_da_grade(db, aluno)

    periodos: dict[int, list[DesempenhoOutput]] = defaultdict(list)
    descricoes: dict[int, str] = {}
    for d in _desempenhos(db, nr_matricula):
        periodos[d.cd_periodo].append(_to_desempenho_output(d, faltas, tipos))
        descricoes.setdefault(d.cd_periodo, d.ds_periodo)

    return [
        HistoricoPeriodoOutput(
            cd_periodo=cd_periodo,
            ds_periodo=descricoes[cd_periodo],
            semestre_letivo=cd_periodo,     # compatibilidade com o agente
            disciplinas=itens,
        )
        for cd_periodo, itens in sorted(periodos.items())
    ]


def get_desempenho_ultimo_periodo(db: Session, nr_matricula: int) -> list[DesempenhoOutput]:
    _get_aluno(db, nr_matricula)
    aluno = _get_aluno(db, nr_matricula)
    cd_periodo = _ultimo_periodo_com_notas(db, nr_matricula)
    if cd_periodo is None:
        return []
    faltas = _faltas_por_disciplina(db, nr_matricula)
    tipos = _tipos_da_grade(db, aluno)
    return [_to_desempenho_output(d, faltas, tipos) for d in _desempenhos(db, nr_matricula, cd_periodo)]


def get_disciplinas_semestre_corrente(db: Session, nr_matricula: int) -> list[DisciplinaOutput]:
    """Disciplinas em que o aluno esta matriculado agora.

    Sai da frequencia, nao do historico: o Historico so ganha a linha da
    disciplina quando o periodo fecha, entao ele descreve o passado. A frequencia
    e o unico dado do UnifOR sobre o semestre em andamento.
    """
    aluno = _get_aluno(db, nr_matricula)
    tipos = _tipos_da_grade(db, aluno)

    # fonte preferida: a tela "Disciplinas em curso", que traz sala, horario,
    # status da matricula e a carga horaria do semestre corrente
    em_curso = db.execute(
        select(DisciplinaEmCurso, Disciplina)
        .join(Disciplina, Disciplina.cd_disciplina == DisciplinaEmCurso.cd_disciplina)
        .where(DisciplinaEmCurso.nr_matricula == nr_matricula)
        .order_by(DisciplinaEmCurso.cd_disciplina, DisciplinaEmCurso.nr_turma)
    ).all()
    if em_curso:
        # a grade de cada disciplina, para o campo horario sair legivel e com sala
        aulas = db.execute(
            select(AulaHorario).where(AulaHorario.nr_matricula == nr_matricula)
            .order_by(AulaHorario.nr_dia_semana, AulaHorario.hr_inicio)
        ).scalars().all()
        grade: dict[str, list[str]] = defaultdict(list)
        for aula in aulas:
            texto = _horario_legivel(aula.dia_semana, aula.hr_inicio, aula.hr_fim, aula.cd_sala)
            if texto and texto not in grade[aula.cd_disciplina]:
                grade[aula.cd_disciplina].append(texto)

        vistas: set[str] = set()
        saida = []
        for matricula, disciplina in em_curso:
            if disciplina.cd_disciplina in vistas:
                continue          # uma linha por disciplina, nao por turma
            vistas.add(disciplina.cd_disciplina)
            saida.append(_to_disciplina_output(
                disciplina, tipos.get(disciplina.cd_disciplina), matricula,
                ", ".join(grade.get(disciplina.cd_disciplina, [])) or None))
        return saida

    # fallback: quem esta na frequencia do ano corrente
    ano = db.execute(
        select(func.max(FrequenciaMensal.ano)).where(FrequenciaMensal.nr_matricula == nr_matricula)
    ).scalar()
    if ano is None:
        return []

    disciplinas = db.execute(
        select(Disciplina)
        .join(FrequenciaMensal, FrequenciaMensal.cd_disciplina == Disciplina.cd_disciplina)
        .where(FrequenciaMensal.nr_matricula == nr_matricula, FrequenciaMensal.ano == ano)
        .distinct()
        .order_by(Disciplina.cd_disciplina)
    ).scalars().all()
    return [_to_disciplina_output(d, tipos.get(d.cd_disciplina)) for d in disciplinas]


def get_disciplina_por_codigo(db: Session, nr_matricula: int, codigo: str) -> DesempenhoOutput:
    """Desempenho mais recente do aluno na disciplina informada."""
    _get_aluno(db, nr_matricula)
    d = db.execute(
        select(Desempenho)
        .options(joinedload(Desempenho.disciplina))
        .where(
            Desempenho.nr_matricula == nr_matricula,
            func.upper(Desempenho.cd_disciplina) == codigo.strip().upper(),
        )
        .order_by(Desempenho.cd_periodo.desc())
        .limit(1)
    ).scalar_one_or_none()

    if d is None:
        raise ApiError(
            status.HTTP_404_NOT_FOUND,
            "DISCIPLINA_NAO_ENCONTRADA",
            f"Disciplina {codigo} não encontrada para este aluno",
        )
    aluno = _get_aluno(db, nr_matricula)
    return _to_desempenho_output(d, _faltas_por_disciplina(db, nr_matricula), _tipos_da_grade(db, aluno))


def get_frequencia(db: Session, nr_matricula: int, ano: Optional[int] = None) -> list[FrequenciaDisciplinaOutput]:
    """Frequência do semestre corrente, agregada por disciplina.

    Uma disciplina com mais de um encontro semanal tem mais de uma turma, cada
    uma com sua contagem — por isso as turmas são somadas aqui.
    """
    _get_aluno(db, nr_matricula)

    if ano is None:
        ano = db.execute(
            select(func.max(FrequenciaMensal.ano)).where(FrequenciaMensal.nr_matricula == nr_matricula)
        ).scalar()
    if ano is None:
        return []

    linhas = list(db.execute(
        select(FrequenciaMensal, Disciplina)
        .join(Disciplina, Disciplina.cd_disciplina == FrequenciaMensal.cd_disciplina)
        .where(FrequenciaMensal.nr_matricula == nr_matricula, FrequenciaMensal.ano == ano)
        .order_by(FrequenciaMensal.cd_disciplina, FrequenciaMensal.nr_mes)
    ).all())

    por_disciplina: dict[str, dict] = {}
    for freq, disciplina in linhas:
        agrupado = por_disciplina.setdefault(freq.cd_disciplina, {
            "nm_disciplina": disciplina.nm_disciplina,
            "faltas": 0,
            "presencas": 0,
            "pc": None,
            "meses": defaultdict(lambda: {"faltas": 0, "presencas": 0, "disponivel": False}),
        })
        agrupado["faltas"] += freq.nr_faltas or 0
        agrupado["presencas"] += freq.nr_presencas or 0
        if freq.pc_frequencia is not None:
            agrupado["pc"] = freq.pc_frequencia
        mes = agrupado["meses"][freq.nr_mes]
        mes["faltas"] += freq.nr_faltas or 0
        mes["presencas"] += freq.nr_presencas or 0
        mes["disponivel"] = mes["disponivel"] or bool(freq.mes_disponivel)

    return [
        FrequenciaDisciplinaOutput(
            cd_disciplina=cd_disciplina,
            nm_disciplina=dados["nm_disciplina"],
            ano=ano,
            nr_faltas=dados["faltas"],
            nr_presencas=dados["presencas"],
            pc_frequencia=dados["pc"],
            meses=[
                FrequenciaMesOutput(
                    nr_mes=nr_mes,
                    nr_faltas=valores["faltas"],
                    nr_presencas=valores["presencas"],
                    mes_disponivel=valores["disponivel"],
                )
                for nr_mes, valores in sorted(dados["meses"].items())
            ],
        )
        for cd_disciplina, dados in sorted(por_disciplina.items())
    ]


def get_horarios(db: Session, nr_matricula: int) -> list[AulaOutput]:
    """Grade semanal de aulas do semestre corrente, com sala e horário real.

    Ordena pelo dia da semana e pelo início da aula; as disciplinas sem horário
    fixo (EAD, atividades) vêm por último, com `sem_horario_fixo=True`.
    """
    _get_aluno(db, nr_matricula)
    aulas = db.execute(
        select(AulaHorario, Disciplina)
        .join(Disciplina, Disciplina.cd_disciplina == AulaHorario.cd_disciplina)
        .where(AulaHorario.nr_matricula == nr_matricula)
        .order_by(
            AulaHorario.sem_horario_fixo,
            AulaHorario.nr_dia_semana,
            AulaHorario.hr_inicio,
            AulaHorario.cd_disciplina,
        )
    ).all()

    return [
        AulaOutput(
            cd_disciplina=aula.cd_disciplina,
            nm_disciplina=disciplina.nm_disciplina,
            # compatibilidade com o agente: nome, codigo e horario ja legivel
            disciplina=disciplina.nm_disciplina,
            codigo=aula.cd_disciplina,
            horario=_horario_legivel(aula.dia_semana, aula.hr_inicio, aula.hr_fim, aula.cd_sala),
            nr_turma=aula.nr_turma,
            nr_dia_semana=aula.nr_dia_semana,
            dia_semana=aula.dia_semana,
            turno_hora=aula.turno_hora,
            hr_inicio=aula.hr_inicio,
            hr_fim=aula.hr_fim,
            cd_sala=aula.cd_sala,
            sem_horario_fixo=aula.sem_horario_fixo,
        )
        for aula, disciplina in aulas
    ]


def get_notas_em_curso(db: Session, nr_matricula: int) -> list[NotaEmCursoOutput]:
    """Notas parciais (AV1/AV2/AV3) do semestre em andamento.

    Vem da tela "Notas" - o Historico (/aluno/desempenho) so tem nota de periodo
    ja fechado, entao esta e a fonte para "como estou nesse semestre".
    """
    _get_aluno(db, nr_matricula)
    linhas = db.execute(
        select(NotaEmCurso, Disciplina)
        .join(Disciplina, Disciplina.cd_disciplina == NotaEmCurso.cd_disciplina)
        .where(NotaEmCurso.nr_matricula == nr_matricula)
        .order_by(NotaEmCurso.cd_disciplina)
    ).all()
    return [
        NotaEmCursoOutput(
            cd_disciplina=nota.cd_disciplina,
            nm_disciplina=disciplina.nm_disciplina,
            codigo=nota.cd_disciplina,
            disciplina=disciplina.nm_disciplina,
            nr_turma=nota.nr_turma,
            nota_av1=float(nota.nota_av1) if nota.nota_av1 is not None else None,
            nota_av2=float(nota.nota_av2) if nota.nota_av2 is not None else None,
            nota_av3=float(nota.nota_av3) if nota.nota_av3 is not None else None,
        )
        for nota, disciplina in linhas
    ]


def get_avaliacoes(db: Session, nr_matricula: int) -> list[AvaliacaoOutput]:
    """Datas de prova do semestre corrente, ordenadas por data.

    Provas com data (hoje ou futuro) vem primeiro, em ordem; depois as ja
    passadas; por ultimo as sem data marcada. O campo `futura` marca as que
    ainda vao acontecer, para "minhas proximas provas".
    """
    from datetime import date as _date
    _get_aluno(db, nr_matricula)
    hoje = _date.today()
    linhas = db.execute(
        select(Avaliacao, Disciplina)
        .join(Disciplina, Disciplina.cd_disciplina == Avaliacao.cd_disciplina)
        .where(Avaliacao.nr_matricula == nr_matricula)
    ).all()

    def chave_ordem(par):
        av, _ = par
        if av.data_prova is None:
            return (2, _date.max)          # sem data por ultimo
        if av.data_prova >= hoje:
            return (0, av.data_prova)      # futuras primeiro, em ordem
        return (1, av.data_prova)          # passadas depois

    saida = []
    for av, disciplina in sorted(linhas, key=chave_ordem):
        saida.append(AvaliacaoOutput(
            cd_disciplina=av.cd_disciplina,
            nm_disciplina=disciplina.nm_disciplina,
            codigo=av.cd_disciplina,
            disciplina=disciplina.nm_disciplina,
            tipo_prova=av.tipo_prova,
            nr_sequencia=av.nr_sequencia,
            data_prova=av.data_prova,
            futura=av.data_prova is not None and av.data_prova >= hoje,
            situacao=av.situacao,
        ))
    return saida


def get_situacao_academica(db: Session, nr_matricula: int) -> SituacaoAcademicaOutput:
    """Progresso no curso, derivado da grade curricular + histórico.

    O UnifOR não expõe carga exigida vs obtida pronta (gap 2 do schema), então
    o obrigatório é calculado aqui: exigido = soma da carga das disciplinas
    obrigatórias da grade; obtido = soma das que o aluno já tem aprovadas.
    A carga optativa exigida continua desconhecida e sai como `null`.
    """
    aluno = _get_aluno(db, nr_matricula)

    oficial = db.get(SituacaoAcademicaModel, nr_matricula)

    cd_curso = aluno.cd_curso
    cd_habilitacao = aluno.cd_habilitacao
    grade = list(db.execute(
        select(GradeCurricular, Disciplina)
        .join(Disciplina, Disciplina.cd_disciplina == GradeCurricular.cd_disciplina)
        .where(
            GradeCurricular.cd_curso == cd_curso,
            GradeCurricular.cd_habilitacao == cd_habilitacao,
        )
    ).all()) if cd_curso and cd_habilitacao else []

    if not grade:
        raise ApiError(
            status.HTTP_404_NOT_FOUND,
            "SITUACAO_ACADEMICA_NAO_ENCONTRADA",
            "Grade curricular ainda não sincronizada para este aluno",
        )

    aprovadas_hist = {
        d.cd_disciplina
        for d in _desempenhos(db, nr_matricula)
        if d.st_historico == "APR"
    }
    # o fluxograma marca como cursada tudo que o aluno cumpriu, INCLUSIVE
    # aproveitamento de outro curso - que o historico (APR) nao mostra
    concluidas_fluxo = {
        cd for (cd,) in db.execute(
            select(DisciplinaConcluida.cd_disciplina).where(
                DisciplinaConcluida.nr_matricula == nr_matricula)
        ).all()
    }
    # "feitas" = concluidas por qualquer fonte (historico OU fluxograma/aproveitamento)
    feitas = aprovadas_hist | concluidas_fluxo

    # disciplinas do semestre corrente que estao ativas (nao retiradas/trancadas):
    # nao sao "feitas" ainda, mas tambem nao sao "pendentes" - o aluno ja esta cursando
    em_curso = {
        cd for (cd,) in db.execute(
            select(DisciplinaEmCurso.cd_disciplina).where(
                DisciplinaEmCurso.nr_matricula == nr_matricula,
                func.coalesce(DisciplinaEmCurso.st_matricula, "NOR").notin_(("RET", "TRC")),
            )
        ).all()
    }

    obrig_obtida = optativa_obtida = 0
    obrig_total = obrig_aprovadas = obrig_cursando = 0
    carga_desconhecida = False

    for item, disciplina in grade:
        carga = disciplina.carga_horaria
        cursada = disciplina.cd_disciplina in feitas
        cursando_agora = not cursada and disciplina.cd_disciplina in em_curso

        if item.tp_disciplina == 1:
            obrig_total += 1
            if cursada:
                obrig_aprovadas += 1
                obrig_obtida += carga or 0
            elif cursando_agora:
                obrig_cursando += 1
            elif carga is None:
                # o fluxograma so preenche carga horaria de disciplina ja cursada;
                # sem ela nao da para somar o total exigido do curso
                carga_desconhecida = True
        elif cursada:
            optativa_obtida += carga or 0

    # "faltam" = obrigatorias que nao foram feitas E nao estao sendo cursadas agora
    pendentes = obrig_total - obrig_aprovadas - obrig_cursando
    # so publica a carga exigida se ela for conhecida para todas as obrigatorias
    exigida = None if carga_desconhecida else obrig_obtida + sum(
        (d.carga_horaria or 0) for i, d in grade
        if i.tp_disciplina == 1 and d.cd_disciplina not in feitas
    )
    progresso = round(obrig_aprovadas / obrig_total * 100, 1) if obrig_total else None

    # os numeros do portal mandam: derivar da grade dava 2628/2952 onde a tela
    # do UnifOR diz 2700/3204 - a regua da UNIFOR nao e a soma das cargas
    if oficial and oficial.carga_horaria_obtida:
        obtida_oficial = oficial.carga_horaria_obtida
        exigida_oficial = oficial.carga_horaria_minima_exigida or oficial.carga_horaria_total
        return SituacaoAcademicaOutput(
            carga_horaria_obrigatoria_obtida=obtida_oficial,
            carga_horaria_obrigatoria_exigida=exigida_oficial,
            progresso_obrigatoria_pct=(
                round(obtida_oficial / exigida_oficial * 100, 1) if exigida_oficial else None),
            carga_horaria_optativa_obtida=optativa_obtida,
            carga_horaria_optativa_exigida=None,
            progresso_optativa_pct=None,
            carga_horaria_cursando=oficial.carga_horaria_cursando,
            carga_horaria_total=oficial.carga_horaria_total,
            semestre_aluno=oficial.semestre_aluno,
            semestre_referencia=oficial.semestre_referencia,
            performance_media_global=(
                float(oficial.performance_media_global)
                if oficial.performance_media_global is not None else None),
            fonte="unifor",
            disciplinas_obrigatorias_total=obrig_total,
            disciplinas_obrigatorias_aprovadas=obrig_aprovadas,
            disciplinas_obrigatorias_cursando=obrig_cursando,
            disciplinas_aprovadas=len(feitas),
            disciplinas_pendentes=pendentes,
        )

    return SituacaoAcademicaOutput(
        carga_horaria_obrigatoria_obtida=obrig_obtida,
        carga_horaria_obrigatoria_exigida=exigida,
        progresso_obrigatoria_pct=progresso,
        carga_horaria_optativa_obtida=optativa_obtida,
        carga_horaria_optativa_exigida=None,
        progresso_optativa_pct=None,
        fonte="calculado",
        disciplinas_obrigatorias_total=obrig_total,
        disciplinas_obrigatorias_aprovadas=obrig_aprovadas,
        disciplinas_obrigatorias_cursando=obrig_cursando,
        disciplinas_aprovadas=len(feitas),
        disciplinas_pendentes=pendentes,
    )


def get_sincronizacoes(db: Session, nr_matricula: int) -> list[SincronizacaoLog]:
    """Última tentativa de sincronização de cada tipo — para saber a idade do cache."""
    _get_aluno(db, nr_matricula)
    linhas = list(db.execute(
        select(SincronizacaoLog)
        .where(SincronizacaoLog.nr_matricula == nr_matricula)
        .order_by(SincronizacaoLog.executado_em.desc(), SincronizacaoLog.id.desc())
    ).scalars().all())

    ultimas: dict[str, SincronizacaoLog] = {}
    for linha in linhas:
        ultimas.setdefault(linha.tipo, linha)
    return list(ultimas.values())
