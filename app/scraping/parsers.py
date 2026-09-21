"""
Parsing e normalizacao dos dados crus do UnifOR Online.

Duas camadas:

1. `parse_dwr_graph` - interpreta a resposta DWR (JS executavel que reconstroi
   um grafo de objetos) e devolve a estrutura Python equivalente.
2. `linhas_*` - traduzem o payload cru (nomes camelCase do sistema da UNIFOR,
   numeros como string, "----" para nota nao lancada) nas linhas prontas para
   as tabelas do banco.

Nada aqui faz I/O: da para testar tudo com os JSONs capturados do portal.
"""
from __future__ import annotations

import json
import re
import unicodedata
from datetime import date
from html.parser import HTMLParser
from decimal import Decimal, InvalidOperation

# --- parser DWR: interpreta o grafo completo (objetos aninhados, arrays de
# arrays), nao so listas achatadas de objetos escalares ---

_VAR_DECL_RE = re.compile(
    r'^var\s+(s\d+)\s*=\s*(null|true|false|"(?:\\.|[^"\\])*"|-?\d+(?:\.\d+)?|\[\]|\{\})$'
)
_FIELD_RE = re.compile(r'^(s\d+)\.(\w+)\s*=\s*(s\d+)$')
_ARRAY_RE = re.compile(r'^(s\d+)\[(\d+)\]\s*=\s*(s\d+)$')
_CALLBACK_RE = re.compile(r"DWREngine\._handleResponse\('[^']*'\s*,\s*(s\d+)\)")


def _decode_string(literal: str) -> str:
    """Decodifica o literal de string do JS.

    Usa json.loads, que trata \\uXXXX e aspas escapadas do jeito certo. O
    codigo original usava .encode("utf-8").decode("unicode_escape"), que
    corrompe acento quando o corpo ja vem em UTF-8 - era de onde saiam nomes
    como "CIBERESPA\ufffdO" nos JSONs exportados.
    """
    try:
        return json.loads(literal)
    except ValueError:
        return literal[1:-1]


def _decode_scalar(raw: str):
    if raw == "null":
        return None
    if raw == "true":
        return True
    if raw == "false":
        return False
    if raw == "[]":
        return []
    if raw == "{}":
        return {}
    if raw.startswith('"'):
        return _decode_string(raw)
    return float(raw) if "." in raw else int(raw)


def parse_dwr_graph(text: str):
    """Interpreta a resposta DWR inteira e devolve a estrutura Python
    equivalente, a partir da variavel usada em DWREngine._handleResponse."""
    env: dict[str, object] = {}

    for stmt in text.split(";"):
        stmt = stmt.strip()
        if not stmt:
            continue

        m = _VAR_DECL_RE.match(stmt)
        if m:
            name, raw = m.groups()
            env[name] = _decode_scalar(raw)
            continue

        m = _ARRAY_RE.match(stmt)
        if m:
            arrvar, idx, valvar = m.groups()
            idx = int(idx)
            arr = env.setdefault(arrvar, [])
            while len(arr) <= idx:
                arr.append(None)
            arr[idx] = env.get(valvar)
            continue

        m = _FIELD_RE.match(stmt)
        if m:
            objvar, field, valvar = m.groups()
            obj = env.setdefault(objvar, {})
            obj[field] = env.get(valvar)
            continue
        # ignora o resto (ex: a propria chamada DWREngine._handleResponse)

    cb = _CALLBACK_RE.search(text)
    root_var = cb.group(1) if cb else "s0"
    return env.get(root_var)


# --- conversores de campo ---

_NOTA_VAZIA = {"", "-", "--", "---", "----", "-----", "N/A"}


def parse_nota(valor) -> Decimal | None:
    """'----' -> None, 'ZERO' -> 0, '  8.0' -> Decimal('8.0')."""
    if valor is None:
        return None
    texto = str(valor).strip().upper()
    if texto in _NOTA_VAZIA:
        return None
    if texto == "ZERO":
        return Decimal("0")
    try:
        return Decimal(texto.replace(",", "."))
    except InvalidOperation:
        return None


