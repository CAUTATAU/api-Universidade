"""
Fixtures da suite de integracao.

Sobe a API real (main.app) contra um SQLite temporario, criado pelo metadata dos
models. O cliente do UnifOR e o DynamoDB sao trocados por dublês em memoria -
nenhum teste toca a rede nem a AWS. Os dados de teste sao SINTETICOS (matricula
9999999); nada de PII de aluno real entra no repositorio.
"""
import os

os.environ.setdefault("SECRET_KEY", "chave-de-teste")
os.environ.setdefault("DATABASE_URL", "sqlite://")          # placeholder; trocado abaixo
os.environ.setdefault("FRONTEND_ORIGIN", "http://testserver")
os.environ.setdefault("WEBHOOK_IPS_PERMITIDOS", "")          # checagem de origem desligada por padrao

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

import main
from app.core.security import create_access_token
from app.db.session import Base, get_db

MATRICULA = 9999999


@pytest.fixture()
def db_session(tmp_path):
    """Banco SQLite proprio por teste, com as tabelas dos models."""
    engine = create_engine(f"sqlite:///{tmp_path/'teste.db'}", connect_args={"check_same_thread": False})
    Base.metadata.create_all(engine)
    Session = sessionmaker(bind=engine, autoflush=False, autocommit=False)
    db = Session()
    try:
        yield db
    finally:
        db.close()
        engine.dispose()


@pytest.fixture()
def client(db_session):
    """TestClient com o get_db apontando para o banco do teste."""
    def _get_db():
        try:
            yield db_session
        finally:
            pass

    main.app.dependency_overrides[get_db] = _get_db
    with TestClient(main.app) as c:
        yield c
    main.app.dependency_overrides.clear()


@pytest.fixture()
def token():
    """JWT valido para a matricula de teste."""
    return create_access_token({"sub": str(MATRICULA), "nome": "ALUNO TESTE", "curso": "Teste"})


@pytest.fixture()
def auth(token):
    return {"Authorization": f"Bearer {token}"}


@pytest.fixture()
def aluno(db_session):
    """Insere o aluno de teste e devolve a instancia."""
    from app.models.models import Aluno
    a = Aluno(nr_matricula=MATRICULA, id_pessoa=123, nm_pessoa="ALUNO TESTE",
              cpf="00000000000", nm_curso="Ciencia da Computacao",
              cd_curso="10", cd_habilitacao="7")
    db_session.add(a)
    db_session.commit()
    return a
