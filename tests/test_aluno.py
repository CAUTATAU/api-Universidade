"""Endpoints academicos, semeando o banco direto pelos models."""
from datetime import date

import pytest

from app.models.models import (
    Avaliacao, Desempenho, Disciplina, DisciplinaConcluida, DisciplinaEmCurso,
    Financeiro, FrequenciaMensal, NotaEmCurso, SituacaoAcademica,
)
from tests.conftest import MATRICULA


@pytest.fixture()
def base(db_session, aluno):
    """Semeia disciplinas + um periodo lancado + semestre corrente."""
    for cd, nome in [("T100", "ALGORITMOS"), ("T200", "BANCO"), ("G001", "OPTATIVA EAD")]:
        db_session.add(Disciplina(cd_disciplina=cd, nm_disciplina=nome, carga_horaria=72))
    # periodo ja lancado (2025.2 = 252)
    db_session.add(Desempenho(nr_matricula=MATRICULA, cd_disciplina="T100", cd_periodo=252,
                              ds_periodo="2025.2", nota_parcial1=8, nota_parcial2=7,
                              nota_final=9, media=8, pc_frequencia=95, st_historico="APR"))
    db_session.add(Desempenho(nr_matricula=MATRICULA, cd_disciplina="T200", cd_periodo=252,
                              ds_periodo="2025.2", nota_final=4, media=4,
                              pc_frequencia=60, st_historico="REF"))
    # semestre corrente
    db_session.add(DisciplinaEmCurso(nr_matricula=MATRICULA, cd_disciplina="G001", nr_turma=10,
                                     cd_sala="EAD", horario="A FIXAR", st_matricula="NOR"))
    db_session.add(NotaEmCurso(nr_matricula=MATRICULA, cd_disciplina="G001", nr_turma=10, nota_av1=10))
    db_session.add(Avaliacao(nr_matricula=MATRICULA, cd_disciplina="G001", nr_turma=10,
                             tipo_prova="AV2", nr_sequencia=1, data_prova=date(2099, 9, 21)))
    db_session.add(Avaliacao(nr_matricula=MATRICULA, cd_disciplina="G001", nr_turma=10,
                             tipo_prova="AV3", nr_sequencia=1, data_prova=None, situacao="CRS"))
    db_session.add(FrequenciaMensal(nr_matricula=MATRICULA, cd_disciplina="G001", nr_turma=10,
                                    ano=2099, nr_mes=8, nr_faltas=2, nr_presencas=6, pc_frequencia=75))
    db_session.commit()


def test_perfil(client, auth, base):
    r = client.get("/aluno/perfil", headers=auth)
    assert r.status_code == 200
    assert r.json()["matricula"] == MATRICULA


def test_perfil_sem_token(client):
    assert client.get("/aluno/perfil").status_code in (401, 403)


def test_historico(client, auth, base):
    r = client.get("/aluno/historico", headers=auth)
    assert r.status_code == 200
    periodos = r.json()
    assert periodos[0]["ds_periodo"] == "2025.2"
    assert len(periodos[0]["disciplinas"]) == 2


def test_desempenho_ultimo_periodo(client, auth, base):
    r = client.get("/aluno/desempenho", headers=auth)
    assert r.status_code == 200
    itens = r.json()
    assert all(i["ds_periodo"] == "2025.2" for i in itens)
    # compatibilidade: nota_av3 espelha nota_final, e e float (nao string)
    assert isinstance(itens[0]["nota_av3"], float)


def test_disciplina_por_codigo_404(client, auth, base):
    r = client.get("/aluno/disciplinas/NAOEXISTE", headers=auth)
    assert r.status_code == 404
    assert r.json()["erro"]["codigo"] == "DISCIPLINA_NAO_ENCONTRADA"
    assert "NAOEXISTE" in r.json()["erro"]["mensagem"]


def test_notas_em_curso(client, auth, base):
    r = client.get("/aluno/notas", headers=auth)
    assert r.status_code == 200
    notas = r.json()
    assert notas[0]["cd_disciplina"] == "G001"
    assert notas[0]["nota_av1"] == 10.0
    assert notas[0]["nota_av2"] is None


def test_calendario_avaliacoes_ordena_futuras_primeiro(client, auth, base):
    r = client.get("/aluno/calendario-avaliacoes", headers=auth)
    assert r.status_code == 200
    provas = r.json()
    assert provas[0]["futura"] is True and provas[0]["data_prova"] == "2099-09-21"
    assert provas[-1]["data_prova"] is None      # sem data por ultimo