def parse_inteiro(valor) -> int | None:
    """Numero que pode vir como int, string ('95') ou vazio."""
    if valor is None:
        return None
    texto = str(valor).strip()
    if texto == "" or texto in _NOTA_VAZIA:
        return None
    try:
        return int(float(texto.replace(",", ".")))
    except ValueError:
        return None


def parse_data(valor) -> date | None:
    """Datas do Financeiro vem como 'YYYY-MM-DD'."""
    if not valor:
        return None
    try:
        return date.fromisoformat(str(valor)[:10])
    except ValueError:
        return None


def parse_decimal(valor) -> Decimal | None:
    if valor is None:
        return None
    try:
        return Decimal(str(valor))
    except InvalidOperation:
        return None


def _texto(valor) -> str | None:
    if valor is None:
        return None
    texto = str(valor).strip()
    return texto or None


# --- normalizacao: payload cru -> linhas das tabelas ---


def dados_aluno(pessoa: dict, nr_matricula: int) -> dict:
    """Linha da tabela `aluno` a partir do retorno de get_id_pessoa().

    O CPF vem quebrado em base (nrCpf) e digito verificador (dvCpf); o curso
    sai da entrada de `matriculas` que corresponde a matricula usada no login
    (a mesma pessoa pode ter mais de uma matricula).
    """
    dados = pessoa.get("pessoa") or pessoa
    cpf_base = _texto(dados.get("nrCpf")) or ""
    cpf_dv = _texto(dados.get("dvCpf")) or ""
    cpf = (cpf_base + cpf_dv) or None

    nm_curso = None
    for matricula in dados.get("matriculas") or []:
        if parse_inteiro(matricula.get("matricula")) == nr_matricula:
            nm_curso = _texto(matricula.get("nmCurso"))
            break

    return {
        "nr_matricula": nr_matricula,
        "id_pessoa": parse_inteiro(dados.get("idPessoa")),
        "nm_pessoa": _texto(dados.get("nmPessoa")) or str(nr_matricula),
        "cpf": cpf[:11] if cpf else None,
        "sexo": _texto(dados.get("sexo")),
        "nm_curso": nm_curso,
    }


def linhas_historico(payload: list[dict], nr_matricula: int) -> tuple[list[dict], list[dict]]:
    """Devolve (disciplinas, desempenhos) a partir do Historico.

    O Historico traz uma linha por disciplina/periodo cursado, ja com nota,
    frequencia e situacao (APR/REF/REP/TRC).
    """
    disciplinas: dict[str, dict] = {}
    desempenhos: list[dict] = []

    for item in payload or []:
        cd_disciplina = _texto(item.get("cdDisciplina"))
        cd_periodo = parse_inteiro(item.get("cdPeriodo"))
        if not cd_disciplina or cd_periodo is None:
            continue

        disciplinas.setdefault(cd_disciplina, {
            "cd_disciplina": cd_disciplina,
            "nm_disciplina": _texto(item.get("nmDisciplina")) or cd_disciplina,
            "carga_horaria": parse_inteiro(item.get("vlCargaHorariaDisc")) or parse_inteiro(item.get("vlCargaHoraria")),
            "nr_creditos_teoricos": parse_inteiro(item.get("nrCreditosTeoricos")),
            "nr_creditos_praticos": parse_inteiro(item.get("nrCreditosPraticos")),
        })

        desempenhos.append({
            "nr_matricula": nr_matricula,
            "cd_disciplina": cd_disciplina,
            "cd_periodo": cd_periodo,
            "ds_periodo": _texto(item.get("dsPeriodo")) or str(cd_periodo),
            "nota_parcial1_raw": _texto(item.get("notaParcial1")),
            "nota_parcial2_raw": _texto(item.get("notaParcial2")),
            "nota_final_raw": _texto(item.get("notaFinal")),
            "nota_parcial1": parse_nota(item.get("notaParcial1")),
            "nota_parcial2": parse_nota(item.get("notaParcial2")),
            "nota_final": parse_nota(item.get("notaFinal")),
            "media": parse_nota(item.get("vlMedia")),
            "pc_frequencia": parse_inteiro(item.get("pcFrequencia")),
            "st_historico": _texto(item.get("stHistorico")),
            "nr_cred_validados": parse_inteiro(item.get("nrCredValidados")),
            "qt_creditos_obtidos_periodo": parse_inteiro(item.get("qtCreditosObtidosPeriodo")),
        })

    return list(disciplinas.values()), desempenhos


