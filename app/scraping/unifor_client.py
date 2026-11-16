"""
Cliente HTTP para o UnifOR Online (uol.unifor.br).

Fluxo reproduzido via DevTools:

1. Login: POST JSON pra apis.unifor.br/sso/kc/auth (client fixo "login-cli",
   hardcoded no bundle JS do portal). Sucesso seta o cookie
   X-UNIFOR-API-Token (domain .unifor.br) automaticamente na Session.

2. Bootstrap por tela: antes de cada chamada DWR, visita a URL Struts/JSP
   correspondente (Referer real do navegador). Isso garante tanto o
   JSESSIONID quanto qualquer estado que o servidor prenda na sessão HTTP
   específico daquela tela - a Frequência, por exemplo, não recebe matrícula
   nenhuma como parâmetro, então parece depender inteiramente do que a
   página .do populou na sessão antes de disparar o DWR.

3. Chamada DWR: POST texto puro (Content-Type: text/plain, NÃO é JSON).
   Três facades descobertas até agora, em paths DWR diferentes:
     - HistoricoAlunoVOFacade        em /oul/dwr/exec/   (histórico, fluxograma)
     - MapaDisciplinasCursoVOFacade  em /oul/dwr/exec/   (horário de aula)
     - PaginaDisciplinaFacade        em /oul/dwrpaginadisciplina/exec/ (frequência)

A resposta do DWR não é JSON - é JS executável reconstruindo objetos
(inclusive aninhados: objeto dentro de objeto, array dentro de objeto
dentro de array). O parser genérico (parse_dwr_graph, em app/scraping/parsers.py)
interpreta esse grafo inteiro, não só listas achatadas.

Uso:
    sess = login("2013702", "senha-aqui")
    historico = get_historico(sess, "2013702")
    fluxograma = get_fluxograma(sess, "2013702")
    frequencia = get_frequencia(sess)
    horarios = get_mapa_disciplinas(sess, "2013702")

NÃO TESTADO contra o servidor real por mim (este ambiente não tem rede
pra unifor.br) - só a parte de parsing foi validada com dados reais.
get_historico e get_fluxograma já foram confirmados funcionando por você;
get_frequencia ainda não.
"""
from __future__ import annotations

import base64
import hashlib
import html
import re
import secrets
import time

import requests

from app.scraping.parsers import parse_dwr_graph

KEYCLOAK_TOKEN_URL = "https://sso.unifor.br/realms/Unifor/protocol/openid-connect/token"
KEYCLOAK_AUTH_URL = "https://sso.unifor.br/realms/Unifor/protocol/openid-connect/auth"
BROWSER_UA = (
    "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
    "(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
)
LOGIN_BASIC_AUTH = "Basic bG9naW4tY2xpOkprQnR4Ujc2R0lXVmZDU094R2xnaExKb1AwbTNLVVNq"

HISTORICO_PAGE_URL = "https://uol.unifor.br/oul/HistoricoAluno.do?method=exibirHistoricoAluno"
FLUXOGRAMA_PAGE_URL = "https://uol.unifor.br/oul/HistoricoAluno.do?method=exibirFluxogramaAluno"
FREQUENCIA_PAGE_URL = "https://uol.unifor.br/oul/FrequenciaAlunoGR.do?method=prepararFrequenciaAlunoGR"

DWR_HISTORICO_URL = "https://uol.unifor.br/oul/dwr/exec/HistoricoAlunoVOFacade.trazerHistoricoAluno.dwr"
DWR_FLUXOGRAMA_URL = "https://uol.unifor.br/oul/dwr/exec/HistoricoAlunoVOFacade.trazerFluxogramaAluno.dwr"
DWR_FREQUENCIA_URL = (
    "https://uol.unifor.br/oul/dwrpaginadisciplina/exec/"
    "PaginaDisciplinaFacade.buscarFrequenciaAlunoGR.dwr"
)

COMMON_HEADERS = {
    "Origin": "https://uol.unifor.br",
}

DEFAULT_TIMEOUT = 15


class UniforAuthError(Exception):
    """Credenciais inválidas ou erro retornado pelo /sso/kc/auth."""


