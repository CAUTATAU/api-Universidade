# API - Agente Universitario

Este repositorio contem apenas o backend/API FastAPI do Agente Universitario.

O frontend foi separado para outro repositorio: `FrontApiUnifor`. A aplicacao frontend publicada na Vercel deve chamar esta API usando a variavel `VITE_API_BASE_URL`.

## Stack

- FastAPI
- SQLAlchemy
- MySQL
- JWT
- Pydantic v2
- boto3
- DynamoDB
- SQS

## Estrutura

```text
main.py
requirements.txt
Dockerfile
.env.example
app/
  controllers/
  core/
  db/
  models/
  schemas/
  services/
database/
```

Este projeto nao possui tela, build Vite, React, `index.html`, `package.json` de frontend ou componentes de UI internos.

## Frontend

O frontend fica no repositorio `FrontApiUnifor`.

No frontend, configure:

```env
VITE_API_BASE_URL=https://sua-api.com
```

Para desenvolvimento local do frontend:

```env
VITE_API_BASE_URL=http://localhost:8000
```

## Variaveis de ambiente

Copie `.env.example` para `.env` e ajuste os valores:

```env
DATABASE_URL=mysql+pymysql://root:SUA_SENHA@localhost:3306/tcc_universidade
SECRET_KEY=sua-chave-secreta-super-segura-aqui-troque-em-producao
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=4320

SQS_QUEUE_URL=
WEBHOOK_SECRET=

AWS_REGION=us-east-1
DYNAMODB_TABLE_NAME=Unifor-users

FRONTEND_ORIGIN=http://localhost:5173
```

Em producao, defina `FRONTEND_ORIGIN` com a origem da Vercel, por exemplo:

```env
FRONTEND_ORIGIN=https://front-api-unifor.vercel.app
```

Tambem e possivel informar mais de uma origem separando por virgula:

```env
FRONTEND_ORIGIN=https://front-api-unifor.vercel.app,https://outro-dominio.com
```

Nao coloque `AWS_ACCESS_KEY_ID` nem `AWS_SECRET_ACCESS_KEY` no codigo. Em producao, prefira IAM Role no ECS/Lambda. Se usar access key localmente, configure apenas via variaveis de ambiente ou perfil AWS.

## Como rodar localmente

### 1. Criar ambiente virtual

```bash
python -m venv .venv
```

Windows:

```powershell
.\.venv\Scripts\activate
```

Linux/macOS:

```bash
source .venv/bin/activate
```

### 2. Instalar dependencias

```bash
pip install -r requirements.txt
```

### 3. Configurar banco

Crie o banco MySQL:

```sql
CREATE DATABASE tcc_universidade CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Popule dados de teste:

```bash
python seed.py
```

Para carga completa em RDS ou banco vazio:

```bash
mysql -h SEU_ENDPOINT_RDS -P 3306 -u SEU_USUARIO -p < database/init.sql
mysql -h SEU_ENDPOINT_RDS -P 3306 -u SEU_USUARIO -p tcc_universidade < insert_rds.sql
```

### 4. Subir API

```bash
uvicorn main:app --reload --port 8000
```

Swagger:

```text
http://localhost:8000/docs
```

## Endpoints principais

### Auth

| Metodo | Rota | Descricao |
| --- | --- | --- |
| POST | `/auth/register` | Cadastrar aluno |
| POST | `/auth/login` | Login com matricula e senha, retornando JWT |

### Academico

Requer `Authorization: Bearer <access_token>`.

| Metodo | Rota |
| --- | --- |
| GET | `/aluno/perfil` |
| GET | `/aluno/historico` |
| GET | `/aluno/disciplinas` |
| GET | `/aluno/disciplinas/{codigo}` |
| GET | `/aluno/desempenho` |
| GET | `/aluno/horarios` |
| GET | `/aluno/calendario-avaliacoes` |
| GET | `/aluno/situacao-academica` |

### Respostas de erro

Todo erro sai no mesmo envelope, em qualquer rota:

```json
{
  "erro": {
    "codigo": "DISCIPLINA_NAO_ENCONTRADA",
    "mensagem": "Disciplina T999 nao encontrada para este aluno"
  },
  "detail": "Disciplina T999 nao encontrada para este aluno"
}
```

Use `erro.codigo` nas integracoes -- ele e estavel. O texto de `erro.mensagem` pode
mudar, e `detail` existe apenas por compatibilidade com os clientes antigos.

Em erro de validacao (422) o envelope traz tambem `erro.campos`, com `campo` e `erro`
por item invalido.

| Codigo | Status | Quando acontece |
| --- | --- | --- |
| `CREDENCIAIS_INVALIDAS` | 401 | Matricula ou senha incorretos no login |
| `TOKEN_INVALIDO` | 401 | Bearer ausente do payload, expirado ou adulterado |
| `NAO_AUTENTICADO` | 403 | Requisicao sem o header `Authorization` |
| `ALUNO_NAO_ENCONTRADO` | 404 | Matricula do token nao existe mais no banco |
| `DISCIPLINA_NAO_ENCONTRADA` | 404 | O aluno nao cursou a disciplina informada |
| `SITUACAO_ACADEMICA_NAO_ENCONTRADA` | 404 | Aluno sem registro em `Situacao_Academica` |
| `SEM_MENSALIDADE_EM_ABERTO` | 404 | Nenhuma mensalidade em aberto para o proximo vencimento |
| `DADOS_INVALIDOS` | 422 | Corpo ou parametro fora do schema |
| `ERRO_INTERNO` | 500 | Excecao nao tratada (detalhe fica so no log) |

### Financeiro

Requer `Authorization: Bearer <access_token>`.

| Metodo | Rota |
| --- | --- |
| GET | `/financeiro/mensalidades` |
| GET | `/financeiro/mensalidades/pendentes` |
| GET | `/financeiro/proximo-vencimento` |
| GET | `/financeiro/resumo` |

### Webhook WhatsApp

| Metodo | Rota | Descricao |
| --- | --- | --- |
| POST | `/webhook/whatsapp` | Recebe eventos do Evolution API e publica mensagens no SQS |

Autenticacao via header:

```text
X-Webhook-Secret: <WEBHOOK_SECRET>
```

### Sessao WhatsApp

| Metodo | Rota | Descricao |
| --- | --- | --- |
| POST | `/whatsapp/session` | Vincula `phone` do WhatsApp ao usuario autenticado |

Requer `Authorization: Bearer <access_token>`.

Body:

```json
{
  "phone": "558582136179"
}
```

O endpoint salva/atualiza no DynamoDB (`DYNAMODB_TABLE_NAME`, fallback `Unifor-users`) o item:

```json
{
  "phone": "...",
  "matricula": "...",
  "access_token": "...",
  "login_state": "authenticated",
  "created_at": "...",
  "updated_at": "...",
  "expires_at": 0
}
```

`expires_at` e calculado como epoch atual + 2 dias e deve ser o atributo TTL da tabela.

## Teste rapido

```bash
curl -X POST http://localhost:8000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"matricula":1,"senha":"123456"}'
```

Depois use o `access_token`:

```bash
curl -X POST http://localhost:8000/whatsapp/session \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer SEU_TOKEN" \
  -d '{"phone":"558582136179"}'
```
