from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.db.session import get_db
from app.schemas.schemas import RegisterInput, LoginInput, TokenOutput
from app.services import auth_service

router = APIRouter()


@router.post("/register", summary="Cadastrar novo aluno", status_code=201)
def register(dados: RegisterInput, db: Session = Depends(get_db)):
    """
    Endpoint 1 — Registra um novo usuário/aluno no sistema.
    """
    return auth_service.registrar_usuario(db, dados)


@router.post("/login", response_model=TokenOutput, summary="Login e geração de token JWT")
def login(dados: LoginInput, db: Session = Depends(get_db)):
    """
    Endpoint 2 — Autentica o usuário e retorna um JWT Bearer Token.
    """
    return auth_service.login_usuario(db, dados)
