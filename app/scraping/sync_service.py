"""
Sincronizacao UnifOR -> banco local.

O agente nunca consulta o UnifOR ao vivo: ele le o cache que este modulo
popula. Cada uma das quatro etapas (financeiro, historico, fluxograma,
frequencia) e independente - uma falha nao derruba as outras, e toda tentativa
vira uma linha em `sincronizacao_log`.

Ordem importa: o accessToken do login dura ~7 minutos e so o Financeiro depende
dele (API REST). As tres chamadas DWR usam o cookie de sessao, que dura mais,
entao o Financeiro vai primeiro.
"""
from __future__ import annotations

import logging
from datetime import datetime, timedelta, timezone

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.core.config import settings
from app.db.session import SessionLocal
from app.models.models import (
    Aluno,
    AulaHorario,
    Desempenho,
    Disciplina,
    DisciplinaConcluida,
    DisciplinaEmCurso,
    Financeiro,
    FrequenciaMensal,
    GradeCurricular,
    SincronizacaoLog,
    Avaliacao,
    NotaEmCurso,
    SituacaoAcademica,
)
from app.scraping import unifor_client
from app.scraping.parsers import (
    aulas_de_disciplinas_em_curso,
    dados_aluno,
    dados_situacao_academica,
    linhas_avaliacoes,
    linhas_notas,
    linhas_aulas,
    linhas_disciplinas_em_curso,
    linhas_financeiro,
    linhas_fluxograma,
    linhas_frequencia,
    linhas_historico,
)

logger = logging.getLogger(__name__)

TIPOS = ("financeiro", "historico", "fluxograma", "frequencia", "horario",
         "disciplinas_em_curso", "situacao_academica", "notas", "avaliacoes")

# situacoes do extrato financeiro: 1 = Aberto, 3 = Baixado (pago)
_SITUACOES_EXTRATO = (1, 3)


# --- upserts genericos (funcionam em MySQL e SQLite; nada de ON DUPLICATE) ---


def _upsert(db: Session, modelo, filtros: dict, valores: dict) -> None:
    """Atualiza a linha que casa com `filtros`, ou insere uma nova."""
    stmt = select(modelo).filter_by(**filtros)
    linha = db.execute(stmt).scalar_one_or_none()
    if linha is None:
        db.add(modelo(**{**filtros, **valores}))
        return
    for campo, valor in valores.items():
        setattr(linha, campo, valor)


def _upsert_disciplinas(db: Session, disciplinas: list[dict]) -> None:
    """Insere disciplinas novas; nas existentes so preenche campo que esta vazio.

    A Frequencia, por exemplo, traz o nome da disciplina mas nao a carga
    horaria - nao pode apagar a carga que o Historico ja tinha trazido.
    """
    for dados in disciplinas:
        existente = db.get(Disciplina, dados["cd_disciplina"])
        if existente is None:
            db.add(Disciplina(**dados))
            continue
        for campo, valor in dados.items():
            if valor is not None and getattr(existente, campo) is None:
                setattr(existente, campo, valor)
        if dados.get("nm_disciplina"):
            existente.nm_disciplina = dados["nm_disciplina"]


def _limpar_log_antigo(db: Session, nr_matricula: int) -> None:
    """Mantem so a janela recente do log deste aluno.

    Cada login grava uma linha por etapa (hoje sete). Todo o resto do banco e
    upsert - aluno, disciplina, desempenho, frequencia e financeiro tem chave
    unica, e grade/aulas/disciplinas em curso sao substituidas inteiras -, entao
    esta e a unica tabela que cresceria sem limite.
    """
    corte = datetime.now(timezone.utc) - timedelta(days=settings.SINCRONIZACAO_LOG_DIAS)
    db.query(SincronizacaoLog).filter(
        SincronizacaoLog.nr_matricula == nr_matricula,
        SincronizacaoLog.executado_em < corte,
    ).delete(synchronize_session=False)