def linhas_fluxograma(
    payload: list[dict], cd_curso: str, cd_habilitacao: str, nr_matricula: int | None = None
) -> tuple[list[dict], list[dict], list[dict]]:
    """Devolve (disciplinas, grade_curricular, concluidas) a partir do Fluxograma.

    O Fluxograma e o curriculo do curso: toda disciplina prevista, com o
    semestre sugerido (`semestre`/`dsSemestre`) e o tipo (1=obrigatoria,
    3=optativa). Optativa vem com `semestre` nulo.

    `flVerificaCursada`='s' marca o que o ALUNO ja cumpriu - inclui aproveitamento
    de outro curso, que o historico nao mostra como APR. Isso vira `concluidas`
    (por aluno), so preenchido quando `nr_matricula` e informado.
    """
    disciplinas: dict[str, dict] = {}
    grade: dict[str, dict] = {}
    concluidas: dict[str, dict] = {}

    for item in payload or []:
        cd_disciplina = _texto(item.get("cdDisciplina"))
        if not cd_disciplina:
            continue

        disciplinas.setdefault(cd_disciplina, {
            "cd_disciplina": cd_disciplina,
            "nm_disciplina": _texto(item.get("nmDisciplina")) or cd_disciplina,
            "carga_horaria": parse_inteiro(item.get("vlCargaHoraria")) or parse_inteiro(item.get("vlCargaHorariaDisc")),
            "nr_creditos_teoricos": parse_inteiro(item.get("nrCreditosTeoricos")),
            "nr_creditos_praticos": parse_inteiro(item.get("nrCreditosPraticos")),
        })

        grade[cd_disciplina] = {
            "cd_curso": cd_curso,
            "cd_habilitacao": cd_habilitacao,
            "cd_disciplina": cd_disciplina,
            "semestre": parse_inteiro(item.get("semestre")),
            "ds_semestre": _texto(item.get("dsSemestre")),
            "tp_disciplina": parse_inteiro(item.get("tpDisciplina")),
        }

        if nr_matricula is not None and _texto(item.get("flVerificaCursada")) == "s":
            ch_aprov = parse_inteiro(item.get("vlCargaHorariaAproveitada")) or 0
            cred_aprov = parse_inteiro(item.get("nrCreditosAproveitados")) or 0
            concluidas[cd_disciplina] = {
                "nr_matricula": nr_matricula,
                "cd_disciplina": cd_disciplina,
                "aproveitada": bool(ch_aprov or cred_aprov),
            }

    return list(disciplinas.values()), list(grade.values()), list(concluidas.values())


def linhas_frequencia(payload: list[dict], nr_matricula: int, ano: int) -> tuple[list[dict], list[dict]]:
    """Devolve (disciplinas, frequencia_mensal) a partir da Frequencia.

    Uma disciplina pode ter mais de uma turma (encontros semanais diferentes),
    cada uma com sua propria contagem de faltas e presencas - por isso a
    granularidade da tabela e (disciplina, turma, ano, mes). O `ano` nao vem no
    payload: quem chama injeta.
    """
    disciplinas: dict[str, dict] = {}
    linhas: list[dict] = []

    for item in payload or []:
        cd_disciplina = _texto(item.get("cdDisciplina"))
        if not cd_disciplina:
            continue

        disciplinas.setdefault(cd_disciplina, {
            "cd_disciplina": cd_disciplina,
            "nm_disciplina": _texto(item.get("nmDisciplina")) or cd_disciplina,
            "carga_horaria": None,
            "nr_creditos_teoricos": None,
            "nr_creditos_praticos": None,
        })

        for turma in item.get("turmas") or []:
            nr_turma = parse_inteiro(turma.get("nrTurma"))
            if nr_turma is None:
                continue
            for mes in turma.get("frequencia") or []:
                nr_mes = parse_inteiro(mes.get("nrMesFrequencia"))
                if nr_mes is None:
                    continue
                linhas.append({
                    "nr_matricula": nr_matricula,
                    "cd_disciplina": cd_disciplina,
                    "nr_turma": nr_turma,
                    "ano": ano,
                    "nr_mes": nr_mes,
                    "nr_faltas": parse_inteiro(mes.get("nrFaltas")),
                    "nr_presencas": parse_inteiro(mes.get("nrPresencas")),
                    "pc_frequencia": parse_inteiro(mes.get("nrPercentualFrequencia")),
                    "mes_disponivel": bool(mes.get("fgMesDisponivel")),
                })

    return list(disciplinas.values()), linhas



