from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.controllers import auth_controller, aluno_controller, financeiro_controller, webhook_controller, whatsapp_controller
from app.core.config import settings
from app.core.errors import registrar_handlers_de_erro

# So as origens configuradas. O localhost do desenvolvimento entra pelo .env
# (FRONTEND_ORIGIN=http://localhost:5173), nao fixo no codigo - em producao ele
# autorizava qualquer pagina servida na maquina do aluno a falar com a API.
allowed_origins = [
    origin.strip()
    for origin in settings.FRONTEND_ORIGIN.split(",")
    if origin.strip()
]

app = FastAPI(
    title="Agente Universitário — API",
    description=(
        "API REST do assistente virtual universitário integrado ao WhatsApp via Strands Agents.\n\n"
        "**Erros** seguem um formato único: "
        "`{'erro': {'codigo': '...', 'mensagem': '...'}, 'detail': '...'}`. "
        "Use `erro.codigo` (estável) em vez do texto da mensagem. "
        "O campo `detail` repete a mensagem e existe só por compatibilidade."
    ),
    version="2.1.0",
)

registrar_handlers_de_erro(app)

app.add_middleware(
    CORSMiddleware,
    allow_origins=allowed_origins,
    allow_credentials=True,
    # DELETE esta aqui por causa de DELETE /whatsapp/session: sem ele o preflight
    # do navegador barra a desvinculacao feita pelo front
    allow_methods=["GET", "POST", "DELETE", "OPTIONS"],
    allow_headers=["Authorization", "Content-Type"],
)

app.include_router(webhook_controller.router)
app.include_router(auth_controller.router, prefix="/auth", tags=["Autenticação"])
app.include_router(aluno_controller.router, prefix="/aluno", tags=["Acadêmico"])
app.include_router(financeiro_controller.router, prefix="/financeiro", tags=["Financeiro"])
app.include_router(whatsapp_controller.router, prefix="/whatsapp", tags=["WhatsApp"])


@app.get("/", tags=["Health"])
def root():
    return {"status": "ok", "message": "Agente Universitário — API v2.1.0 rodando!"}