def _registrar(db: Session, nr_matricula: int, tipo: str, sucesso: bool, erro: str | None = None) -> None:
    db.add(SincronizacaoLog(
        nr_matricula=nr_matricula,
        tipo=tipo,
        sucesso=sucesso,
        erro=(erro or "")[:500] or None,
    ))


# --- etapas ---


def sincronizar_financeiro(db: Session, sessao, aluno: Aluno) -> int:
    """Titulos em aberto e baixados. Precisa do accessToken ainda valido."""
    total = 0
    for situacao in _SITUACOES_EXTRATO:
        bucket = unifor_client.get_extrato(
            sessao,
            id_pessoa=aluno.id_pessoa,
            matricula=str(aluno.nr_matricula),
            situacao=situacao,
            page_size=200,
        )
        for linha in linhas_financeiro(bucket, aluno.nr_matricula, aluno.id_pessoa):
            id_titulo = linha.pop("id")
            _upsert(db, Financeiro, {"id": id_titulo}, linha)
            total += 1
    return total


def sincronizar_historico(db: Session, sessao, aluno: Aluno) -> int:
    payload = unifor_client.get_historico(sessao, str(aluno.nr_matricula))
    disciplinas, desempenhos = linhas_historico(payload, aluno.nr_matricula)
    _upsert_disciplinas(db, disciplinas)
    db.flush()  # disciplina precisa existir antes do FK de desempenho

    for linha in desempenhos:
        chave = {
            "nr_matricula": linha.pop("nr_matricula"),
            "cd_disciplina": linha.pop("cd_disciplina"),
            "cd_periodo": linha.pop("cd_periodo"),
        }
        _upsert(db, Desempenho, chave, linha)
    return len(desempenhos)


def sincronizar_fluxograma(db: Session, sessao, aluno: Aluno) -> int:
    cd_curso = aluno.cd_curso or settings.UNIFOR_CD_CURSO_PADRAO
    cd_habilitacao = aluno.cd_habilitacao or settings.UNIFOR_CD_HABILITACAO_PADRAO

    payload = unifor_client.get_fluxograma(
        sessao, str(aluno.nr_matricula), cd_curso=cd_curso, cd_habilitacao=cd_habilitacao
    )
    disciplinas, grade, concluidas = linhas_fluxograma(
        payload, cd_curso, cd_habilitacao, aluno.nr_matricula)
    _upsert_disciplinas(db, disciplinas)
    db.flush()

    for linha in grade:
        chave = {
            "cd_curso": linha.pop("cd_curso"),
            "cd_habilitacao": linha.pop("cd_habilitacao"),
            "cd_disciplina": linha.pop("cd_disciplina"),
        }
        _upsert(db, GradeCurricular, chave, linha)

    # concluidas do aluno (inclui aproveitamento) - por aluno, delete-all-then-insert
    db.query(DisciplinaConcluida).filter(
        DisciplinaConcluida.nr_matricula == aluno.nr_matricula).delete()
    for linha in concluidas:
        db.add(DisciplinaConcluida(**linha))

    # guarda o curso/habilitacao efetivamente usados
    aluno.cd_curso = cd_curso
    aluno.cd_habilitacao = cd_habilitacao
    return len(grade)


def sincronizar_horario(db: Session, sessao, aluno: Aluno) -> int:
    """Grade semanal de aulas (com sala) + disciplinas sem horario fixo.

    Substitui a grade sintetica que existia no modelo antigo: aqui dia, horario
    e sala vem do Mapa de Disciplinas do proprio UnifOR.
    """
    matricula = str(aluno.nr_matricula)
    mapa = unifor_client.get_mapa_disciplinas(sessao, matricula)
    sem_horario = unifor_client.get_disciplinas_sem_horario(sessao, matricula)

    disciplinas, aulas = linhas_aulas(mapa, sem_horario, aluno.nr_matricula)
    _upsert_disciplinas(db, disciplinas)
    db.flush()

    # a grade e substituida inteira: aula que saiu do mapa nao pode ficar para tras
    db.query(AulaHorario).filter(AulaHorario.nr_matricula == aluno.nr_matricula).delete()
    for linha in aulas:
        db.add(AulaHorario(**linha))
    return len(aulas)