def login(matricula: str, senha: str) -> requests.Session:
    """Autentica e devolve uma Session com os cookies necessários.

    Também guarda o accessToken (JWT) retornado, em session.access_token -
    necessário pra chamar a API REST do Financeiro (apis.unifor.br/core/...),
    que usa Authorization: Bearer em vez do cookie usado pelo mundo DWR.
    ATENÇÃO: esse accessToken expira em ~420s (7 min) - chamadas no
    Financeiro precisam acontecer logo após o login, ou reautenticar.
    """
    # Em nov/2026 a UNIFOR desligou o proxy apis.unifor.br/sso/kc/auth e passou
    # o login para o Keycloak em sso.unifor.br. Duas etapas:
    #   1. formulario de login do Keycloak (como o navegador faz): e o POST em
    #      login-actions/authenticate que grava o cookie X-UNIFOR-API-Token
    #      (Domain=.unifor.br) usado pelo UOL/DWR. O grant de senha NAO grava.
    #   2. grant de senha no client "login-cli": da o access token (Bearer)
    #      usado na API REST do Financeiro.
    session = requests.Session()
    session.headers["User-Agent"] = BROWSER_UA
    _login_formulario(session, matricula, senha)

    resp = session.post(
        KEYCLOAK_TOKEN_URL,
        data={
            "grant_type": "password",
            "username": matricula,
            "password": senha,
            "scope": "openid",
        },
        headers={"Accept": "application/json", "Authorization": LOGIN_BASIC_AUTH},
        timeout=DEFAULT_TIMEOUT,
    )
    if resp.status_code >= 500:
        resp.raise_for_status()  # vira UNIFOR_INDISPONIVEL no auth_service
    try:
        data = resp.json()
    except ValueError:
        data = {}
    if resp.status_code != 200 or "access_token" not in data:
        raise UniforAuthError(data.get("error_description") or "Falha na autenticação")

    session.access_token = data["access_token"]
    session.refresh_token = data.get("refresh_token")
    session.token_expires_in = data.get("expires_in")
    return session


def _login_formulario(session: requests.Session, matricula: str, senha: str) -> None:
    """Login pelo formulario HTML do Keycloak; deixa X-UNIFOR-API-Token na Session."""
    verifier = secrets.token_urlsafe(64)
    challenge = base64.urlsafe_b64encode(hashlib.sha256(verifier.encode()).digest()).rstrip(b"=").decode()
    resp = session.get(
        KEYCLOAK_AUTH_URL,
        params={
            "response_type": "code",
            "client_id": "login-web",
            "redirect_uri": "https://portaldesolucoes.unifor.br/auth/callback",
            "scope": "openid profile email",
            "state": secrets.token_urlsafe(16),
            "nonce": secrets.token_urlsafe(16),
            "code_challenge": challenge,
            "code_challenge_method": "S256",
        },
        timeout=DEFAULT_TIMEOUT,
    )
    if resp.status_code >= 500:
        resp.raise_for_status()
    form = re.search(r'<form[^>]*id="kc-form-login"[^>]*>(.*?)</form>', resp.text, re.S) \
        or re.search(r"<form[^>]*>(.*?)</form>", resp.text, re.S)
    action = re.search(r'action="([^"]+)"', form.group(0)) if form else None
    if not action:
        raise requests.HTTPError("Formulario de login do Keycloak nao encontrado")

    campos = {}
    for inp in re.finditer(r"<input[^>]*>", form.group(1)):
        nome = re.search(r'name="([^"]+)"', inp.group(0))
        valor = re.search(r'value="([^"]*)"', inp.group(0))
        if nome:
            campos[nome.group(1)] = html.unescape(valor.group(1)) if valor else ""
    campos["username"] = matricula
    campos["password"] = senha
    campos.setdefault("acessar", "")  # botao de submit; o navegador manda vazio

    resp = session.post(
        html.unescape(action.group(1)),
        data=campos,
        allow_redirects=False,
        timeout=DEFAULT_TIMEOUT,
    )
    if resp.status_code >= 500:
        resp.raise_for_status()
    if not session.cookies.get("X-UNIFOR-API-Token"):
        erro = re.search(r'id="input-error[^"]*"[^>]*>\s*([^<]+)', resp.text or "")
        raise UniforAuthError(html.unescape(erro.group(1).strip()) if erro else "Matrícula ou senha inválidas")


