from sqlalchemy.orm import Session
from passlib.context import CryptContext
from fastapi import HTTPException, status

from app.models.models import Usuario, Aluno
from app.schemas.schemas import RegisterInput, LoginInput, TokenOutput
from app.core.security import create_access_token

pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")


def hash_senha(senha: str) -> str:
    return pwd_context.hash(senha)


def verificar_senha(senha: str, hash: str) -> bool:
    return pwd_context.verify(senha, hash)


def registrar_usuario(db: Session, dados: RegisterInput) -> dict:
    if db.query(Usuario).filter(Usuario.email == dados.email).first():
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="E-mail já cadastrado",
        )
    if db.query(Aluno).filter(Aluno.matricula == dados.matricula).first():
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Matrícula já cadastrada",
        )

    usuario = Usuario(
        nome=dados.nome,
        email=dados.email,
        senha_hash=hash_senha(dados.senha),
        tipo="aluno",
    )
    db.add(usuario)
    db.flush()

    aluno = Aluno(
        usuario_id=usuario.id,
        matricula=dados.matricula,
        curso=dados.curso,
        periodo=dados.periodo,
    )
    db.add(aluno)
    db.commit()
    db.refresh(usuario)

    return {"message": "Usuário registrado com sucesso", "id": usuario.id}


def login_usuario(db: Session, dados: LoginInput) -> TokenOutput:
    usuario = db.query(Usuario).filter(Usuario.email == dados.email).first()

    if not usuario or not verificar_senha(dados.senha, usuario.senha_hash):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="E-mail ou senha incorretos",
        )

    token = create_access_token(data={"sub": str(usuario.id), "email": usuario.email, "tipo": usuario.tipo})
    return TokenOutput(access_token=token)
