# API - Agente Universitario

Este repositorio contem apenas o backend/API FastAPI do Agente Universitario.

O frontend foi separado para outro repositorio: `FrontApiUnifor`. A aplicacao frontend publicada na Vercel deve chamar esta API usando a variavel `VITE_API_BASE_URL`.

## Stack

- FastAPI
- SQLAlchemy
- MySQL + Alembic
- JWT (emitido pela API; a credencial e validada no UnifOR Online)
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
  scraping/         cliente do UnifOR, parsers e sincronizacao
alembic/            migracoes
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

Crie o banco vazio:

```sql
CREATE DATABASE tcc_universidade CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

As tabelas sao criadas pelo Alembic, a partir dos models:

```bash
alembic upgrade head
```

Nao existe seed: o banco e populado com dados reais do UnifOR Online no primeiro
login de cada aluno (ver **Autenticacao e sincronizacao**).

### 4. Subir API

```bash
uvicorn main:app --reload --port 8000
```

Swagger:

```text
http://localhost:8000/docs
```

## Autenticacao e sincronizacao

Nao existe senha nesta API. `/auth/login` recebe `{matricula, senha}` e valida a
credencial **no UnifOR Online**; se o portal aceitar, a API cria/atualiza o aluno,
emite o proprio JWT e dispara em segundo plano a sincronizacao dos dados.

```text
POST /auth/login
  -> unifor_client.login(matricula, senha)        credencial recusada = 401
  -> get_id_pessoa()                              upsert na tabela aluno
  -> JWT da aplicacao (sub = matricula)           resposta imediata
  -> background: historico + fluxograma +         popula o cache local
                 frequencia + financeiro
```

O agente de IA e o frontend leem sempre o cache local; o UnifOR nunca e chamado ao
vivo por pergunta. Cada tentativa de sincronizacao vira uma linha em
`sincronizacao_log`, exposta em `/aluno/sincronizacoes`.

`/auth/register` foi desativado (410 `CADASTRO_DESATIVADO`): o cadastro vem do UnifOR
no primeiro login.

Ver `schema-novo-banco.md` para o desenho do banco e a origem de cada campo.

## Endpoints principais

### Auth

| Metodo | Rota | Descricao |
| --- | --- | --- |
| POST | `/auth/register` | Cadastrar aluno |
| POST | `/auth/login` | Login com matricula e senha, retornando JWT |

### Academico

Requer `Authorization: Bearer <access_token>`.

| Metodo | Rota | Descricao |
| --- | --- | --- |
| GET | `/aluno/perfil` | Cadastro + semestre corrente e ultimo periodo lancado |
| GET | `/aluno/historico` | Todas as disciplinas cursadas, agrupadas por periodo |
| GET | `/aluno/disciplinas` | Disciplinas do semestre corrente (vem da frequencia) |
| GET | `/aluno/disciplinas/{codigo}` | Desempenho do aluno numa disciplina |
| GET | `/aluno/desempenho` | Notas do ultimo periodo lancado (nao o semestre em curso) |
| GET | `/aluno/frequencia` | Faltas e presencas do semestre corrente, mes a mes |
| GET | `/aluno/horarios` | Grade semanal: dia, horario, turma e sala |
| GET | `/aluno/situacao-academica` | Progresso por disciplina obrigatoria, aprovadas e pendentes |
| GET | `/aluno/sincronizacoes` | Estado da ultima sincronizacao com o UnifOR |

A grade de horarios vem do Mapa de Disciplinas (facade
`MapaDisciplinasCursoVOFacade`), com dia, slot de horario, sala e turma reais.
Disciplina sem horario fixo (EAD, atividade complementar) aparece com
`sem_horario_fixo: true` e dia/horario nulos. `/aluno/calendario-avaliacoes`
continua fora: data de prova nao aparece em nenhuma tela raspada ate agora.

**Semestre corrente x ultimo periodo lancado:** o Historico do UnifOR so recebe a
linha de uma disciplina quando o periodo fecha. Enquanto o semestre corre, o unico
dado dele e a frequencia. Por isso `/aluno/disciplinas` (o que voce cursa agora) sai
da frequencia e `/aluno/desempenho` (as notas) devolve o ultimo periodo ja lancado --
os dois respondem sobre semestres diferentes, e cada item traz `ds_periodo`.

Na situacao academica, a carga horaria exigida vem `null`: o fluxograma so informa
carga de disciplina ja cursada, entao somar o que existe daria um total menor que o
curso inteiro (e um falso 100%). O progresso publicado e por numero de disciplinas
obrigatorias aprovadas.

A rota `/aluno/calendario-avaliacoes` foi removida: data de prova nao existe em
nenhuma das telas do UnifOR que conseguimos raspar.

### Seguranca de borda

| Protecao | Onde | Como configurar |
| --- | --- | --- |
| Origem fixa | `/webhook/whatsapp` | `WEBHOOK_IPS_PERMITIDOS` (lista por virgula). So a maquina da Evolution fala ali; vazio desliga a checagem, para desenvolvimento |
| Limite de tentativas | `/auth/login` | `LOGIN_TENTATIVAS_POR_MATRICULA` (5/min) e `LOGIN_TENTATIVAS_POR_IP` (30/min). Cada login vira um login real no portal da UNIFOR |
| Desvinculacao | `DELETE /whatsapp/session` | Remove todas as vinculacoes telefone -> matricula do aluno do token. E a revogacao que importa: com um token vazado, o unico dano possivel e vincular outro telefone a matricula |
| Limite de requisicoes | `/webhook/whatsapp` | `WEBHOOK_REQUISICOES_POR_MINUTO` (120). O pico medido em uso real foi 6/min |
| CORS | toda a API | `FRONTEND_ORIGIN` (lista por virgula). Nao ha mais localhost fixo no codigo: em desenvolvimento, ponha o localhost no `.env` |

O IP do chamador e lido da **ultima** posicao do `X-Forwarded-For` - a que o ALB
observou. As posicoes anteriores podem ser forjadas pelo cliente.

Os contadores de taxa vivem na memoria do processo. Com uma task no ECS isso e
o limite real; com N tasks, o teto efetivo e N vezes o configurado.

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

| Metodo | Rota | Descricao |
| --- | --- | --- |
| GET | `/financeiro/mensalidades` | Todos os titulos do extrato (abertos e baixados) |
| GET | `/financeiro/mensalidades/pendentes` | Apenas os titulos em aberto |
| GET | `/financeiro/proximo-vencimento` | Titulo em aberto com vencimento mais proximo |
| GET | `/financeiro/resumo` | Totais e a lista completa |

O extrato do UnifOR so tem duas situacoes: `Aberto` e `Baixado`. Titulo vencido e um
`Aberto` com `vencimento` no passado -- nao existe status `Atrasado`.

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
