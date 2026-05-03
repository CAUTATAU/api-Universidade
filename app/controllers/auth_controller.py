from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.db.session import get_db
from app.schemas.schemas import RegisterInput, LoginInput, TokenOutput
from app.services import auth_service

router = APIRouter()


@router.post(
    "/register",
    summary="Cadastrar novo aluno",
    description="Registra um novo aluno. A matrícula é gerada automaticamente.",
    status_code=201,
)
def register(dados: RegisterInput, db: Session = Depends(get_db)):
    return auth_service.registrar_aluno(db, dados)


@router.post(
    "/login",
    response_model=TokenOutput,
    summary="Login e geração de token JWT",
    description="Autentica o aluno com matrícula e senha. Retorna Bearer Token e dados do aluno.",
)
def login(dados: LoginInput, db: Session = Depends(get_db)):
    return auth_service.login_aluno(db, dados)
