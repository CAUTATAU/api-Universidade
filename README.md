# 🎓 API - Assistente Virtual Universitário

FastAPI · SQLAlchemy · MySQL · JWT · Pydantic v2

---

## 📁 Estrutura do Projeto (MVC)

```
tcc-api/
├── main.py                   # Entrada da aplicação
├── seed.py                   # Cria tabelas e popula banco de teste
├── requirements.txt
├── .env.example              # Modelo de variáveis de ambiente
└── app/
    ├── core/
    │   ├── config.py         # Settings (DATABASE_URL, SECRET_KEY...)
    │   └── security.py       # JWT: criar, verificar, get_current_user
    ├── db/
    │   └── session.py        # Engine SQLAlchemy + get_db()
    ├── models/
    │   └── models.py         # Tabelas: Usuario, Aluno, Disciplina, Nota, Boleto
    ├── schemas/
    │   └── schemas.py        # Pydantic v2: Input/Output de cada endpoint
    ├── services/
    │   ├── auth_service.py       # Lógica: registrar, login, hash de senha
    │   ├── aluno_service.py      # Lógica: perfil, notas, disciplinas, horários
    │   └── financeiro_service.py # Lógica: boletos, resumo financeiro
    └── controllers/
        ├── auth_controller.py        # Rotas /auth/*
        ├── aluno_controller.py       # Rotas /aluno/*
        └── financeiro_controller.py  # Rotas /financeiro/*
```

---

## ⚙️ Pré-requisitos

- Python 3.10+
- MySQL 8.0 rodando no localhost:3306

---

## 🚀 Como rodar (passo a passo)

### 1. Clone o repositório e entre na pasta

```bash
cd tcc-api
```

### 2. Crie e ative o ambiente virtual

```bash
# Windows
python -m venv venv
venv\Scripts\activate

# Linux/Mac
python -m venv venv
source venv/bin/activate
```

### 3. Instale as dependências

```bash
pip install -r requirements.txt
```

### 4. Configure o banco de dados

Abra o MySQL Workbench e execute:

```sql
CREATE DATABASE tcc_universidade CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 5. Configure as variáveis de ambiente

```bash
# Copie o arquivo de exemplo
cp .env.example .env

# Edite o .env com sua senha do MySQL
# DATABASE_URL=mysql+pymysql://root:SUA_SENHA@localhost:3306/tcc_universidade
```

### 6. Crie as tabelas e popule com dados de teste

```bash
python seed.py
```

Para uma carga completa no RDS ou em um banco vazio, use:

```bash
mysql -h SEU_ENDPOINT_RDS -P 3306 -u SEU_USUARIO -p < database/init.sql
mysql -h SEU_ENDPOINT_RDS -P 3306 -u SEU_USUARIO -p tcc_universidade < insert_rds.sql
```

O arquivo `insert_rds.sql` limpa as tabelas, reseta `Aluno.id` para começar em 1 e popula 500 alunos com senha de teste `123456`.

### 7. Suba o servidor

```bash
uvicorn main:app --reload
```

Acesse: **http://localhost:8000/docs** → Swagger UI completo ✅

---

## 🔑 Endpoints (9 no total)

### Auth (sem token)
| Método | Rota | Descrição |
|--------|------|-----------|
| POST | `/auth/register` | Cadastrar novo aluno; CPF é cadastral, matrícula é gerada automaticamente |
| POST | `/auth/login` | Login com matrícula e senha → retorna JWT e dados básicos do aluno |

### Acadêmico (🔒 requer Bearer Token)
| Método | Rota | Descrição |
|--------|------|-----------|
| GET | `/aluno/perfil` | Dados do perfil |
| GET | `/aluno/notas` | Notas por disciplina |
| GET | `/aluno/disciplinas` | Disciplinas matriculadas |
| GET | `/aluno/horarios` | Grade de horários |

### Financeiro (🔒 requer Bearer Token)
| Método | Rota | Descrição |
|--------|------|-----------|
| GET | `/financeiro/boletos` | Todos os boletos |
| GET | `/financeiro/boletos/pendentes` | Só pendentes |
| GET | `/financeiro/proximo-vencimento` | Próximo boleto não pago do aluno autenticado |
| GET | `/financeiro/resumo` | Resumo com totais |

### Webhook (sem token JWT — validação via header)
| Método | Rota | Descrição |
|--------|------|-----------|
| POST | `/webhook/whatsapp` | Recebe eventos do Evolution API e publica mensagens de texto na fila SQS |

**Autenticação:** header `X-Webhook-Secret` com o valor de `WEBHOOK_SECRET` do `.env`.

Eventos processados: `messages.upsert` com `messageType=conversation` (texto puro).
Demais eventos retornam `{"status": "ignored"}` sem erro, para o Evolution API não retentar.

---

## 🧪 Testando no Swagger

1. Acesse http://localhost:8000/docs
2. Para cadastrar um novo aluno, chame `POST /auth/register` com:
   ```json
   {
     "nome": "Maria Souza",
     "cpf": "10000000003",
     "senha": "senha123",
     "curso": "Sistemas de Informacao",
     "semestre_atual": "2026.1"
   }
   ```
   A resposta retorna a `matricula` gerada automaticamente.
3. Chame `POST /auth/login` com:
   ```json
   { "matricula": 1, "senha": "123456" }
   ```
4. Copie o `access_token` retornado
5. Clique em **Authorize 🔒** (canto superior direito)
6. Cole o token e clique em **Authorize**
7. Agora todos os endpoints protegidos funcionam sem enviar matrícula em parâmetro ou body.

---

## 👥 Integração com o time

- **João Gabriel** → banco de dados: as tabelas são criadas automaticamente pelo `seed.py`, mas o schema final pode ser ajustado em `app/models/models.py`
- **Agente IA** → os endpoints retornam JSON limpo, pronto para consumo pelo Strands Agents via HTTP