# --- Horario de aula (MapaDisciplinasCursoVOFacade) ---

# Tabela mestre de slots do UnifOR: fixa, nao depende de aluno (confirmada via
# trazerInicioFimHorarios em 2026-09). Fica hardcoded para nao gastar uma
# chamada de rede por sincronizacao; unifor_client.get_inicio_fim_horarios()
# existe so para revalidar isto de tempos em tempos.
TABELA_HORARIOS: dict[str, tuple[str, str]] = {
    "MA": ("07:30", "08:20"),
    "MB": ("08:20", "09:10"),
    "MC": ("09:30", "10:20"),
    "MD": ("10:20", "11:10"),
    "ME": ("11:20", "12:10"),
    "MF": ("12:10", "13:00"),
    "TA": ("13:30", "14:20"),
    "TB": ("14:20", "15:10"),
    "TC": ("15:30", "16:20"),
    "TD": ("16:20", "17:10"),
    "TE": ("17:20", "18:10"),
    "TF": ("18:10", "19:00"),
    "NA": ("19:00", "19:50"),
    "NB": ("19:50", "20:40"),
    "NC": ("21:00", "21:50"),
    "ND": ("21:50", "22:40"),
    "NE": ("22:40", "23:30"),
    "NF": ("23:30", "23:59"),
}

# ordem das colunas do grid; o indice+1 vira nr_dia_semana (1 = segunda)
DIAS_SEMANA = ["segunda", "terca", "quarta", "quinta", "sexta", "sabado"]


def montar_aulas(mapa_rows: list[dict], tabela_horarios: dict | None = None) -> list[dict]:
    """Achata o grid do mapa de disciplinas em uma aula por (dia, slot ocupado).

    Cada linha do grid e um slot de horario e pode ter mais de um dia
    preenchido (a mesma disciplina em dias diferentes, ou disciplinas
    diferentes no mesmo horario), entao percorre as seis colunas de dia em vez
    de assumir 1:1. O codigo da turma vem como "T338-40": disciplina e turma
    separadas por hifen.
    """
    tabela = tabela_horarios or TABELA_HORARIOS
    aulas = []
    for row in mapa_rows or []:
        turno_hora = _texto(row.get("dsTurnoHora"))
        hr_inicio, hr_fim = tabela.get(turno_hora or "", (None, None))
        for indice, dia in enumerate(DIAS_SEMANA, start=1):
            cd_turma = _texto(row.get(dia))
            if not cd_turma:
                continue
            cd_disciplina, _, nr_turma = cd_turma.partition("-")
            aulas.append({
                "dia_semana": dia,
                "nr_dia_semana": indice,
                "turno_hora": turno_hora,
                "hr_inicio": hr_inicio,
                "hr_fim": hr_fim,
                "cd_disciplina": _texto(cd_disciplina),
                "nr_turma": parse_inteiro(nr_turma),
                "nm_disciplina": _texto(row.get(f"nmDisciplina{dia.capitalize()}")),
                "cd_sala": _texto(row.get(f"cdSala{dia.capitalize()}")),
            })
    return aulas


