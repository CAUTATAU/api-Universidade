# TCC-API — Assistente Virtual Universitário

## Visão Geral

API REST desenvolvida com **FastAPI** e **Python** como back-end de um assistente virtual universitário integrado ao WhatsApp. Permite que alunos consultem informações acadêmicas e financeiras de forma autenticada e segura.

---

## Tecnologias Utilizadas

| Tecnologia | Função |
|---|---|
| FastAPI | Framework web para construção da API REST |
| SQLAlchemy | ORM para mapeamento objeto-relacional |
| MySQL / SQLite | Banco de dados relacional |
| JWT (JSON Web Token) | Autenticação stateless |
| Pydantic | Validação de dados de entrada e saída |
| Passlib + bcrypt | Hashing seguro de senhas |
| Uvicorn | Servidor ASGI para execução da API |

---

## Arquitetura

O projeto segue o padrão em camadas:

```
main.py                  ← Ponto de entrada, registro de rotas
app/
├── controllers/         ← Camada de rotas (HTTP)
├── services/            ← Regras de negócio
├── models/              ← Modelos do banco de dados
├── schemas/             ← Contratos de entrada/saída (Pydantic)
├── db/                  ← Configuração de sessão do banco
└── core/                ← Segurança (JWT) e configurações
```

---

## Modelo de Dados

```
Usuario (1) ──── (1) Aluno (1) ──┬── (N) Nota ──── (1) Disciplina
                                  └── (N) Boleto
```

- **Usuario** — credenciais de acesso (email, senha hash, tipo)
- **Aluno** — dados acadêmicos (matrícula, curso, período)
- **Disciplina** — nome, código, carga horária, professor
- **Nota** — nota1, nota2, nota3, média, situação (cursando/aprovado/reprovado)
- **Boleto** — descrição, valor, vencimento, status (pendente/pago/vencido)

---

## Endpoints da API

### Autenticação — `/auth`

| Método | Rota | Descrição |
|---|---|---|
| POST | `/auth/register` | Cadastra novo aluno no sistema |
| POST | `/auth/login` | Autentica o usuário e retorna um **JWT Bearer Token** |

> Todos os endpoints abaixo exigem o token JWT no header: `Authorization: Bearer <token>`

---

### Acadêmico — `/aluno`

| Método | Rota | Descrição |
|---|---|---|
| GET | `/aluno/perfil` | Retorna dados do perfil do aluno autenticado |
| GET | `/aluno/notas` | Lista todas as notas por disciplina (nota1, nota2, nota3, média, situação) |
| GET | `/aluno/disciplinas` | Lista as disciplinas em que o aluno está matriculado |
| GET | `/aluno/horarios` | Retorna a grade de horários das disciplinas em curso |

---

### Financeiro — `/financeiro`

| Método | Rota | Descrição |
|---|---|---|
| GET | `/financeiro/boletos` | Lista todos os boletos (pagos, pendentes e vencidos) |
| GET | `/financeiro/boletos/pendentes` | Lista apenas os boletos com status **pendente** |
| GET | `/financeiro/resumo` | Retorna resumo financeiro: total pendente, total vencido e qtd. de boletos em aberto |

---

## Fluxo de Autenticação

```
Cliente (WhatsApp Bot)
        │
        ▼
POST /auth/login  ──►  Valida email/senha no banco
                             │
                             ▼
                    Gera JWT Token (expira em 60 min)
                             │
                             ▼
        ◄── Retorna { access_token, token_type: "bearer" }

Próximas requisições:
Header: Authorization: Bearer <token>
        │
        ▼
API valida o token e identifica o aluno automaticamente
```

---

## Dados de Teste (Seed)

O script `seed.py` popula o banco com dados mockados:

- **Aluno:** Pedro Teste — Ciência da Computação, 8º período
- **Credenciais:** `pedro@unifor.br` / `123456`
- **3 disciplinas:** Inteligência Artificial, Engenharia de Software, Banco de Dados II
- **3 notas** com situações distintas (cursando, aprovado)
- **3 boletos** com status distintos (pendente, vencido, pago)

---

## Como Executar

```bash
# 1. Instalar dependências
py -m pip install -r requirements.txt

# 2. Criar banco e popular com dados de teste
py seed.py

# 3. Subir a API
py -m uvicorn main:app --reload
```

Acesse:
- **API:** http://localhost:8000
- **Documentação interativa (Swagger):** http://localhost:8000/docs

---

## Segurança

- Senhas armazenadas com **bcrypt** (hash one-way, sem reversão)
- Autenticação via **JWT HS256** com expiração configurável
- Endpoints protegidos por **Bearer Token** — cada aluno acessa apenas seus próprios dados
- CORS configurado para aceitar requisições do front-end/bot
