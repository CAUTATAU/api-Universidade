from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    DATABASE_URL: str = "mysql+pymysql://root:root@localhost:3306/tcc_universidade"
    SECRET_KEY: str = "chave-secreta-dev-troque-em-producao"
    ALGORITHM: str = "HS256"
    # 24h, alinhado com o TTL da sessao do WhatsApp: o aluno reloga uma vez por
    # dia e isso ressincroniza os dados. Antes eram 3 dias, o que so aumentava a
    # janela de uso de um token vazado sem beneficio nenhum.
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 1440
    SQS_QUEUE_URL: str = ""
    WEBHOOK_SECRET: str = ""
    AWS_REGION: str = "us-east-1"
    DYNAMODB_TABLE_NAME: str = "Unifor-users"
    # Sessao do WhatsApp expira todo dia: o aluno refaz o login e, com ele, os
    # dados sao ressincronizados do UnifOR. Tambem limita a janela de uso de um
    # token vazado a 24h.
    WHATSAPP_SESSION_TTL_HORAS: int = 24
    # sincronizacao_log e a unica tabela que cresce a cada login (uma linha por
    # etapa); as demais sao upsert. Aqui fica a janela que vale a pena guardar.
    SINCRONIZACAO_LOG_DIAS: int = 90

    # Origem permitida no webhook: so a maquina da Evolution API fala ali. Lista
    # separada por virgula; vazio desliga a checagem (desenvolvimento).
    WEBHOOK_IPS_PERMITIDOS: str = ""
    # Limites do login. Cada tentativa vira um login real no portal da UNIFOR,
    # entao o teto por matricula protege a conta do aluno e o teto por IP evita
    # varredura de muitas matriculas a partir do mesmo lugar.
    LOGIN_TENTATIVAS_POR_MATRICULA: int = 5
    LOGIN_JANELA_MATRICULA_SEGUNDOS: int = 60
    LOGIN_TENTATIVAS_POR_IP: int = 30
    LOGIN_JANELA_IP_SEGUNDOS: int = 60
    WEBHOOK_REQUISICOES_POR_MINUTO: int = 120
    FRONTEND_ORIGIN: str = ""
    # Gap conhecido (schema-novo-banco.md): so sabemos os codigos do curso do
    # Pedro (Ciencia da Computacao = 10/7). Enquanto nao descobrirmos de onde a
    # tela tira isso por aluno, o fluxograma usa estes valores como padrao.
    UNIFOR_CD_CURSO_PADRAO: str = "10"
    UNIFOR_CD_HABILITACAO_PADRAO: str = "7"

    class Config:
        env_file = ".env"


settings = Settings()