def linhas_aulas(
    mapa_rows: list[dict],
    sem_horario_rows: list[dict],
    nr_matricula: int,
) -> tuple[list[dict], list[dict]]:
    """Devolve (disciplinas, aulas) prontas para o banco.

    As disciplinas sem horario fixo (EAD, atividades) entram como aula com
    `turno_hora`/`hr_inicio`/`nr_dia_semana` nulos e `sem_horario_fixo=True` -
    assim uma pergunta do tipo "quais aulas eu tenho?" nao perde essas
    disciplinas, e quem monta a grade visual sabe que elas nao tem lugar nela.
    """
    disciplinas: dict[str, dict] = {}
    aulas: list[dict] = []

    def registra_disciplina(cd, nome):
        if cd:
            disciplinas.setdefault(cd, {
                "cd_disciplina": cd,
                "nm_disciplina": nome or cd,
                "carga_horaria": None,
                "nr_creditos_teoricos": None,
                "nr_creditos_praticos": None,
            })

    for aula in montar_aulas(mapa_rows):
        registra_disciplina(aula["cd_disciplina"], aula["nm_disciplina"])
        aulas.append({
            "nr_matricula": nr_matricula,
            "cd_disciplina": aula["cd_disciplina"],
            "nr_turma": aula["nr_turma"],
            "nr_dia_semana": aula["nr_dia_semana"],
            "dia_semana": aula["dia_semana"],
            "turno_hora": aula["turno_hora"],
            "hr_inicio": aula["hr_inicio"],
            "hr_fim": aula["hr_fim"],
            "cd_sala": aula["cd_sala"],
            "sem_horario_fixo": False,
        })

    for item in sem_horario_rows or []:
        cd_disciplina = _texto(item.get("cdDisciplina"))
        if not cd_disciplina:
            continue
        registra_disciplina(cd_disciplina, _texto(item.get("nmDisciplina")))
        aulas.append({
            "nr_matricula": nr_matricula,
            "cd_disciplina": cd_disciplina,
            "nr_turma": parse_inteiro(item.get("nrTurma")),
            "nr_dia_semana": None,
            "dia_semana": None,
            "turno_hora": None,
            "hr_inicio": None,
            "hr_fim": None,
            "cd_sala": None,
            "sem_horario_fixo": True,
        })

    return list(disciplinas.values()), aulas


# --- Disciplinas em curso (tela HTML, sem DWR) ---

class _TabelaHTML(HTMLParser):
    """Extrai as linhas da tabela cujo cabecalho contem as colunas esperadas.

    Procura pelos titulos, nao pela posicao da tabela na pagina: se a UNIFOR
    inserir outra tabela antes, ou trocar a ordem das colunas, continua achando.
    """

    def __init__(self, colunas_esperadas: set[str] | None = None):
        super().__init__(convert_charrefs=True)
        self.colunas_esperadas = colunas_esperadas or set()
        self.cabecalho: list[str] = []
        self.linhas: list[list[str]] = []
        self.todas_as_linhas: list[list[str]] = []
        self._celula: list[str] | None = None
        self._linha: list[str] = []
        self._eh_cabecalho = False

    def handle_starttag(self, tag, attrs):
        if tag == "tr":
            self._linha, self._eh_cabecalho = [], False
        elif tag in ("td", "th"):
            self._celula = []
            self._eh_cabecalho = self._eh_cabecalho or tag == "th"

    def handle_data(self, data):
        if self._celula is not None:
            self._celula.append(data)

    def handle_endtag(self, tag):
        if tag in ("td", "th") and self._celula is not None:
            self._linha.append(" ".join("".join(self._celula).split()))
            self._celula = None
        elif tag == "tr":
            if self._eh_cabecalho:
                titulos = [c.lower() for c in self._linha]
                if self.colunas_esperadas <= set(titulos):
                    self.cabecalho = titulos
            elif self.cabecalho and len(self._linha) == len(self.cabecalho):
                self.linhas.append(list(self._linha))
            if self._linha:
                self.todas_as_linhas.append(list(self._linha))
            self._linha = []