def _dwr_call(
    session: requests.Session,
    dwr_url: str,
    script_name: str,
    method_name: str,
    param_lines: list[str],
    page_referer: str,
):
    """Helper genérico: visita a tela .do correspondente e dispara a chamada DWR."""
    session.get(
        page_referer,
        headers={"Referer": "https://uol.unifor.br/"},
        timeout=DEFAULT_TIMEOUT,
    )

    call_id = f"call_{int(time.time() * 1000)}"
    body = (
        "callCount=1\n"
        f"c0-scriptName={script_name}\n"
        f"c0-methodName={method_name}\n"
        f"c0-id={call_id}\n"
        + "".join(line + "\n" for line in param_lines)
        + "xml=true\n"
    )
    resp = session.post(
        dwr_url,
        data=body.encode("utf-8"),
        headers={
            **COMMON_HEADERS,
            "Accept": "*/*",
            "Content-Type": "text/plain",
            "Referer": page_referer,
        },
        timeout=DEFAULT_TIMEOUT,
    )
    resp.raise_for_status()
    # o DWR nao manda charset no Content-Type; sem isto o requests assume
    # ISO-8859-1 e todo acento chega corrompido ao parser
    if not resp.encoding or resp.encoding.lower() in ("iso-8859-1", "latin-1"):
        resp.encoding = "utf-8"
    return parse_dwr_graph(resp.text)


def get_historico(session: requests.Session, matricula: str) -> list[dict]:
    """Busca o histórico acadêmico completo (todas as disciplinas/semestres já cursados)."""
    return _dwr_call(
        session,
        DWR_HISTORICO_URL,
        "HistoricoAlunoVOFacade",
        "trazerHistoricoAluno",
        ["c0-param0=boolean:false", f"c0-param1=string:{matricula}"],
        HISTORICO_PAGE_URL,
    )


def get_fluxograma(
    session: requests.Session,
    matricula: str,
    cd_curso: str = "10",
    cd_habilitacao: str = "7",
) -> list[dict]:
    """Busca a grade curricular completa do curso, já mesclada com o progresso do aluno.

    cd_curso/cd_habilitacao: códigos internos da UNIFOR pro curso e habilitação
    (defaults = Ciência da Computação, o curso do Pedro).
    """
    return _dwr_call(
        session,
        DWR_FLUXOGRAMA_URL,
        "HistoricoAlunoVOFacade",
        "trazerFluxogramaAluno",
        [
            "c0-param0=boolean:false",
            f"c0-param1=string:{matricula}",
            f"c0-param2=string:{cd_curso}",
            f"c0-param3=string:{cd_habilitacao}",
        ],
        FLUXOGRAMA_PAGE_URL,
    )


def get_frequencia(session: requests.Session) -> list[dict]:
    """Busca a frequência mês a mês de cada disciplina do semestre atual.

    Não recebe matrícula como parâmetro - parece depender inteiramente da
    sessão (JSESSIONID) já identificar o aluno logado a partir da tela
    FrequenciaAlunoGR.do visitada antes da chamada.

    Retorna uma lista de disciplinas, cada uma com uma lista "turmas", cada
    turma com uma lista "frequencia" (um item por mês: dsMesFrequencia,
    nrFaltas, nrPresencas, nrPercentualFrequencia).

    ATENÇÃO: quando a disciplina tem mais de um encontro semanal, cada
    encontro vira um nrTurma separado dentro de "turmas", cada um com sua
    própria contagem de faltas/presenças - pra bater com o percentual que
    aparece no Histórico/Fluxograma, é preciso SOMAR faltas e presenças de
    todas as turmas daquele cdDisciplina no mês, não usar uma turma isolada.
    """
    return _dwr_call(
        session,
        DWR_FREQUENCIA_URL,
        "PaginaDisciplinaFacade",
        "buscarFrequenciaAlunoGR",
        [
            "c0-param0=boolean:false",
            "c0-param1=Object:{}",
            "c0-param2=Object:{}",
            "c0-param3=null:null",
        ],
        FREQUENCIA_PAGE_URL,
    )


# --- Horario de aula: MapaDisciplinasCursoVOFacade, em /oul/dwr/exec/ (mesmo
# path do Historico/Fluxograma, facade diferente). O codigo de horario AQUI E
# DIFERENTE do dsHorario da PaginaDisciplinaFacade (ex: "N3AB"): aqui
# dsTurnoHora e turno + UMA letra ("NA"), e o dia da semana vem de qual coluna
# do grid esta preenchida, nao embutido no codigo. Nao reaproveitar
# decodificador feito para o outro formato.

MAPA_HORARIO_PAGE_URL = "https://uol.unifor.br/oul/MapaDisciplinasCurso.do?method=exibirHorario"
DWR_MAPA_DISCIPLINAS_URL = (
    "https://uol.unifor.br/oul/dwr/exec/MapaDisciplinasCursoVOFacade.trazerMapaDisciplinas.dwr"
)
DWR_DISCIPLINAS_SEM_HORARIO_URL = (
    "https://uol.unifor.br/oul/dwr/exec/"
    "MapaDisciplinasCursoVOFacade.trazerDisciplinasSemHorario.dwr"
)
DWR_INICIO_FIM_HORARIOS_URL = (
    "https://uol.unifor.br/oul/dwr/exec/MapaDisciplinasCursoVOFacade.trazerInicioFimHorarios.dwr"
)


