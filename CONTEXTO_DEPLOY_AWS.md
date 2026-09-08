# Contexto para deploy na AWS — Agente Universitário API

> Documento de handoff. Cole isto em um chat novo para que ele tenha todo o contexto
> do projeto e possa guiar o deploy numa **conta AWS nova**.

---

## 1. O que eu preciso

Subir esta API numa **conta AWS nova e vazia**. Já existiu um ambiente completo
funcionando em outra conta AWS (ID `699475929122`), mas perdi o acesso a ela.
Preciso recriar a infraestrutura do zero e ajustar o que for necessário no código.

**Me guie passo a passo**, do zero até a API respondendo numa URL pública.

---

## 2. O projeto

API REST em **FastAPI** que serve como backend de um assistente virtual
universitário integrado ao **WhatsApp**. Alunos consultam dados acadêmicos e
financeiros de forma autenticada.

- **Repositório:** `github.com/CAUTATAU/api-Universidade` (branch `main`)
- **Último commit:** `9bb1ac2` — *feat: sessao whatsapp no dynamodb + CORS configuravel*
- **Frontend:** repositório separado `FrontApiUnifor`, publicado na **Vercel**,
  consome esta API via `VITE_API_BASE_URL`
- **Agente WhatsApp:** peça separada (Strands Agents), consome as mensagens da fila SQS

### Stack

Python 3.11 · FastAPI · SQLAlchemy 2 · Pydantic v2 · MySQL · JWT (python-jose) ·
passlib/bcrypt · boto3 · uvicorn

### Arquitetura em camadas

```
main.py                  ← entrada, registro de routers, CORS
app/
├── controllers/         ← rotas HTTP
├── services/            ← regras de negócio
├── models/models.py     ← tabelas SQLAlchemy
├── schemas/             ← contratos Pydantic
├── db/session.py        ← engine + get_db()
└── core/                ← config.py (settings) e security.py (JWT)
```

---

## 3. Fluxo completo do sistema

```
Aluno no WhatsApp
      │
      ▼
Evolution API  ──POST /webhook/whatsapp──►  esta API  ──►  SQS (fila whatsapp-messages)
                  (header X-Webhook-Secret)                        │
                                                                   ▼
                                                          Agente (Strands) consome,
                                                          identifica o aluno pelo telefone
                                                                   │
                                                                   ▼
                                                    DynamoDB (telefone → matrícula → token)
                                                                   │
                                                                   ▼
                                                    chama /aluno/* e /financeiro/* com o token

Aluno no navegador (frontend Vercel)
      │
      ├─ POST /auth/login  → recebe JWT
      └─ POST /whatsapp/session (Bearer) → grava telefone+token no DynamoDB
```

O DynamoDB é o elo que liga o telefone do WhatsApp ao aluno autenticado — sem ele
o agente recebe a mensagem mas não sabe de quem é.

---

## 4. Endpoints

| Método | Rota | Auth |
|---|---|---|
| GET | `/` | pública (healthcheck) |
| POST | `/auth/register` | desativada (410) |
| POST | `/auth/login` | pública — valida no UnifOR e retorna JWT |
| GET | `/aluno/perfil` | Bearer |
| GET | `/aluno/historico` | Bearer |
| GET | `/aluno/disciplinas` | Bearer |
| GET | `/aluno/disciplinas/{codigo}` | Bearer |
| GET | `/aluno/desempenho` | Bearer |
| GET | `/aluno/frequencia` | Bearer |
| GET | `/aluno/horarios` | Bearer |
| GET | `/aluno/situacao-academica` | Bearer |
| GET | `/aluno/sincronizacoes` | Bearer |
| GET | `/financeiro/mensalidades` | Bearer |
| GET | `/financeiro/mensalidades/pendentes` | Bearer |
| GET | `/financeiro/proximo-vencimento` | Bearer |
| GET | `/financeiro/resumo` | Bearer |
| POST | `/webhook/whatsapp` | header `X-Webhook-Secret` |
| POST | `/whatsapp/session` | Bearer |

Login é por **matrícula + senha do UnifOR Online**: a API não guarda senha, ela
chama `unifor_client.login()` e, se o portal aceitar, emite o próprio JWT (matrícula
no claim `sub`) e dispara a sincronização dos dados em segundo plano.

A rota `/aluno/calendario-avaliacoes` foi removida: data de prova não existe nas
telas do UnifOR raspadas. O horário de aula voltou (`/aluno/horarios`), agora
vindo do Mapa de Disciplinas.

---

## 5. Variáveis de ambiente

Do `.env.example` (arquivo real `.env` nunca vai pro git):

```env
DATABASE_URL=mysql+pymysql://USUARIO:SENHA@ENDPOINT_RDS:3306/tcc_universidade
SECRET_KEY=<chave-forte-aleatoria>
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=4320        # 3 dias

SQS_QUEUE_URL=https://sqs.us-east-1.amazonaws.com/<NOVA_CONTA>/whatsapp-messages
WEBHOOK_SECRET=<segredo-compartilhado-com-Evolution-API>
AWS_REGION=us-east-1
DYNAMODB_TABLE_NAME=Unifor-users

FRONTEND_ORIGIN=https://<dominio-do-frontend-na-vercel>
```

⚠️ **`SQS_QUEUE_URL` no `.env.example` ainda aponta pra conta antiga
`699475929122`** — precisa ser atualizado para a conta nova.

⚠️ **Não usar `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY`** em produção.
O boto3 deve pegar credenciais da **IAM Role** anexada ao serviço.

### Como o código usa cada uma

