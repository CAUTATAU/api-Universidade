# Guia de Testes — Thunder Client

## Pré-requisitos

1. Extensão **Thunder Client** instalada no VSCode
2. API rodando: `py -m uvicorn main:app --reload`
3. Banco populado: `py seed.py` (só na primeira vez)

**Base URL:** `http://localhost:8000`

---

## Ordem de execução

Os testes devem ser feitos nesta ordem — o token obtido no login é necessário para todos os demais.

---

## 1. Health Check

Verifica se a API está no ar.

- **Método:** `GET`
- **URL:** `http://localhost:8000/`
- **Auth:** Nenhuma
- **Body:** Nenhum

**Resposta esperada (200):**
```json
{
  "status": "ok",
  "message": "API do Assistente Virtual Universitário rodando!"
}
```

---

## 2. Registro de novo aluno

Cria um novo usuário no sistema.

- **Método:** `POST`
- **URL:** `http://localhost:8000/auth/register`
- **Auth:** Nenhuma
- **Headers:** `Content-Type: application/json`
- **Body (JSON):**
```json
{
  "nome": "Maria Souza",
  "cpf": "10000000003",
  "senha": "senha123",
  "curso": "Sistemas de Informacao",
  "semestre_atual": "2026.1"
}
```

**Resposta esperada (201):**
```json
{
  "message": "Aluno registrado com sucesso",
  "matricula": 2
}
```

---

## 3. Login (obter token JWT)

> **Este passo é obrigatório antes dos demais.**

- **Método:** `POST`
- **URL:** `http://localhost:8000/auth/login`
- **Auth:** Nenhuma
- **Headers:** `Content-Type: application/json`
- **Body (JSON):**
```json
{
  "matricula": 1,
  "senha": "123456"
}
```

**Resposta esperada (200):**
```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer",
  "aluno": {
    "matricula": 1,
    "nome": "Lucas Silva Gomes",
    "curso": "Medicina"
  }
}
```

> **Copie o valor de `access_token`** — ele será usado em todos os testes seguintes.

**Teste de erro — senha errada:**
```json
{
  "matricula": 1,
  "senha": "errada"
}
```
Resposta esperada (401):
```json
{
  "detail": "Matrícula ou senha incorretos"
}
```

---

## Como configurar o token no Thunder Client

Em cada requisição abaixo:

1. Vá na aba **Auth**
2. Selecione **Bearer Token**
3. Cole o token copiado no passo 3

---

## 4. Perfil do aluno

Retorna os dados cadastrais do aluno autenticado. A matrícula vem do token Bearer, não de parâmetro.

- **Método:** `GET`
- **URL:** `http://localhost:8000/aluno/perfil`
- **Auth:** Bearer Token (token do passo 3)

**Resposta esperada (200):**
```json
{
  "matricula": 1,
  "nome": "Lucas Silva Gomes",
  "CPF": "10000000001",
  "curso": "Medicina",
  "semestre_atual": "2026.1",
  "status_aluno": "Ativo"
}
```

---

## 5. Notas do aluno

Retorna notas, frequencia, situacao e risco de reprovacao das disciplinas do semestre atual.

- **Método:** `GET`
- **URL:** `http://localhost:8000/aluno/desempenho`
- **Auth:** Bearer Token

**Resposta esperada (200):**
```json
[
  {
    "id": 1,
    "disciplina": {
      "id": 1,
      "nome": "Inteligencia Artificial",
      "codigo": "CC801",
      "carga_horaria": 80,
      "professor": "Prof. Silva"
    },
    "nota1": 8.5,
    "nota2": 7.0,
    "nota3": 9.0,
    "media": 8.2,
    "situacao": "cursando"
  },
  {
    "id": 2,
    "disciplina": {
      "id": 2,
      "nome": "Engenharia de Software",
      "codigo": "CC802",
      "carga_horaria": 60,
      "professor": "Prof. Costa"
    },
    "nota1": 6.0,
    "nota2": 7.5,
    "nota3": null,
    "media": null,
    "situacao": "cursando"
  },
  {
    "id": 3,
    "disciplina": {
      "id": 3,
      "nome": "Banco de Dados II",
      "codigo": "CC803",
      "carga_horaria": 60,
      "professor": "Prof. Almeida"
    },
    "nota1": 9.0,
    "nota2": 8.0,
    "nota3": 8.5,
    "media": 8.5,
    "situacao": "aprovado"
  }
]
```

---

## 6. Disciplinas matriculadas

Lista as disciplinas do aluno.

- **Método:** `GET`
- **URL:** `http://localhost:8000/aluno/disciplinas`
- **Auth:** Bearer Token

**Resposta esperada (200):**
```json
[
  {
    "id": 1,
    "nome": "Inteligencia Artificial",
    "codigo": "CC801",
    "carga_horaria": 80,
    "professor": "Prof. Silva"
  },
  {
    "id": 2,
    "nome": "Engenharia de Software",
    "codigo": "CC802",
    "carga_horaria": 60,
    "professor": "Prof. Costa"
  },
  {
    "id": 3,
    "nome": "Banco de Dados II",
    "codigo": "CC803",
    "carga_horaria": 60,
    "professor": "Prof. Almeida"
  }
]
```

