"""
Formato unico de erro da API.

Toda resposta de erro (HTTPException, validacao do Pydantic ou excecao nao
tratada) sai no mesmo envelope:

    {
      "erro": {"codigo": "DISCIPLINA_NAO_ENCONTRADA", "mensagem": "..."},
      "detail": "..."
    }

`detail` e mantido por compatibilidade com os clientes que ja liam esse campo
(frontend e adapters do agente) e repete a mensagem. Novos clientes devem usar
`erro.codigo`, que e estavel, em vez de comparar o texto da mensagem.
"""
from fastapi import FastAPI, HTTPException, Request, status
from fastapi.exceptions import RequestValidationError
from fastapi.responses import JSONResponse

# Codigo padrao por status HTTP, usado quando quem levanta o erro nao informa um
_CODIGO_POR_STATUS = {
    status.HTTP_400_BAD_REQUEST: "REQUISICAO_INVALIDA",
    status.HTTP_401_UNAUTHORIZED: "NAO_AUTORIZADO",
    status.HTTP_403_FORBIDDEN: "NAO_AUTENTICADO",
    status.HTTP_404_NOT_FOUND: "NAO_ENCONTRADO",
    status.HTTP_422_UNPROCESSABLE_ENTITY: "DADOS_INVALIDOS",
    status.HTTP_500_INTERNAL_SERVER_ERROR: "ERRO_INTERNO",
    status.HTTP_502_BAD_GATEWAY: "SERVICO_INDISPONIVEL",
}


class ApiError(HTTPException):
    """HTTPException com codigo de erro estavel para o cliente."""

    def __init__(self, status_code: int, codigo: str, mensagem: str, headers: dict | None = None):
        super().__init__(status_code=status_code, detail=mensagem, headers=headers)
        self.codigo = codigo


def _resposta(status_code: int, codigo: str, mensagem: str, headers=None, extras=None) -> JSONResponse:
    corpo = {"erro": {"codigo": codigo, "mensagem": mensagem}, "detail": mensagem}
    if extras:
        corpo["erro"].update(extras)
    return JSONResponse(status_code=status_code, content=corpo, headers=headers)


def registrar_handlers_de_erro(app: FastAPI) -> None:
    @app.exception_handler(HTTPException)
    def _http_exception(request: Request, exc: HTTPException) -> JSONResponse:
        codigo = getattr(exc, "codigo", None) or _CODIGO_POR_STATUS.get(exc.status_code, "ERRO")
        mensagem = exc.detail if isinstance(exc.detail, str) else str(exc.detail)
        return _resposta(exc.status_code, codigo, mensagem, headers=getattr(exc, "headers", None))

    @app.exception_handler(RequestValidationError)
    def _validacao(request: Request, exc: RequestValidationError) -> JSONResponse:
        campos = [
            {
                "campo": ".".join(str(p) for p in erro.get("loc", []) if p != "body"),
                "erro": erro.get("msg", ""),
            }
            for erro in exc.errors()
        ]
        return _resposta(
            status.HTTP_422_UNPROCESSABLE_ENTITY,
            "DADOS_INVALIDOS",
            "Dados invalidos na requisicao",
            extras={"campos": campos},
        )

    @app.exception_handler(Exception)
    def _nao_tratada(request: Request, exc: Exception) -> JSONResponse:
        # a mensagem interna nao vai para o cliente; fica no log do container
        return _resposta(
            status.HTTP_500_INTERNAL_SERVER_ERROR,
            "ERRO_INTERNO",
            "Erro interno no servidor",
        )