- `app/core/config.py` — classe `Settings` (pydantic-settings), lê do `.env` ou do ambiente
- `app/services/sqs_service.py` — `boto3.client("sqs")`, cliente em cache de módulo
- `app/services/whatsapp_session_service.py` — `boto3.resource("dynamodb")`, idem
- `main.py` — monta `allow_origins` a partir de `FRONTEND_ORIGIN` (aceita lista separada por vírgula)

---

## 6. Banco de dados (MySQL / RDS)

Schema `tcc_universidade`, 5 tabelas:

| Tabela | Chave | Observação |
|---|---|---|
| `Aluno` | `id` (auto-increment) | o `id` **é** a matrícula; tem `nome, CPF, senha, curso, semestre_atual, status_aluno` |
| `Disciplina` | `codDisciplina` (string) | professor, horário, 3 datas de prova, carga horária |
| `Desempenho` | `id` | FK para Disciplina e Aluno; notas av1/av2/av3, frequência, faltas |
| `Situacao_Academica` | `id` | FK Aluno; carga horária obtida/exigida |
| `Financeiro` | `id` | FK Aluno; mês de referência, valores, status, data de vencimento |

### Carga inicial

```bash
mysql -h <ENDPOINT_RDS> -P 3306 -u <USER> -p < database/init.sql
mysql -h <ENDPOINT_RDS> -P 3306 -u <USER> -p tcc_universidade < insert_rds.sql
```

- `database/init.sql` (84 linhas) — cria o schema
- `insert_rds.sql` (6.758 linhas) — dados de teste, 500 alunos com IDs 1..500.
  **Atenção: começa com `TRUNCATE` em todas as tabelas.**

---

## 7. Container

O `Dockerfile` na raiz já está pronto:

- Base `python:3.11-slim`
- Instala `build-essential`, `libffi-dev`, `default-libmysqlclient-dev`, `pkg-config`
  (necessários pra bcrypt/cryptography/pymysql)
- `EXPOSE 8000`
- `HEALTHCHECK` batendo em `GET http://localhost:8000/` a cada 30s
- `CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]`

Os comentários do Dockerfile mencionam **ECS / ALB**, então o ambiente antigo
provavelmente era ECS Fargate atrás de um Application Load Balancer — mas isso é
**inferência a partir dos comentários, não confirmado**.

---

## 8. Recursos AWS que precisam existir na conta nova

Confirmados pelo código:

1. **RDS MySQL** — schema `tcc_universidade`
2. **SQS** — fila `whatsapp-messages` (a API só **publica**; quem consome é o agente)
3. **DynamoDB** — tabela `Unifor-users`, partition key `phone` (string).
   Atributos gravados: `phone, matricula, access_token, login_state, created_at, updated_at, expires_at`.
   **O TTL precisa ser habilitado manualmente no atributo `expires_at`**, senão os itens nunca expiram.
4. **ECR** — repositório pra imagem Docker
5. **Compute** — ECS Fargate + ALB (provável), ou App Runner como alternativa mais simples
6. **IAM Role** para a task, com permissão de:
   - `sqs:SendMessage` na fila
   - `dynamodb:PutItem` na tabela
   - `secretsmanager:GetSecretValue` (se as credenciais forem por Secrets Manager)
7. **Secrets Manager / SSM Parameter Store** — pra `DATABASE_URL`, `SECRET_KEY`, `WEBHOOK_SECRET`

Fora da AWS: **Evolution API** apontando o webhook para `https://<api>/webhook/whatsapp`
com o header `X-Webhook-Secret`. (Não sei se antes ela rodava numa EC2 ou em serviço externo.)

---

## 9. Pontos em aberto / pendências conhecidas

Coisas já identificadas que podem quebrar o deploy — vale resolver junto:

1. **CORS vai bloquear o frontend se `FRONTEND_ORIGIN` não for setada.**
   O default é `""`, e aí só `http://localhost:5173` fica liberado. Antes o código
   usava `allow_origins=["*"]`, que "funcionava" pra todo mundo (e na verdade era
   inválido junto com `allow_credentials=True`). Setar a variável no ambiente é obrigatório.

2. **Formato do telefone pode não casar.** O webhook grava o telefone como
   `558582136179` (tira o sufixo `@s.whatsapp.net`), mas `POST /whatsapp/session`
   aceita o que o frontend mandar — o schema só valida `min_length=8`. Se o
   frontend enviar `+55 85 8213-6179`, a chave no DynamoDB não bate com a do
   webhook e a integração falha em silêncio. Falta normalizar.

3. **TTL de 2 dias vs token de 3 dias.** A sessão no DynamoDB expira antes do JWT
   (`ACCESS_TOKEN_EXPIRE_MINUTES=4320`). O aluno fica com token válido e sessão morta.

4. **`SQS_QUEUE_URL` no `.env.example` aponta pra conta antiga** (699475929122).

5. **`WEBHOOK_SECRET` está vazio no exemplo** — precisa ser gerado e configurado
   nos dois lados (API e Evolution API).

---

## 10. O que eu não sei / preciso decidir

Se essas informações forem necessárias, me pergunte:

- Qual serviço de compute usar: **ECS Fargate + ALB** (como parece ter sido antes)
  ou **App Runner** (bem mais simples, menos peças pra configurar)?
- O RDS deve ser público ou ficar em VPC privada com a API?
- Preciso de domínio próprio + HTTPS (ACM + Route 53), ou a URL padrão do
  ALB/App Runner serve por enquanto?
- Onde a **Evolution API** vai rodar nesta conta nova?
- Qual o orçamento/prioridade: menor custo possível ou mais próximo de produção?

---

## 11. Como quero ser guiado

Passo a passo, na ordem, com os comandos exatos (AWS CLI ou console) e me dizendo
o que colar em cada campo. Quando algo depender de uma decisão minha, me pergunte
antes em vez de assumir. No fim, quero validar com um `curl` no `/` e um login real.