def get_mapa_disciplinas(session: requests.Session, matricula: str) -> list[dict]:
    """Grid semanal de horarios do aluno, ainda em formato de grid (um dia por
    coluna). Use parsers.montar_aulas() para achatar em registros de aula.
    """
    return _dwr_call(
        session,
        DWR_MAPA_DISCIPLINAS_URL,
        "MapaDisciplinasCursoVOFacade",
        "trazerMapaDisciplinas",
        ["c0-param0=boolean:false", f"c0-param1=string:{matricula}"],
        MAPA_HORARIO_PAGE_URL,
    )


def get_disciplinas_sem_horario(session: requests.Session, matricula: str) -> list[dict]:
    """Disciplinas sem horario fixo (EAD/atividades) - nao aparecem no grid."""
    return _dwr_call(
        session,
        DWR_DISCIPLINAS_SEM_HORARIO_URL,
        "MapaDisciplinasCursoVOFacade",
        "trazerDisciplinasSemHorario",
        ["c0-param0=boolean:false", f"c0-param1=string:{matricula}"],
        MAPA_HORARIO_PAGE_URL,
    )


def get_inicio_fim_horarios(session: requests.Session) -> list[dict]:
    """Revalida a tabela mestre de slots (parsers.TABELA_HORARIOS) contra o servidor.

    Nao depende de matricula e nao entra na sincronizacao: os slots sao fixos,
    entao isto serve so para conferir de tempos em tempos se a UNIFOR mudou os
    horarios.
    """
    return _dwr_call(
        session,
        DWR_INICIO_FIM_HORARIOS_URL,
        "MapaDisciplinasCursoVOFacade",
        "trazerInicioFimHorarios",
        ["c0-param0=boolean:false"],
        MAPA_HORARIO_PAGE_URL,
    )


# --- Disciplinas em curso: tela Struts renderizada no servidor (nao tem DWR).
# A tabela vem no HTML da propria pagina; o parsing fica em parsers.py. E a
# unica fonte confirmada da carga horaria das disciplinas do semestre corrente:
# o Historico so ganha a linha quando o periodo fecha, e o Fluxograma so
# preenche carga de disciplina ja cursada.

DISCIPLINAS_EM_CURSO_URL = "https://uol.unifor.br/oul/Acesso.do?method=parse&objetoCodigo=23308"
SITUACAO_ACADEMICA_URL = "https://uol.unifor.br/oul/Acesso.do?method=parse&objetoCodigo=23305"
NOTAS_URL = "https://uol.unifor.br/oul/Acesso.do?method=parse&objetoCodigo=23302"
DATA_AVALIACOES_URL = "https://uol.unifor.br/oul/Acesso.do?method=parse&objetoCodigo=23304"


def get_disciplinas_em_curso(session: requests.Session) -> str:
    """HTML da tela "Disciplinas em curso" (turma, sala, horario, CHor, status).

    Nao recebe matricula: a sessao ja identifica o aluno. A pagina declara
    charset windows-1252, entao o encoding e fixado antes de ler o texto.
    """
    resp = session.get(
        DISCIPLINAS_EM_CURSO_URL,
        headers={**COMMON_HEADERS, "Referer": "https://uol.unifor.br/"},
        timeout=DEFAULT_TIMEOUT,
    )
    resp.raise_for_status()
    resp.encoding = "windows-1252"
    return resp.text


def get_notas(session: requests.Session) -> str:
    """HTML da tela "Notas": AV1/AV2/AV3 do semestre CORRENTE.

    E a unica fonte da nota parcial do semestre em andamento - o Historico so
    recebe nota quando o periodo fecha.
    """
    resp = session.get(
        NOTAS_URL,
        headers={**COMMON_HEADERS, "Referer": "https://uol.unifor.br/"},
        timeout=DEFAULT_TIMEOUT,
    )
    resp.raise_for_status()
    resp.encoding = "windows-1252"
    return resp.text


def get_data_avaliacoes(session: requests.Session) -> str:
    """HTML da tela "Data das avaliacoes": datas de prova do semestre corrente."""
    resp = session.get(
        DATA_AVALIACOES_URL,
        headers={**COMMON_HEADERS, "Referer": "https://uol.unifor.br/"},
        timeout=DEFAULT_TIMEOUT,
    )
    resp.raise_for_status()
    resp.encoding = "windows-1252"
    return resp.text


