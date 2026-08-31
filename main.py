from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.controllers import auth_controller, aluno_controller, financeiro_controller, webhook_controller, whatsapp_controller
from app.core.config import settings
from app.core.errors import registrar_handlers_de_erro

frontend_origins = [
    origin.strip()
    for origin in settings.FRONTEND_ORIGIN.split(",")
    if origin.strip()
]
allowed_origins = ["http://localhost:5173", *frontend_origins]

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
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(webhook_controller.router)
app.include_router(auth_controller.router, prefix="/auth", tags=["Autenticação"])
app.include_router(aluno_controller.router, prefix="/aluno", tags=["Acadêmico"])
app.include_router(financeiro_controller.router, prefix="/financeiro", tags=["Financeiro"])
app.include_router(whatsapp_controller.router, prefix="/whatsapp", tags=["WhatsApp"])


@app.get("/", tags=["Health"])
def root():
    return {"status": "ok", "message": "Agente Universitário — API v2.1.0 rodando!"}
