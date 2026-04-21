from sqlalchemy.orm import Session
from passlib.context import CryptContext
from fastapi import HTTPException, status

from app.models.models import Aluno
from app.schemas.schemas import RegisterInput, LoginInput, TokenOutput
from app.core.security import create_access_token

pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")


def hash_senha(senha: str) -> str:
    return pwd_context.hash(senha)


def verificar_senha(senha: str, hash: str) -> bool:
    try:
        return pwd_context.verify(senha, hash)
    except Exception:
        # senha em texto puro (dados do script de população)
        return senha == hash


def registrar_aluno(db: Session, dados: RegisterInput) -> dict:
    if db.query(Aluno).filter(Aluno.CPF == dados.cpf).first():
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="CPF já cadastrado",
        )

    aluno = Aluno(
        nome=dados.nome,
        CPF=dados.cpf,
        senha=hash_senha(dados.senha),
        curso=dados.curso,
        semestre_atual=dados.semestre_atual,
        status_aluno="Ativo",
    )
    db.add(aluno)
    db.commit()
    db.refresh(aluno)

    return {"message": "Aluno registrado com sucesso", "id": aluno.id}


def login_aluno(db: Session, dados: LoginInput) -> TokenOutput:
    aluno = db.query(Aluno).filter(Aluno.CPF == dados.cpf).first()

    if not aluno or not verificar_senha(dados.senha, aluno.senha):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="CPF ou senha incorretos",
        )

    token = create_access_token(data={
        "sub": str(aluno.id),
        "nome": aluno.nome,
        "curso": aluno.curso,
    })
    return TokenOutput(access_token=token)
