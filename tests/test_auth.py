"""Login (validado no UnifOR), register desativado e rate limiting."""
from unittest.mock import patch

import requests

from app.scraping.unifor_client import UniforAuthError
from tests.conftest import MATRICULA


def _sessao_fake(*args, **kwargs):
    class S:
        access_token = "tok"
    return S()


def test_login_credencial_invalida_vira_401(client):
    with patch("app.services.auth_service.sync_service.unifor_client.login",
               side_effect=UniforAuthError("nao")):
        r = client.post("/auth/login", json={"matricula": MATRICULA, "senha": "x"})
    assert r.status_code == 401
    assert r.json()["erro"]["codigo"] == "CREDENCIAIS_INVALIDAS"
    assert r.json()["detail"] == "Matrícula ou senha incorretos"   # contrato antigo preservado


def test_login_portal_fora_vira_502(client):
    with patch("app.services.auth_service.sync_service.unifor_client.login",
               side_effect=requests.ConnectionError("timeout")):
        r = client.post("/auth/login", json={"matricula": MATRICULA, "senha": "x"})
    assert r.status_code == 502
    assert r.json()["erro"]["codigo"] == "UNIFOR_INDISPONIVEL"


def test_login_ok_devolve_token_e_dispara_sync(client):
    with patch("app.services.auth_service.sync_service.unifor_client.login", side_effect=_sessao_fake), \
         patch("app.services.auth_service.sync_service.upsert_aluno") as upsert, \
         patch("app.controllers.auth_controller.sincronizar_em_background") as sync_bg:
        from app.models.models import Aluno
        upsert.return_value = Aluno(nr_matricula=MATRICULA, id_pessoa=1, nm_pessoa="ALUNO TESTE",
                                    nm_curso="Ciencia da Computacao")
        r = client.post("/auth/login", json={"matricula": MATRICULA, "senha": "x"})
    assert r.status_code == 200
    corpo = r.json()
    assert set(corpo) == {"access_token", "token_type", "aluno"}
    assert corpo["token_type"] == "bearer"
    assert corpo["aluno"]["matricula"] == MATRICULA
    sync_bg.assert_called_once()          # sincronizacao disparada em background


def test_register_desativado(client):
    r = client.post("/auth/register", json={
        "nome": "x", "cpf": "1", "senha": "123456", "curso": "y", "semestre_atual": "2026.2"})
    assert r.status_code == 410
    assert r.json()["erro"]["codigo"] == "CADASTRO_DESATIVADO"


def test_corpo_invalido_vira_422(client):
    r = client.post("/auth/login", json={"matricula": "abc"})
    assert r.status_code == 422
    assert r.json()["erro"]["codigo"] == "DADOS_INVALIDOS"


def test_rate_limit_por_matricula(client):
    # o teto padrao e 5/min por matricula: a 6a tentativa e 429
    with patch("app.services.auth_service.sync_service.unifor_client.login",
               side_effect=UniforAuthError("nao")):
        codigos = [client.post("/auth/login", json={"matricula": 111, "senha": "x"}).status_code
                   for _ in range(7)]
    assert 429 in codigos
    assert codigos[0] == 401
    corpo = client.post("/auth/login", json={"matricula": 111, "senha": "x"}).json()
    assert corpo["erro"]["codigo"] == "MUITAS_TENTATIVAS"
    # outra matricula nao e afetada
    with patch("app.services.auth_service.sync_service.unifor_client.login",
               side_effect=UniforAuthError("nao")):
        assert client.post("/auth/login", json={"matricula": 222, "senha": "x"}).status_code == 401