def _horario_para_aulas(codigo: str | None) -> list[dict]:
    """"N24AB" -> duas aulas (dias 2 e 4), turno N, bloco AB.

    Formato desta tela: turno (M/T/N) + um ou mais digitos de dia + bloco de
    duas letras. Diferente do formato do Mapa de Disciplinas, que traz um slot
    por linha. "A FIXAR" e horario indefinido: nao vira aula.
    """
    if not codigo:
        return []
    texto = codigo.strip().upper()
    casado = re.fullmatch(r"([MTN])(\d+)([A-F]{2})", texto)
    if not casado:
        return []

    turno, dias, bloco = casado.groups()
    inicio = TABELA_HORARIOS.get(turno + bloco[0], (None, None))[0]
    fim = TABELA_HORARIOS.get(turno + bloco[1], (None, None))[1]

    aulas = []
    for digito in dias:
        indice = int(digito) - 1          # dia 2 = segunda = indice 1 da lista
        if 1 <= indice <= len(DIAS_SEMANA):
            aulas.append({
                "nr_dia_semana": indice,
                "dia_semana": DIAS_SEMANA[indice - 1],
                "turno_hora": turno + bloco,
                "hr_inicio": inicio,
                "hr_fim": fim,
            })
    return aulas


def linhas_disciplinas_em_curso(html: str, nr_matricula: int) -> tuple[list[dict], list[dict]]:
    """Devolve (disciplinas, matriculas) da tela "Disciplinas em curso".

    A carga horaria aparece so na primeira turma de cada disciplina (as demais
    vem em branco), entao ela e propagada para as outras turmas da mesma
    disciplina.
    """
    parser = _TabelaHTML({"turma", "disciplina", "sala", "chor"})
    parser.feed(html or "")
    if not parser.cabecalho:
        return [], []

    indice = {nome: i for i, nome in enumerate(parser.cabecalho)}

    def campo(linha, nome):
        pos = indice.get(nome)
        return _texto(linha[pos]) if pos is not None and pos < len(linha) else None

    disciplinas: dict[str, dict] = {}
    matriculas: list[dict] = []
    carga_por_disciplina: dict[str, int] = {}

    for linha in parser.linhas:
        turma = campo(linha, "turma")
        if not turma:
            continue
        cd_disciplina, _, nr_turma = turma.partition("-")
        cd_disciplina = cd_disciplina.strip()
        carga = parse_inteiro(campo(linha, "chor"))
        if carga:
            carga_por_disciplina.setdefault(cd_disciplina, carga)

        nm_disciplina = campo(linha, "disciplina")
        disciplinas.setdefault(cd_disciplina, {
            "cd_disciplina": cd_disciplina,
            "nm_disciplina": nm_disciplina or cd_disciplina,
            "carga_horaria": None,
            "nr_creditos_teoricos": None,
            "nr_creditos_praticos": None,
        })

        matriculas.append({
            "nr_matricula": nr_matricula,
            "cd_disciplina": cd_disciplina,
            "nr_turma": parse_inteiro(nr_turma),
            "cd_sala": campo(linha, "sala"),
            "horario": campo(linha, "horário") or campo(linha, "horario"),
            "st_matricula": campo(linha, "st"),
            "tipo_aula": campo(linha, "tipo aula"),
        })

    for cd_disciplina, dados in disciplinas.items():
        dados["carga_horaria"] = carga_por_disciplina.get(cd_disciplina)

    return list(disciplinas.values()), matriculas


def aulas_de_disciplinas_em_curso(matriculas: list[dict]) -> list[dict]:
    """Aulas derivadas do codigo de horario desta tela, no mesmo formato que o
    Mapa de Disciplinas produz - serve de fonte quando o mapa nao responde."""
    aulas = []
    for matricula in matriculas:
        horarios = _horario_para_aulas(matricula.get("horario"))
        if not horarios:
            aulas.append({
                "nr_matricula": matricula["nr_matricula"],
                "cd_disciplina": matricula["cd_disciplina"],
                "nr_turma": matricula.get("nr_turma"),
                "nr_dia_semana": None,
                "dia_semana": None,
                "turno_hora": None,
                "hr_inicio": None,
                "hr_fim": None,
                "cd_sala": matricula.get("cd_sala"),
                "sem_horario_fixo": True,
            })
            continue
        for horario in horarios:
            aulas.append({
                "nr_matricula": matricula["nr_matricula"],
                "cd_disciplina": matricula["cd_disciplina"],
                "nr_turma": matricula.get("nr_turma"),
                "cd_sala": matricula.get("cd_sala"),
                "sem_horario_fixo": False,
                **horario,
            })
    return aulas