def sincronizar_frequencia(db: Session, sessao, aluno: Aluno, ano: int | None = None) -> int:
    """O payload nao traz o ano - injetamos o ano corrente (ver gap 3 do schema)."""
    ano = ano or datetime.now(timezone.utc).year
    payload = unifor_client.get_frequencia(sessao)
    disciplinas, frequencias = linhas_frequencia(payload, aluno.nr_matricula, ano)
    _upsert_disciplinas(db, disciplinas)
    db.flush()

    for linha in frequencias:
        chave = {
            "nr_matricula": linha.pop("nr_matricula"),
            "cd_disciplina": linha.pop("cd_disciplina"),
            "nr_turma": linha.pop("nr_turma"),
            "ano": linha.pop("ano"),
            "nr_mes": linha.pop("nr_mes"),
        }
        _upsert(db, FrequenciaMensal, chave, linha)
    return len(frequencias)


def sincronizar_disciplinas_em_curso(db: Session, sessao, aluno: Aluno) -> int:
    """Tela "Disciplinas em curso": carga horaria, sala, turma e status.

    Roda depois do mapa de horarios de proposito: os dois descrevem a grade do
    semestre, e esta tela e a fonte confirmada contra o portal - quando ela
    devolve aulas, elas substituem as do mapa.
    """
    html = unifor_client.get_disciplinas_em_curso(sessao)
    disciplinas, matriculas = linhas_disciplinas_em_curso(html, aluno.nr_matricula)
    if not matriculas:
        return 0

    _upsert_disciplinas(db, disciplinas)
    db.flush()

    # a carga horaria daqui e mais confiavel que a ausencia de dado das outras
    # telas: o Historico so tem a das disciplinas ja cursadas
    for dados in disciplinas:
        if dados.get("carga_horaria"):
            disciplina = db.get(Disciplina, dados["cd_disciplina"])
            if disciplina is not None:
                disciplina.carga_horaria = dados["carga_horaria"]

    db.query(DisciplinaEmCurso).filter(DisciplinaEmCurso.nr_matricula == aluno.nr_matricula).delete()
    for linha in matriculas:
        db.add(DisciplinaEmCurso(**linha))

    aulas = aulas_de_disciplinas_em_curso(matriculas)
    if aulas:
        db.query(AulaHorario).filter(AulaHorario.nr_matricula == aluno.nr_matricula).delete()
        for aula in aulas:
            db.add(AulaHorario(**aula))

    return len(matriculas)


def sincronizar_notas(db: Session, sessao, aluno: Aluno) -> int:
    """Notas parciais do semestre corrente (AV1/AV2/AV3), da tela "Notas"."""
    html = unifor_client.get_notas(sessao)
    disciplinas, notas = linhas_notas(html, aluno.nr_matricula)
    _upsert_disciplinas(db, disciplinas)
    db.flush()
    db.query(NotaEmCurso).filter(NotaEmCurso.nr_matricula == aluno.nr_matricula).delete()
    for linha in notas:
        db.add(NotaEmCurso(**linha))
    return len(notas)


def sincronizar_avaliacoes(db: Session, sessao, aluno: Aluno, ano: int | None = None) -> int:
    """Datas de prova do semestre corrente. A tela nao traz o ano; injetamos o corrente."""
    ano = ano or datetime.now(timezone.utc).year
    html = unifor_client.get_data_avaliacoes(sessao)
    disciplinas, avaliacoes = linhas_avaliacoes(html, aluno.nr_matricula, ano)
    _upsert_disciplinas(db, disciplinas)
    db.flush()
    db.query(Avaliacao).filter(Avaliacao.nr_matricula == aluno.nr_matricula).delete()
    for linha in avaliacoes:
        db.add(Avaliacao(**linha))
    return len(avaliacoes)


