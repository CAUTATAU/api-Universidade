"""Testes de unidade dos parsers do scraping, com dados sinteticos."""
from datetime import date
from decimal import Decimal

from app.scraping import parsers as P


def test_parse_nota():
    assert P.parse_nota("----") is None
    assert P.parse_nota("ZERO") == Decimal("0")
    assert P.parse_nota("  8.0") == Decimal("8.0")
    assert P.parse_nota(None) is None


def test_parse_inteiro():
    assert P.parse_inteiro("95") == 95
    assert P.parse_inteiro("") is None
    assert P.parse_inteiro(None) is None


def test_parse_dwr_decodifica_acento():
    dwr = (
        'var s0=[];var s1={};var s2="CIBERESPA\\u00c7O";'
        's1.nmDisciplina=s2;s0[0]=s1;'
        "DWREngine._handleResponse('x',s0);"
    )
    assert P.parse_dwr_graph(dwr) == [{"nmDisciplina": "CIBERESPAÇO"}]


def test_historico_disciplina_aninhada():
    payload = [{
        "cdDisciplina": "T999", "cdPeriodo": 261, "dsPeriodo": "2026.1",
        "nmDisciplina": "TESTE", "vlCargaHorariaDisc": "72",
        "notaParcial1": "8.0", "notaParcial2": "6.0", "notaFinal": "7.0",
        "vlMedia": "7.0", "pcFrequencia": "90", "stHistorico": "APR",
    }]
    disc, desemp = P.linhas_historico(payload, 9999999)
    assert len(disc) == 1 and disc[0]["carga_horaria"] == 72
    assert desemp[0]["nota_final"] == Decimal("7.0")
    assert desemp[0]["st_historico"] == "APR"


def test_fluxograma_concluidas_e_aproveitamento():
    payload = [
        # cursada normal
        {"cdDisciplina": "T100", "nmDisciplina": "A", "tpDisciplina": "1",
         "flVerificaCursada": "s", "vlCargaHoraria": "72"},
        # aproveitada de outro curso: cursada, com carga aproveitada
        {"cdDisciplina": "T200", "nmDisciplina": "B", "tpDisciplina": "1",
         "flVerificaCursada": "s", "vlCargaHoraria": "72", "vlCargaHorariaAproveitada": "72"},
        # ainda nao cursada
        {"cdDisciplina": "T300", "nmDisciplina": "C", "tpDisciplina": "1",
         "flVerificaCursada": "n"},
    ]
    _, grade, concluidas = P.linhas_fluxograma(payload, "10", "7", nr_matricula=9999999)
    assert len(grade) == 3                     # a grade traz todas
    feitas = {c["cd_disciplina"]: c for c in concluidas}
    assert set(feitas) == {"T100", "T200"}     # so as flVerificaCursada='s'
    assert feitas["T200"]["aproveitada"] is True
    assert feitas["T100"]["aproveitada"] is False


def test_fluxograma_sem_matricula_nao_gera_concluidas():
    payload = [{"cdDisciplina": "T100", "tpDisciplina": "1", "flVerificaCursada": "s"}]
    _, _, concluidas = P.linhas_fluxograma(payload, "10", "7")
    assert concluidas == []


def test_frequencia_soma_turmas():
    payload = [{
        "cdDisciplina": "T111", "nmDisciplina": "X",
        "turmas": [
            {"nrTurma": 1, "frequencia": [
                {"nrMesFrequencia": 8, "nrFaltas": 1, "nrPresencas": 3,
                 "nrPercentualFrequencia": "90", "fgMesDisponivel": True}]},
            {"nrTurma": 2, "frequencia": [
                {"nrMesFrequencia": 8, "nrFaltas": 2, "nrPresencas": 4,
                 "nrPercentualFrequencia": "90", "fgMesDisponivel": True}]},
        ],
    }]
    _, linhas = P.linhas_frequencia(payload, 9999999, 2026)
    # duas turmas, cada uma com um mes
    assert len(linhas) == 2
    assert {l["nr_turma"] for l in linhas} == {1, 2}


def test_horario_dois_dias():
    aulas = P.montar_aulas([
        {"dsTurnoHora": "NA", "segunda": "T1-40", "nmDisciplinaSegunda": "A", "cdSalaSegunda": "B1",
         "quinta": "T2-41", "nmDisciplinaQuinta": "B", "cdSalaQuinta": "B2"},
        {"dsTurnoHora": "MD", "quarta": None, "sexta": ""},
    ])
    assert len(aulas) == 2
    assert aulas[0]["dia_semana"] == "segunda" and aulas[0]["nr_dia_semana"] == 1
    assert aulas[1]["dia_semana"] == "quinta" and aulas[1]["nr_dia_semana"] == 4


TABELA_HTML = """
<table><tr><th>Cod</th><th>Tur</th><th>Nome</th><th>AV1</th><th>AV2</th><th>AV3</th></tr>
<tr><td>G001</td><td>10</td><td>DISC UM</td><td>10</td><td></td><td></td></tr>
<tr><td>G002</td><td>20</td><td>DISC DOIS</td><td>7.5</td><td>8.0</td><td></td></tr>
</table>
"""


def test_notas_em_curso():
    disc, notas = P.linhas_notas(TABELA_HTML, 9999999)
    assert len(notas) == 2
    n = {x["cd_disciplina"]: x for x in notas}
    assert n["G001"]["nota_av1"] == Decimal("10")
    assert n["G001"]["nota_av2"] is None
    assert n["G002"]["nota_av2"] == Decimal("8.0")


AVAL_HTML = """
<table>
<tr><th>Disciplina</th><th>Descrição</th><th>Sala</th><th>Horário</th><th>Prova</th><th>Seq</th><th>Data</th><th>Sit</th></tr>
<tr><td>G001-10</td><td>DISC UM</td><td>EAD</td><td>A FIXAR</td><td>AV2</td><td>1</td><td>21/09</td><td></td></tr>
<tr><td>G001-10</td><td>DISC UM</td><td>EAD</td><td>A FIXAR</td><td>AV2</td><td>1</td><td>09/11</td><td></td></tr>
<tr><td>G001-10</td><td>DISC UM</td><td>EAD</td><td>A FIXAR</td><td>AV2</td><td>1</td><td>09/11</td><td></td></tr>
<tr><td>G001-10</td><td>DISC UM</td><td>EAD</td><td></td><td>AV3</td><td>1</td><td></td><td>CRS</td></tr>
</table>
"""


def test_avaliacoes_mantem_datas_distintas_e_descarta_duplicata_exata():
    _, avals = P.linhas_avaliacoes(AVAL_HTML, 9999999, 2026)
    av2 = [a for a in avals if a["tipo_prova"] == "AV2"]
    # duas datas distintas para AV2 seq1 ficam; a duplicata exata (09/11) some
    assert len(av2) == 2
    assert {a["data_prova"] for a in av2} == {date(2026, 9, 21), date(2026, 11, 9)}
    av3 = [a for a in avals if a["tipo_prova"] == "AV3"]
    assert av3[0]["data_prova"] is None and av3[0]["situacao"] == "CRS"
