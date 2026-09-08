from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    DATABASE_URL: str = "mysql+pymysql://root:root@localhost:3306/tcc_universidade"
    SECRET_KEY: str = "chave-secreta-dev-troque-em-producao"
    ALGORITHM: str = "HS256"
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 4320
    SQS_QUEUE_URL: str = ""
    WEBHOOK_SECRET: str = ""
    AWS_REGION: str = "us-east-1"
    DYNAMODB_TABLE_NAME: str = "Unifor-users"
    FRONTEND_ORIGIN: str = ""
    # Gap conhecido (schema-novo-banco.md): so sabemos os codigos do curso do
    # Pedro (Ciencia da Computacao = 10/7). Enquanto nao descobrirmos de onde a
    # tela tira isso por aluno, o fluxograma usa estes valores como padrao.
    UNIFOR_CD_CURSO_PADRAO: str = "10"
    UNIFOR_CD_HABILITACAO_PADRAO: str = "7"

    class Config:
        env_file = ".env"


settings = Settings()
