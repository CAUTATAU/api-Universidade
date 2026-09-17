"""Defesas de borda: limitador de taxa, origem do webhook e CORS."""
from app.core.seguranca_http import LimitadorDeTaxa, ip_do_cliente


class _Req:
    def __init__(self, xff=None, host="10.0.0.1"):
        self.headers = {"x-forwarded-for": xff} if xff else {}
        self.client = type("C", (), {"host": host})()


def test_limitador_janela():
    lim = LimitadorDeTaxa(limite=3, janela_segundos=60)
    assert [lim.registrar("k") for _ in range(5)] == [True, True, True, False, False]
    assert lim.registrar("outra") is True     # chave diferente nao e afetada


def test_ip_vem_do_fim_do_xforwarded():
    # o ALB poe o IP que ele viu no fim; as posicoes anteriores o cliente pode forjar
    assert ip_do_cliente(_Req("1.2.3.4, 3.226.119.5")) == "3.226.119.5"
    assert ip_do_cliente(_Req()) == "10.0.0.1"


def test_webhook_bloqueia_origem_nao_permitida(client, monkeypatch):
    from app.controllers import webhook_controller
    monkeypatch.setattr(webhook_controller.settings, "WEBHOOK_IPS_PERMITIDOS", "3.226.119.5")
    r = client.post("/webhook/whatsapp", json={"event": "x"})
    assert r.status_code == 403
    assert r.json()["erro"]["codigo"] == "ORIGEM_NAO_AUTORIZADA"


def test_webhook_secret_invalido(client, monkeypatch):
    # origem liberada, mas sem o segredo correto
    from app.controllers import webhook_controller
    monkeypatch.setattr(webhook_controller.settings, "WEBHOOK_IPS_PERMITIDOS", "")
    monkeypatch.setattr(webhook_controller.settings, "WEBHOOK_SECRET", "certo")
    r = client.post("/webhook/whatsapp", json={"event": "x"}, headers={"X-Webhook-Secret": "errado"})
    assert r.status_code == 401
    assert r.json()["erro"]["codigo"] == "WEBHOOK_SECRET_INVALIDO"


def test_cors_preflight_delete_da_origem_conhecida(client):
    r = client.options("/whatsapp/session", headers={
        "Origin": "http://testserver",
        "Access-Control-Request-Method": "DELETE",
        "Access-Control-Request-Headers": "authorization",
    })
    assert r.status_code == 200
    assert "DELETE" in r.headers.get("access-control-allow-methods", "")


def test_cors_origem_desconhecida(client):
    r = client.options("/aluno/perfil", headers={
        "Origin": "https://malicioso.example",
        "Access-Control-Request-Method": "GET",
    })
    assert r.status_code == 400