def sincronizar_situacao_academica(db: Session, sessao, aluno: Aluno) -> int:
    """Numeros oficiais do curso (carga obtida, exigida, PMG, semestre)."""
    html = unifor_client.get_situacao_academica(sessao)
    dados = dados_situacao_academica(html)
    if not dados:
        return 0
    _upsert(db, SituacaoAcademica, {"nr_matricula": aluno.nr_matricula}, dados)
    return len(dados)


# --- orquestracao ---


def upsert_aluno(db: Session, sessao, nr_matricula: int) -> Aluno:
    """Cria ou atualiza o aluno a partir do cadastro do UnifOR (get_id_pessoa)."""
    pessoa = unifor_client.get_id_pessoa(sessao, str(nr_matricula))
    dados = dados_aluno(pessoa, nr_matricula)

    aluno = db.get(Aluno, nr_matricula)
    if aluno is None:
        aluno = Aluno(**dados)
        db.add(aluno)
    else:
        for campo, valor in dados.items():
            if valor is not None:
                setattr(aluno, campo, valor)
    db.flush()
    return aluno


def sincronizar_aluno(db: Session, sessao, aluno: Aluno, ano: int | None = None) -> dict[str, object]:
    """Roda as quatro etapas para um aluno ja autenticado.

    Cada etapa e isolada: erro numa nao impede as outras, e o resultado sai
    tanto no retorno quanto em `sincronizacao_log`.
    """
    etapas = {
        "financeiro": lambda: sincronizar_financeiro(db, sessao, aluno),
        "historico": lambda: sincronizar_historico(db, sessao, aluno),
        "fluxograma": lambda: sincronizar_fluxograma(db, sessao, aluno),
        "frequencia": lambda: sincronizar_frequencia(db, sessao, aluno, ano=ano),
        "horario": lambda: sincronizar_horario(db, sessao, aluno),
        "disciplinas_em_curso": lambda: sincronizar_disciplinas_em_curso(db, sessao, aluno),
        "situacao_academica": lambda: sincronizar_situacao_academica(db, sessao, aluno),
        "notas": lambda: sincronizar_notas(db, sessao, aluno),
        "avaliacoes": lambda: sincronizar_avaliacoes(db, sessao, aluno),
    }

    _limpar_log_antigo(db, aluno.nr_matricula)

    resultado: dict[str, object] = {}
    for tipo, executar in etapas.items():
        try:
            total = executar()
            _registrar(db, aluno.nr_matricula, tipo, True)
            db.commit()
            resultado[tipo] = total
            logger.info("sync %s da matricula %s: %s registros", tipo, aluno.nr_matricula, total)
        except Exception as exc:  # uma etapa quebrada nao derruba as outras
            db.rollback()
            _registrar(db, aluno.nr_matricula, tipo, False, f"{type(exc).__name__}: {exc}")
            db.commit()
            resultado[tipo] = f"erro: {type(exc).__name__}"
            logger.warning("sync %s da matricula %s falhou: %s", tipo, aluno.nr_matricula, exc)

    return resultado


def sincronizar_em_background(nr_matricula: int, senha: str) -> dict[str, object]:
    """Entrada do BackgroundTask do login: abre a propria sessao de banco.

    A sessao do request ja foi fechada quando o background roda, entao esta
    funcao nao pode receber a `Session` do endpoint.
    """
    db = SessionLocal()
    try:
        sessao = unifor_client.login(str(nr_matricula), senha)
        aluno = upsert_aluno(db, sessao, nr_matricula)
        db.commit()
        return sincronizar_aluno(db, sessao, aluno)
    except Exception as exc:
        db.rollback()
        logger.warning("sync completo da matricula %s falhou: %s", nr_matricula, exc)
        try:
            _registrar(db, nr_matricula, "login", False, f"{type(exc).__name__}: {exc}")
            db.commit()
        except Exception:  # aluno pode nem existir ainda
            db.rollback()
        return {"erro": f"{type(exc).__name__}"}
    finally:
        db.close()
