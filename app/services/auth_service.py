import bcrypt
from sqlalchemy.orm import Session
from fastapi import status

from app.core.errors import ApiError

from app.models.models import Aluno
from app.schemas.schemas import RegisterInput, LoginInput, TokenOutput, AlunoBasicInfo
from app.core.security import create_access_token

# bcrypt trunca em 72 bytes; passlib fazia isso implicitamente.
_BCRYPT_MAX_BYTES = 72
_BCRYPT_PREFIXES = (b"$2a$", b"$2b$", b"$2y$")


def _to_bytes(senha: str) -> bytes:
    return senha.encode("utf-8")[:_BCRYPT_MAX_BYTES]


def hash_senha(senha: str) -> str:
    return bcrypt.hashpw(_to_bytes(senha), bcrypt.gensalt()).decode("utf-8")


def verificar_senha(senha: str, hash: str) -> bool:
    hash_bytes = hash.encode("utf-8")

    if hash_bytes.startswith(_BCRYPT_PREFIXES):
        try:
            return bcrypt.checkpw(_to_bytes(senha), hash_bytes)
        except ValueError:
            # hash malformado no banco
            return False

    # senha em texto puro (dados do script de população)
    return senha == hash


def registrar_aluno(db: Session, dados: RegisterInput) -> dict:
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

    return {"message": "Aluno registrado com sucesso", "matricula": aluno.id}


def login_aluno(db: Session, dados: LoginInput) -> TokenOutput:
    aluno = db.query(Aluno).filter(Aluno.id == dados.matricula).first()

    if not aluno or not verificar_senha(dados.senha, aluno.senha):
        raise ApiError(
            status.HTTP_401_UNAUTHORIZED,
            "CREDENCIAIS_INVALIDAS",
            "Matrícula ou senha incorretos",
        )

    token = create_access_token(data={
        "sub": str(aluno.id),
        "nome": aluno.nome,
        "curso": aluno.curso,
    })
    return TokenOutput(
        access_token=token,
        aluno=AlunoBasicInfo(matricula=aluno.id, nome=aluno.nome, curso=aluno.curso),
    )