_ROTULOS_SITUACAO = {
    "carga horaria obtida": "carga_horaria_obtida",
    "carga horaria cursando": "carga_horaria_cursando",
    "total da carga horaria": "carga_horaria_total",
    "carga horaria minima exigida": "carga_horaria_minima_exigida",
    "semestre do aluno": "semestre_aluno",
    "performance media global": "performance_media_global",
    "semestre de referencia": "semestre_referencia",
}


def _sem_acento(texto: str) -> str:
    return "".join(
        c for c in unicodedata.normalize("NFD", texto.lower())
        if unicodedata.category(c) != "Mn"
    ).strip(" .:	")


def dados_situacao_academica(html: str) -> dict:
    """Numeros oficiais da tela "Situacao academica" (rotulo -> valor).

    A tabela nao tem cabecalho: e uma lista de pares. Os rotulos sao casados
    sem acento e sem pontuacao, para sobreviver a mudanca de grafia.
    """
    parser = _TabelaHTML()
    parser.feed(html or "")

    dados: dict = {}
    for linha in parser.todas_as_linhas:
        if len(linha) != 2:
            continue
        campo = _ROTULOS_SITUACAO.get(_sem_acento(linha[0]))
        if not campo:
            continue
        if campo == "performance_media_global":
            valor = parse_nota(linha[1])
            dados[campo] = float(valor) if valor is not None else None
        else:
            dados[campo] = parse_inteiro(linha[1])
    return dados



# --- Notas do semestre corrente (tela "Notas", HTML) ---

def linhas_notas(html: str, nr_matricula: int) -> tuple[list[dict], list[dict]]:
    """Devolve (disciplinas, notas) da tela "Notas".

    A nota parcial do semestre em andamento so existe aqui: o Historico so
    recebe nota quando o periodo fecha. Colunas: Cod, Tur, Nome, AV1, AV2, AV3.
    Celula vazia = avaliacao ainda nao lancada.
    """
    parser = _TabelaHTML({"cod", "tur", "nome", "av1"})
    parser.feed(html or "")
    if not parser.cabecalho:
        return [], []

    indice = {nome: i for i, nome in enumerate(parser.cabecalho)}

    def campo(linha, nome):
        pos = indice.get(nome)
        return _texto(linha[pos]) if pos is not None and pos < len(linha) else None

    disciplinas: dict[str, dict] = {}
    notas: list[dict] = []
    for linha in parser.linhas:
        cd = campo(linha, "cod")
        if not cd:
            continue
        nm = campo(linha, "nome")
        disciplinas.setdefault(cd, {
            "cd_disciplina": cd,
            "nm_disciplina": nm or cd,
            "carga_horaria": None,
            "nr_creditos_teoricos": None,
            "nr_creditos_praticos": None,
        })
        notas.append({
            "nr_matricula": nr_matricula,
            "cd_disciplina": cd,
            "nr_turma": parse_inteiro(campo(linha, "tur")),
            "nota_av1": parse_nota(campo(linha, "av1")),
            "nota_av2": parse_nota(campo(linha, "av2")),
            "nota_av3": parse_nota(campo(linha, "av3")),
        })
    return list(disciplinas.values()), notas


# --- Datas de prova (tela "Data das avaliacoes", HTML) ---

def _data_dia_mes(valor: str | None, ano: int) -> date | None:
    """"07/12" + ano -> date. Sem ano na tela, entao quem chama injeta o ano."""
    texto = _texto(valor)
    if not texto:
        return None
    m = re.fullmatch(r"(\d{1,2})/(\d{1,2})", texto)
    if not m:
        return None
    dia, mes = int(m.group(1)), int(m.group(2))
    try:
        return date(ano, mes, dia)
    except ValueError:
        return None


