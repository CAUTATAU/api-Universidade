# Testes manuais (Thunder Client / Insomnia / curl)

Fonte de verdade do contrato é o Swagger em `http://localhost:8000/docs` — este
arquivo é só o roteiro rápido, na ordem em que faz sentido testar.

Base local: `http://localhost:8000`
Base AWS: `http://agente-academico-alb-1773861184.us-east-1.elb.amazonaws.com`

## 1. Login (credencial do UnifOR Online)

Não existe senha nesta API: a matrícula e a senha são validadas no portal da UNIFOR.

```http
POST {{base}}/auth/login
Content-Type: application/json

{ "matricula": 2013702, "senha": "SUA-SENHA-DO-UNIFOR" }
```

Resposta 200:

```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIs...",
  "token_type": "bearer",
  "aluno": { "matricula": 2013702, "nome": "PEDRO PEREIRA DA SILVA", "curso": "Ciência Da Computação" }
}
```

Guarde `access_token` — todas as rotas abaixo pedem `Authorization: Bearer <token>`.

O login responde na hora e dispara a sincronização em segundo plano; os dados
levam alguns segundos para aparecer. Acompanhe em `/aluno/sincronizacoes`.

**Erros esperados:**

| Situação | Status | `erro.codigo` |
| --- | --- | --- |
| Senha errada | 401 | `CREDENCIAIS_INVALIDAS` |
| Portal da UNIFOR fora do ar | 502 | `UNIFOR_INDISPONIVEL` |
| Corpo inválido (ex: matrícula texto) | 422 | `DADOS_INVALIDOS` |

## 2. Estado da sincronização

```http
GET {{base}}/aluno/sincronizacoes
```

Uma linha por tipo (`financeiro`, `historico`, `fluxograma`, `frequencia`) com
`sucesso`, `erro` e `executado_em`. Espere os quatro aparecerem antes de cobrar
dado das rotas seguintes.

## 3. Acadêmico

| # | Método | Rota | O que devolve |
| --- | --- | --- | --- |
| 3.1 | GET | `/aluno/perfil` | matrícula, nome, cpf, curso, período atual |
| 3.2 | GET | `/aluno/historico` | lista de períodos, cada um com suas disciplinas |
| 3.3 | GET | `/aluno/disciplinas` | disciplinas do período atual (sem notas) |
| 3.4 | GET | `/aluno/disciplinas/T335` | desempenho numa disciplina específica |
| 3.5 | GET | `/aluno/desempenho` | notas + frequência + risco no período atual |
| 3.6 | GET | `/aluno/frequencia` | faltas e presenças do semestre, mês a mês |
| 3.7 | GET | `/aluno/situacao-academica` | carga obrigatória obtida vs exigida |

Exemplo de item de `/aluno/desempenho`:

```json
{
  "disciplina": { "cd_disciplina": "T335", "nm_disciplina": "COMPUTACAO DISTRIBUIDA", "carga_horaria": 72 },
  "cd_periodo": 261, "ds_periodo": "2026.1",
  "nota_parcial1": "9.50", "nota_parcial2": "9.50", "nota_final": "10.00", "media": null,
  "pc_frequencia": 84, "st_historico": "APR", "situacao": "Aprovado", "risco_reprovacao": null
}
```

Teste de erro — código que o aluno não cursou:

```http
GET {{base}}/aluno/disciplinas/NAOEXISTE
```

```json
{ "erro": { "codigo": "DISCIPLINA_NAO_ENCONTRADA",
            "mensagem": "Disciplina NAOEXISTE não encontrada para este aluno" },
  "detail": "Disciplina NAOEXISTE não encontrada para este aluno" }
```

## 4. Financeiro

| # | Método | Rota | O que devolve |
| --- | --- | --- | --- |
| 4.1 | GET | `/financeiro/mensalidades` | todos os títulos do extrato |
| 4.2 | GET | `/financeiro/mensalidades/pendentes` | só os títulos `Aberto` |
| 4.3 | GET | `/financeiro/proximo-vencimento` | título aberto com vencimento mais próximo |
| 4.4 | GET | `/financeiro/resumo` | totais + lista completa |

```json
{ "id": 3433033, "nr_matricula": 2013702, "competencia": "2026-08-01",
  "vencimento": "2026-08-25", "especie": "Mensalidade Acadêmica", "situacao": "Aberto",
  "vl_titulo": "2097.00", "vl_a_pagar": "2147.94", "has_checkout": true, "bordero": null }
```

Sem título em aberto, 4.3 responde 404 `SEM_MENSALIDADE_EM_ABERTO`.

## 5. WhatsApp

```http
POST {{base}}/whatsapp/session
Authorization: Bearer <token>

{ "phone": "558582136179" }
```

Grava telefone + matrícula + token no DynamoDB. Use o número **só com dígitos**,
igual ao que o webhook grava.

```http
POST {{base}}/webhook/whatsapp
X-Webhook-Secret: <WEBHOOK_SECRET>
```

Payload do Evolution API; sem o header correto responde 401
`WEBHOOK_SECRET_INVALIDO`.

## 6. Rota desativada

`POST /auth/register` responde 410 `CADASTRO_DESATIVADO` — o cadastro passou a vir
do UnifOR no primeiro login.