def get_situacao_academica(session: requests.Session) -> str:
    """HTML da tela "Situacao academica".

    Traz os numeros oficiais do curso - carga obtida, cursando, total, minima
    exigida, semestre do aluno, performance media global e semestre de
    referencia. Sao os valores da regua da UNIFOR: derivar isso do fluxograma
    dava numero diferente.
    """
    resp = session.get(
        SITUACAO_ACADEMICA_URL,
        headers={**COMMON_HEADERS, "Referer": "https://uol.unifor.br/"},
        timeout=DEFAULT_TIMEOUT,
    )
    resp.raise_for_status()
    resp.encoding = "windows-1252"
    return resp.text


# --- Financeiro: API REST em apis.unifor.br, mundo completamente separado do
# DWR acima. Usa Authorization: Bearer com o accessToken do login (não
# cookie), e as respostas já são JSON de verdade - não precisa do parser. ---

API_BASE = "https://apis.unifor.br/core"


def _api_headers(session: requests.Session) -> dict:
    if not getattr(session, "access_token", None):
        raise UniforAuthError(
            "Session sem access_token - login() precisa ter sido chamado "
            "e ele pode ter expirado (dura só ~7 min)."
        )
    return {
        **COMMON_HEADERS,
        "Accept": "application/json, text/plain, */*",
        "Authorization": f"Bearer {session.access_token}",
        "Referer": "https://uol.unifor.br/",
    }


def get_id_pessoa(session: requests.Session, matricula: str) -> dict:
    """Resolve a matrícula acadêmica pro idPessoa usado no sistema Financeiro
    (são cadastros diferentes - o Financeiro é compartilhado com outras
    entidades do grupo Edson Queiroz, não só a UNIFOR).

    Retorna o dict completo, incluindo "matriculas" - pode ter mais de uma
    (ex: se o aluno trocou de curso, ambas aparecem ligadas à mesma pessoa).
    """
    resp = session.get(
        f"{API_BASE}/pessoa/matricula/{matricula}",
        headers=_api_headers(session),
        timeout=DEFAULT_TIMEOUT,
    )
    resp.raise_for_status()
    return resp.json()


def get_extrato(
    session: requests.Session,
    id_pessoa: int,
    matricula: str | None = None,
    situacao: int | None = None,
    cd_periodo: int = 0,
    page: int = 1,
    page_size: int = 10,
    is_cancelados: bool = False,
) -> dict:
    """Busca títulos financeiros (mensalidades etc) do aluno.

    situacao: 1 = Aberto, 3 = Baixado (pago). Sem informar, o comportamento
    observado foi inconsistente (às vezes nenhum bucket populado) - melhor
    sempre passar 1 ou 3 explicitamente e fazer uma chamada pra cada.

    Retorna o bucket correspondente ao código pedido:
    {"situacao": "Aberto", "content": [...títulos...], "current_page": 1,
     "total_pages": 1, "total_elements": 5}
    Ou None se esse código não veio na resposta.
    """
    params = {
        "especie": "ALL",
        "idPessoaCliente": id_pessoa,
        "page": page,
        "pageSize": page_size,
        "cdsPeriodo": cd_periodo,
        "isCancelados": str(is_cancelados).lower(),
    }
    if matricula is not None:
        params["nrMatriculaCliente"] = matricula
    if situacao is not None:
        params["stTitulos"] = situacao

    resp = session.get(
        f"{API_BASE}/extrato",
        params=params,
        headers=_api_headers(session),
        timeout=DEFAULT_TIMEOUT,
    )
    resp.raise_for_status()
    buckets = resp.json()

    for bucket in buckets:
        if situacao is not None and bucket.get("code") != situacao:
            continue
        paginacao = bucket.get("paginacao")
        if not paginacao:
            continue
        return {
            "situacao": bucket.get("descricao"),
            "content": paginacao.get("content", []),
            "current_page": paginacao.get("currentPage"),
            "total_pages": paginacao.get("totalPages"),
            "total_elements": paginacao.get("totalElements"),
        }
    return None


def get_periodos_financeiros(session: requests.Session, matricula: str) -> list[dict]:
    """Lista os períodos letivos disponíveis pro filtro cdsPeriodo do extrato."""
    resp = session.get(
        f"{API_BASE}/extrato/periodos",
        params={"nrMatriculaCliente": matricula},
        headers=_api_headers(session),
        timeout=DEFAULT_TIMEOUT,
    )
    resp.raise_for_status()
    return resp.json()