def linhas_avaliacoes(html: str, nr_matricula: int, ano: int) -> tuple[list[dict], list[dict]]:
    """Devolve (disciplinas, avaliacoes) da tela "Data das avaliacoes".

    Uma linha por prova (AV1/AV2/AV3, com sequencia). A data vem como "dd/mm"
    sem ano - o ano corrente e injetado por quem chama. Linha sem data e uma
    prova ainda sem data marcada (situacao PRO/CRS).
    """
    parser = _TabelaHTML({"disciplina", "prova", "data"})
    parser.feed(html or "")
    if not parser.cabecalho:
        return [], []

    indice = {nome: i for i, nome in enumerate(parser.cabecalho)}

    def campo(linha, *nomes):
        for nome in nomes:
            pos = indice.get(nome)
            if pos is not None and pos < len(linha):
                v = _texto(linha[pos])
                if v is not None:
                    return v
        return None

    disciplinas: dict[str, dict] = {}
    avaliacoes: list[dict] = []
    vistas: set = set()
    for linha in parser.linhas:
        turma = campo(linha, "disciplina")
        if not turma:
            continue
        cd_disciplina, _, nr_turma = turma.partition("-")
        cd_disciplina = cd_disciplina.strip()
        nome = campo(linha, "descricao", "descrição")
        disciplinas.setdefault(cd_disciplina, {
            "cd_disciplina": cd_disciplina,
            "nm_disciplina": nome or cd_disciplina,
            "carga_horaria": None,
            "nr_creditos_teoricos": None,
            "nr_creditos_praticos": None,
        })
        prova = {
            "nr_matricula": nr_matricula,
            "cd_disciplina": cd_disciplina,
            "nr_turma": parse_inteiro(nr_turma),
            "tipo_prova": campo(linha, "prova"),
            "nr_sequencia": parse_inteiro(campo(linha, "seq")),
            "data_prova": _data_dia_mes(campo(linha, "data"), ano),
            "situacao": campo(linha, "sit"),
        }
        # descarta so a linha identica repetida; datas distintas para a mesma
        # (prova, seq) sao legitimas e ficam
        chave = (prova["cd_disciplina"], prova["nr_turma"], prova["tipo_prova"],
                 prova["nr_sequencia"], prova["data_prova"])
        if chave in vistas:
            continue
        vistas.add(chave)
        avaliacoes.append(prova)
    return list(disciplinas.values()), avaliacoes

def linhas_financeiro(bucket: dict | None, nr_matricula: int, id_pessoa: int) -> list[dict]:
    """Linhas da tabela `financeiro` a partir de um bucket do extrato.

    O `id` do titulo no UnifOR e reaproveitado como PK, entao rodar o sync de
    novo atualiza a mesma linha em vez de duplicar.
    """
    linhas = []
    for titulo in (bucket or {}).get("content") or []:
        id_titulo = parse_inteiro(titulo.get("id"))
        competencia = parse_data(titulo.get("competencia"))
        vencimento = parse_data(titulo.get("vencimento"))
        if id_titulo is None or competencia is None or vencimento is None:
            continue
        linhas.append({
            "id": id_titulo,
            "nr_matricula": nr_matricula,
            "id_pessoa": id_pessoa,
            "competencia": competencia,
            "vencimento": vencimento,
            "especie": _texto(titulo.get("especie")) or "Nao informado",
            "situacao": _texto(titulo.get("situacao")) or "Desconhecido",
            "vl_titulo": parse_decimal(titulo.get("vlTitulo")) or Decimal("0"),
            "vl_a_pagar": parse_decimal(titulo.get("vlAPagar")) or Decimal("0"),
            "nm_modalidade_cobranca": _texto(titulo.get("nmModalidadeCobranca")),
            "has_checkout": bool(titulo.get("hasCheckout")),
            "bordero": parse_inteiro(titulo.get("bordero")),
        })
    return linhas