---

## 7. Grade de horários

Retorna as disciplinas que o aluno está cursando no momento.

- **Método:** `GET`
- **URL:** `http://localhost:8000/aluno/horarios`
- **Auth:** Bearer Token

**Resposta esperada (200):**
```json
[
  {
    "disciplina": "Inteligencia Artificial",
    "codigo": "CC801",
    "professor": "Prof. Silva",
    "carga_horaria": 80
  },
  {
    "disciplina": "Engenharia de Software",
    "codigo": "CC802",
    "professor": "Prof. Costa",
    "carga_horaria": 60
  }
]
```

> Banco de Dados II não aparece aqui pois tem situacao `"aprovado"`, não `"cursando"`.

---

## 8. Todos os boletos

Lista todos os boletos (pagos, pendentes e vencidos).

- **Método:** `GET`
- **URL:** `http://localhost:8000/financeiro/mensalidades`
- **Auth:** Bearer Token

**Resposta esperada (200):**
```json
[
  {
    "id": 1,
    "descricao": "Mensalidade Maio/2025",
    "valor": 1250.0,
    "vencimento": "2026-04-16",
    "status": "pendente"
  },
  {
    "id": 2,
    "descricao": "Mensalidade Abril/2025",
    "valor": 1250.0,
    "vencimento": "2026-04-01",
    "status": "vencido"
  },
  {
    "id": 3,
    "descricao": "Mensalidade Marco/2025",
    "valor": 1250.0,
    "vencimento": "2026-03-02",
    "status": "pago"
  }
]
```

---

## 9. Boletos pendentes

Lista apenas os boletos com status `pendente`.

- **Método:** `GET`
- **URL:** `http://localhost:8000/financeiro/mensalidades/pendentes`
- **Auth:** Bearer Token

**Resposta esperada (200):**
```json
[
  {
    "id": 1,
    "descricao": "Mensalidade Maio/2025",
    "valor": 1250.0,
    "vencimento": "2026-04-16",
    "status": "pendente"
  }
]
```

---

## 10. Resumo financeiro

Retorna os totais calculados de pendências financeiras.

- **Método:** `GET`
- **URL:** `http://localhost:8000/financeiro/resumo`
- **Auth:** Bearer Token

**Resposta esperada (200):**
```json
{
  "total_pendente": 1250.0,
  "total_vencido": 1250.0,
  "boletos_abertos": 2,
  "boletos": [
    {
      "id": 1,
      "descricao": "Mensalidade Maio/2025",
      "valor": 1250.0,
      "vencimento": "2026-04-16",
      "status": "pendente"
    },
    {
      "id": 2,
      "descricao": "Mensalidade Abril/2025",
      "valor": 1250.0,
      "vencimento": "2026-04-01",
      "status": "vencido"
    },
    {
      "id": 3,
      "descricao": "Mensalidade Marco/2025",
      "valor": 1250.0,
      "vencimento": "2026-03-02",
      "status": "pago"
    }
  ]
}
```

---

## 11. Próximo vencimento financeiro

Retorna o próximo boleto não pago do aluno autenticado.

- **Método:** `GET`
- **URL:** `http://localhost:8000/financeiro/proximo-vencimento`
- **Auth:** Bearer Token

**Resposta esperada (200):**
```json
{
  "id": 123,
  "fk_matricula_aluno": 1,
  "mes_referencia": "06/2026",
  "valor_integral": 1500.0,
  "valor_desconto": 1200.0,
  "valor_final": 300.0,
  "status_pagamento": "Em aberto",
  "data_vencimento": "2026-06-10"
}
```

**Resposta sem boleto em aberto (404):**
```json
{
  "detail": "Nenhum boleto em aberto encontrado"
}
```

---

## Teste de acesso sem token

Qualquer endpoint protegido sem token deve retornar 401.

- **Método:** `GET`
- **URL:** `http://localhost:8000/aluno/perfil`
- **Auth:** Nenhuma

**Resposta esperada (401):**
```json
{
  "detail": "Not authenticated"
}
```

---

## Resumo de todos os endpoints

| # | Método | Endpoint | Auth | Descrição |
|---|---|---|---|---|
| 1 | GET | `/` | Não | Health check |
| 2 | POST | `/auth/register` | Não | Cadastrar aluno |
| 3 | POST | `/auth/login` | Não | Login e obter token |
| 4 | GET | `/aluno/perfil` | Bearer | Perfil do aluno |
| 5 | GET | `/aluno/desempenho` | Bearer | Notas, frequencia e risco no semestre atual |
| 6 | GET | `/aluno/disciplinas` | Bearer | Disciplinas matriculadas |
| 7 | GET | `/aluno/horarios` | Bearer | Grade de horários |
| 8 | GET | `/financeiro/mensalidades` | Bearer | Todas as mensalidades |
| 9 | GET | `/financeiro/mensalidades/pendentes` | Bearer | Mensalidades em aberto |
| 10 | GET | `/financeiro/resumo` | Bearer | Resumo financeiro |
| 11 | GET | `/financeiro/proximo-vencimento` | Bearer | Próximo boleto não pago |