def test_frequencia(client, auth, base):
    r = client.get("/aluno/frequencia", headers=auth)
    assert r.status_code == 200
    freq = r.json()
    assert freq[0]["cd_disciplina"] == "G001"
    assert freq[0]["nr_faltas"] == 2


def test_situacao_academica_oficial(client, auth, aluno, db_session):
    from app.models.models import GradeCurricular
    db_session.add(SituacaoAcademica(
        nr_matricula=MATRICULA, carga_horaria_obtida=2700, carga_horaria_minima_exigida=3204,
        carga_horaria_total=3204, carga_horaria_cursando=504, semestre_aluno=8,
        performance_media_global=7.95))
    # grade: 4 obrigatorias - Z1 aprovada (historico), Z4 aproveitada (fluxograma,
    # SEM APR no historico), Z2 em curso agora, Z3 nem comecada
    for cd in ("Z1", "Z2", "Z3", "Z4"):
        db_session.add(Disciplina(cd_disciplina=cd, nm_disciplina=cd))
        db_session.add(GradeCurricular(cd_curso="10", cd_habilitacao="7", cd_disciplina=cd, tp_disciplina=1))
    db_session.add(Desempenho(nr_matricula=MATRICULA, cd_disciplina="Z1", cd_periodo=252,
                              ds_periodo="2025.2", nota_final=8, media=8, st_historico="APR"))
    db_session.add(DisciplinaConcluida(nr_matricula=MATRICULA, cd_disciplina="Z4", aproveitada=True))
    db_session.add(DisciplinaEmCurso(nr_matricula=MATRICULA, cd_disciplina="Z2", nr_turma=1,
                                     st_matricula="NOR"))
    db_session.commit()
    r = client.get("/aluno/situacao-academica", headers=auth)
    assert r.status_code == 200
    s = r.json()
    assert s["fonte"] == "unifor"
    assert s["carga_horaria_obrigatoria_obtida"] == 2700
    assert s["performance_media_global"] == 7.95
    # Z1 (historico) + Z4 (aproveitada) contam como feitas; Z2 em curso; so Z3 pendente
    assert s["disciplinas_obrigatorias_total"] == 4
    assert s["disciplinas_obrigatorias_aprovadas"] == 2
    assert s["disciplinas_obrigatorias_cursando"] == 1
    assert s["disciplinas_pendentes"] == 1


def test_situacao_disciplina_trancada_conta_como_pendente(client, auth, aluno, db_session):
    from app.models.models import GradeCurricular
    db_session.add(SituacaoAcademica(nr_matricula=MATRICULA, carga_horaria_obtida=100,
                                     carga_horaria_minima_exigida=200, carga_horaria_total=200))
    db_session.add(Disciplina(cd_disciplina="Z9", nm_disciplina="Z9"))
    db_session.add(GradeCurricular(cd_curso="10", cd_habilitacao="7", cd_disciplina="Z9", tp_disciplina=1))
    # trancada (TRC) nao conta como "cursando" -> continua pendente
    db_session.add(DisciplinaEmCurso(nr_matricula=MATRICULA, cd_disciplina="Z9", nr_turma=1,
                                     st_matricula="TRC"))
    db_session.commit()
    s = client.get("/aluno/situacao-academica", headers=auth).json()
    assert s["disciplinas_obrigatorias_cursando"] == 0
    assert s["disciplinas_pendentes"] == 1


def test_financeiro_resumo(client, auth, aluno, db_session):
    db_session.add(Financeiro(id=1, nr_matricula=MATRICULA, id_pessoa=1, competencia=date(2026, 8, 1),
                              vencimento=date(2026, 8, 25), especie="Mensalidade", situacao="Aberto",
                              vl_titulo=2000, vl_a_pagar=2000))
    db_session.add(Financeiro(id=2, nr_matricula=MATRICULA, id_pessoa=1, competencia=date(2026, 7, 1),
                              vencimento=date(2026, 7, 10), especie="Mensalidade", situacao="Baixado",
                              vl_titulo=1900, vl_a_pagar=0))
    db_session.commit()
    r = client.get("/financeiro/resumo", headers=auth)
    assert r.status_code == 200
    resumo = r.json()
    assert resumo["qtd_titulos"] == 2
    assert resumo["qtd_em_aberto"] == 1
    # compatibilidade: mensalidades espelha titulos, com status_pagamento derivado
    m = {x["id"]: x for x in resumo["mensalidades"]}
    assert m[2]["status_pagamento"] == "Pago"
    assert m[1]["status_pagamento"] in ("Em aberto", "Atrasado")
