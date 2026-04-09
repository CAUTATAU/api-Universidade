from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.controllers import auth_controller, aluno_controller, financeiro_controller

app = FastAPI(
    title="Assistente Virtual Universitário - API",
    description="API para o sistema de assistente virtual com WhatsApp e IA",
    version="1.0.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(auth_controller.router, prefix="/auth", tags=["Autenticação"])
app.include_router(aluno_controller.router, prefix="/aluno", tags=["Acadêmico"])
app.include_router(financeiro_controller.router, prefix="/financeiro", tags=["Financeiro"])


@app.get("/", tags=["Health"])
def root():
    return {"status": "ok", "message": "API do Assistente Virtual Universitário rodando!"}
