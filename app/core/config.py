from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    DATABASE_URL: str = "mysql+pymysql://root:root@localhost:3306/tcc_universidade"
    SECRET_KEY: str = "chave-secreta-dev-troque-em-producao"
    ALGORITHM: str = "HS256"
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 4320

    class Config:
        env_file = ".env"


settings = Settings()
