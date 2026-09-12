"""
Defesas de borda: de onde a requisicao pode vir e com que frequencia.

Duas coisas diferentes, que resolvem problemas diferentes:

- **Origem** (`exigir_origem_permitida`): o webhook do WhatsApp so pode ser
  chamado pela maquina da Evolution API. E uma lista de IPs, nao um segredo -
  quem nao esta nela nem chega ao handler.
- **Frequencia** (`LimitadorDeTaxa`): quantas vezes o mesmo chamador pode
  repetir a operacao. No login isso importa porque **cada tentativa vira um
  login real no portal da UNIFOR**: sem limite, a API vira um proxy de forca
  bruta contra a universidade, com o nosso IP na frente.

Limitacao conhecida: o contador vive na memoria do processo. Com uma task no
ECS isso e o limite real; se o servico escalar para N tasks, o teto efetivo
vira N vezes o configurado. Para um teto global de verdade seria preciso
contador compartilhado (Redis/DynamoDB) - hoje seria complexidade sem retorno.
"""
from __future__ import annotations

import logging
import time
from collections import deque

from fastapi import Request, status

from app.core.errors import ApiError

logger = logging.getLogger(__name__)


def ip_do_cliente(request: Request) -> str:
    """IP real de quem chamou, considerando ALB e CloudFront na frente.

    O ALB acrescenta o IP que ele mesmo enxergou no FIM do X-Forwarded-For.
    Por isso lemos da direita para a esquerda: as posicoes da esquerda podem
    ter sido forjadas pelo cliente, a ultima nao.
    """
    encaminhado = request.headers.get("x-forwarded-for", "")
    if encaminhado:
        partes = [p.strip() for p in encaminhado.split(",") if p.strip()]
        if partes:
            return partes[-1]
    return request.client.host if request.client else ""


def exigir_origem_permitida(request: Request, ips_permitidos: str, codigo: str) -> None:
    """Bloqueia quem nao vem de um dos IPs da lista.

    `ips_permitidos` vem da configuracao como lista separada por virgula; vazio
    desliga a checagem (util em desenvolvimento, e evita trancar a porta se o
    IP da Evolution mudar sem ninguem atualizar a variavel).
    """
    permitidos = {ip.strip() for ip in (ips_permitidos or "").split(",") if ip.strip()}
    if not permitidos:
        return

    origem = ip_do_cliente(request)
    if origem not in permitidos:
        # o IP observado vai para o log: sem ele, diagnosticar um 403 aqui vira
        # adivinhacao (o caminho passa por ALB e pode passar por CloudFront)
        logger.warning(
            "origem %s recusada em %s; x-forwarded-for=%r; permitidos=%s",
            origem, request.url.path, request.headers.get("x-forwarded-for"), sorted(permitidos),
        )
        raise ApiError(
            status.HTTP_403_FORBIDDEN,
            codigo,
            "Origem nao autorizada para este endpoint",
        )


class LimitadorDeTaxa:
    """Janela deslizante por chave, em memoria.

    Guarda o instante de cada tentativa e descarta o que saiu da janela - assim
    o limite e "N nos ultimos X segundos" de verdade, e nao um balde que zera
    de uma vez e libera uma rajada na virada.
    """

    def __init__(self, limite: int, janela_segundos: int):
        self.limite = limite
        self.janela = janela_segundos
        self._tentativas: dict[str, deque[float]] = {}

    def _agora(self) -> float:
        return time.monotonic()

    def registrar(self, chave: str) -> bool:
        """Registra uma tentativa. False quando a chave estourou o limite."""
        agora = self._agora()
        marcas = self._tentativas.setdefault(chave, deque())
        while marcas and agora - marcas[0] > self.janela:
            marcas.popleft()
        if len(marcas) >= self.limite:
            return False
        marcas.append(agora)
        return True

    def limpar_antigos(self, maximo_de_chaves: int = 10_000) -> None:
        """Evita que o dicionario cresca sem limite em memoria."""
        if len(self._tentativas) <= maximo_de_chaves:
            return
        agora = self._agora()
        vazias = [chave for chave, marcas in self._tentativas.items()
                  if not marcas or agora - marcas[-1] > self.janela]
        for chave in vazias:
            self._tentativas.pop(chave, None)


def exigir_dentro_do_limite(limitadores: list[tuple[LimitadorDeTaxa, str]], codigo: str,
                            mensagem: str) -> None:
    """Aplica varios limitadores (ex.: por matricula e por IP) de uma vez."""
    for limitador, chave in limitadores:
        limitador.limpar_antigos()
        if not limitador.registrar(chave):
            raise ApiError(status.HTTP_429_TOO_MANY_REQUESTS, codigo, mensagem)
