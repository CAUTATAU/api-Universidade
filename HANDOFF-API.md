# Handoff — API do Agente Universitário

Documento para outra sessão de IA continuar o trabalho. Descreve o que existe, como
funciona, o estado da infraestrutura e o que está pendente. **Não contém segredos** —
onde eles são necessários, digo onde vivem.

- **Pasta deste projeto (API):** `c:\Users\pedro\Downloads\api-Universidade-main\api-Universidade-main`
- **Repositório da API (GitHub):** `CAUTATAU/api-Universidade` (branch de trabalho: `main`)
- **Repositório do agente (GitHub):** `CAUTATAU/Agente-Universitario` (branch `main`)
- **Conta AWS:** perfil `pedroaws`, região `us-east-1`

Leia também, nesta pasta: `README.md`, `CONTEXTO_DEPLOY_AWS.md`, `schema-novo-banco.md`,
`UPDATES_PARA_O_AGENTE.md` e a pasta `agente_adapters_v2/`.

---

## 1. O que é o sistema

Um assistente para alunos da UNIFOR que responde no WhatsApp sobre notas, faltas,
horário, disciplinas, situação acadêmica e financeiro. Três repositórios/peças:

1. **Esta API** (FastAPI/Python) — autentica o aluno, raspa os dados do portal da
   UNIFOR, guarda em MySQL e serve endpoints REST.
2. **O agente** (`agente-strands`, repo separado) — recebe a mensagem do aluno, decide
   qual "tool" chamar, consome esta API e responde em linguagem natural (Bedrock).
3. **O front** (Vercel, repo separado, não mexemos) — tela de login que chama esta API.

Fluxo de uma mensagem no WhatsApp:

```
aluno -> WhatsApp -> Evolution API (EC2) -> POST /webhook/whatsapp (esta API)
      -> SQS whatsapp-messages -> Lambda agente-whatsapp-router
      -> busca sessao no DynamoDB (telefone -> matricula + token)
         - sem sessao: manda link de login, fim
         - com sessao: POST /chat no agente -> agente chama /aluno/* desta API
      -> resposta volta pela Evolution -> WhatsApp do aluno
```

---

## 2. A virada central: modelo fictício → dados reais do UnifOR

O projeto começou com um banco **fictício** (500 alunos falsos, senha bcrypt local,
horários e datas de prova sintéticos). Tudo isso foi **removido**. Hoje os dados são
**raspados do UnifOR Online** (`uol.unifor.br` e `apis.unifor.br`) usando a credencial
do próprio aluno, no momento do login. Consequências que orientam tudo:

- **Não guardamos senha.** `/auth/login` valida no portal da UNIFOR; se aceitar, a API
  emite o próprio JWT. Não existe mais bcrypt/passlib no projeto.
- **A atualização é amarrada ao login.** Cada login dispara a sincronização completa em
  background. Não há cron (ver seção 9, decisão consciente).
- **O portal manda no formato.** Vários "gaps" existem porque o UnifOR simplesmente não
  expõe certos dados (data de prova, carga optativa exigida) — não é limitação nossa.

---

## 3. Como funciona a raspagem (`app/scraping/`)

Três arquivos, com responsabilidades separadas:

- **`unifor_client.py`** — só I/O HTTP. Login no SSO (Keycloak), as chamadas DWR e as
  telas HTML, e a API REST do financeiro. Nada de parsing aqui.
- **`parsers.py`** — só transformação (sem rede). Interpreta o grafo DWR, o HTML das
  telas, e converte o payload cru (camelCase, números como string, `"----"` para nota
  não lançada) nas linhas das tabelas. Dá para testar tudo com os JSON/HTML capturados.
- **`sync_service.py`** — orquestra login + as 7 etapas + `upsert` + grava o resultado
  em `sincronizacao_log`. Cada etapa é isolada (falha numa não derruba as outras).

As **9 fontes** de dados (cada uma é uma etapa do sync):

| Etapa | De onde | Observação |
|---|---|---|
| `financeiro` | API REST `apis.unifor.br/core/extrato` | roda 1ª: o accessToken do portal dura só ~7 min |
| `historico` | DWR `HistoricoAlunoVOFacade.trazerHistoricoAluno` | notas por período já fechado |
| `fluxograma` | DWR `HistoricoAlunoVOFacade.trazerFluxogramaAluno` | grade do curso; carga só vem de disciplina já cursada |
| `frequencia` | DWR `PaginaDisciplinaFacade.buscarFrequenciaAlunoGR` | faltas/presenças mês a mês, por turma |
| `horario` | DWR `MapaDisciplinasCursoVOFacade.trazerMapaDisciplinas` | **formato inferido, NÃO validado contra dump real** |
| `disciplinas_em_curso` | HTML `Acesso.do?objetoCodigo=23308` | **validado** contra a tela real; fonte confiável de carga/sala/horário/status |
| `situacao_academica` | HTML `Acesso.do?objetoCodigo=23305` | **validado**; números oficiais (carga, PMG, semestre) |
| `notas` | HTML `Acesso.do?objetoCodigo=23302` | **validado**; notas AV1/AV2/AV3 do semestre EM ANDAMENTO (o histórico só tem período fechado) |
| `avaliacoes` | HTML `Acesso.do?objetoCodigo=23304` | tela "Data das avaliações"; datas de prova AV1/AV2/AV3. HTML **reconstruído do texto** (não do dump cru); parser acha por cabeçalho |

**ATUALIZAÇÃO 16/09 (posterior à redação original deste handoff):** as duas últimas
etapas (`notas` e `avaliacoes`) foram adicionadas depois. **Data de prova AGORA EXISTE**
— vem da tela "Data das avaliações" (`objetoCodigo=23304`), que não tinha sido raspada
quando este documento foi escrito. Ver seção 11, card #47.

**Ponto importante sobre horário:** a etapa `horario` (Mapa de Disciplinas) usa um
formato que eu **inferi** do código que o Pedro forneceu, sem dump real — o fixture de
teste dela é sintético. A etapa `disciplinas_em_curso` roda **depois** e **substitui**
a grade com dado confirmado contra o portal (a tela HTML real, que temos capturada).
Na prática, a grade que vale é a de `disciplinas_em_curso`.

**Encoding:** as telas HTML são `windows-1252`; o parser DWR usa `json.loads` no literal
(havia um bug antigo com `unicode_escape` que corrompia acento — não reintroduzir).

**Fixtures** (dados reais capturados, para testar sem rede) estão **gitignored** por
conterem dado pessoal: `historico_completo.json`, `fluxograma.json`, `frequencia.json`,
`financeiro.json`, `disciplinas_em_curso.html`, `situacao_academica.html`.

**Como capturar uma tela nova** (se precisar de dado que ainda não temos): pegar o cURL
da requisição no DevTools do navegador (aba Doc para telas HTML, Fetch/XHR para DWR),
salvar a resposta como fixture, escrever a função de I/O no client, a `linhas_*` no
parsers, a etapa no sync, e migração Alembic se precisar de tabela nova.

---

## 4. Banco de dados (`app/models/models.py`, migrações em `alembic/`)

MySQL no RDS. Tabelas:

- `aluno` — sem senha. `nr_matricula` (PK), id_pessoa, nome, cpf, curso, `cd_curso`/`cd_habilitacao`.
- `disciplina` — catálogo (código, nome, carga, créditos).
- `grade_curricular` — currículo do curso (obrigatória/optativa por semestre).
- `desempenho` — nota por disciplina/período. Guarda parciais cruas E parseadas.
- `frequencia_mensal` — faltas/presenças por disciplina/turma/mês.
- `financeiro` — títulos do extrato (id do UnifOR como PK).
- `aula_horario` — grade semanal (dia, hora, sala, turma).
- `disciplina_em_curso` — matrícula no semestre corrente (sala, status NOR/RET/TRC).
- `situacao_academica` — números oficiais (carga obtida/exigida, PMG, semestre).
- `sincronizacao_log` — 1 linha por etapa por login (é a única tabela que cresce; o sync
  apaga o que tem mais de `SINCRONIZACAO_LOG_DIAS`=90 do próprio aluno).

**Todo o resto é upsert ou substituição total**, então relogar não empilha dados.

Para subir um banco do zero: `alembic upgrade head`. A URL vem de
`settings.DATABASE_URL` (Secrets Manager em produção, `.env` local).

---

## 5. Endpoints (todos sob prefixos em `main.py`)

**Acadêmico** (`/aluno/*`, exigem `Authorization: Bearer <jwt>`): `perfil`, `historico`,
`disciplinas` (semestre corrente), `disciplinas/{codigo}` (devolve **desempenho**, com o
cadastro em `disciplina.*`), `desempenho` (último período lançado), `frequencia`,
`horarios`, `situacao-academica`, `sincronizacoes`, `calendario-avaliacoes` (**sempre
vazio** — não há data de prova no portal).

**Financeiro** (`/financeiro/*`): `mensalidades`, `mensalidades/pendentes`,
`proximo-vencimento`, `resumo`.

**Auth** (`/auth/*`): `login` (valida no UnifOR), `register` (410, desativado).

**WhatsApp** (`/whatsapp/session`): `POST` (vincula telefone→matrícula), `DELETE`
(desvincula todas as sessões da matrícula do token — revogação).

**Webhook** (`/webhook/whatsapp`): recebe o evento da Evolution, publica no SQS.

**Camada de compatibilidade — LEIA ISTO ANTES DE "LIMPAR" QUALQUER SCHEMA:** os schemas
de saída trazem **os nomes novos e os antigos ao mesmo tempo** (ex.: `nota_final` e
`nota_av3`, `vl_a_pagar` e `valor_final`, `cd_disciplina` e `codDisciplina`). Isso
existe porque os adapters do agente esperam os nomes antigos. Notas e valores são
`float`, **não `Decimal`** — o agente faz aritmética com eles, e `Decimal` vira string
no JSON e quebra a tool. Não remover os campos duplicados sem ajustar o agente junto.

---

## 6. Autenticação (`app/services/auth_service.py`, `app/core/security.py`)

```
POST /auth/login {matricula, senha}
  -> unifor_client.login()  (SSO da UNIFOR)   credencial recusada = 401 CREDENCIAIS_INVALIDAS
                                              portal fora = 502 UNIFOR_INDISPONIVEL
  -> upsert do aluno (get_id_pessoa)
  -> JWT proprio da API (sub = matricula), validade 24h (ACCESS_TOKEN_EXPIRE_MINUTES=1440)
  -> BackgroundTasks: sincroniza as 7 etapas
```

Três relógios distintos (não confundir): (a) accessToken do UnifOR ~7 min, usado só
durante o sync e descartado; (b) JWT da nossa API, 24h, é o que o front/agente carregam;
(c) sessão do WhatsApp no DynamoDB, TTL 24h. Todos os endpoints derivam o aluno do `sub`
do JWT — nenhum aceita matrícula por parâmetro.

---

## 7. O agente (`CAUTATAU/Agente-Universitario`)

Não está nesta pasta — é outro repo. Estrutura: `app/adapters/` (funções que chamam esta
API e filtram a resposta), `app/tools/` (as `@tool` que o modelo Strands enxerga),
`app/agent/agent_factory.py` (system prompt + lista de tools + criação do agente),
`app/services/academic_rules.py` (cálculo de média/situação, decodificação de horário).

Tools acadêmicas: `student_profile`, `student_performance(_unique)`, `student_disciplines(_unique)`,
`disciplines_schedule`, `student_attendance`, `academic_history`, `academic_situation`,
`student_bills`/`student_pending_bills`, `knowledge_base_query`. A tool `exam_dates` foi
**removida** (não há fonte). O `academic_rules` valida notas com a fórmula
`((AV1+AV2)/2 + AV3)/2` — que confere com a média que o portal mostra.

Coisas que o prompt precisa saber (e sabe, mas confira se mexer): semestre corrente ≠
último período lançado; faltas vêm de `student_attendance`; a data do sistema é no fuso
de Fortaleza (-3) e vai por extenso no prompt (havia bug de UTC virando o dia à noite);
"24.2" = "2024.2".

**Deploy do agente é automático:** o repo tem GitHub Actions (`.github/workflows/deploy.yml`)
que builda e faz deploy no ECS a cada push na `main`. **O deploy desta API é manual**
(build da imagem, push no ECR, `force-new-deployment`).

---

## 8. Infraestrutura AWS

| Recurso | Nome/ID | Papel |
|---|---|---|
| ALB | `agente-academico-alb` | DNS fixo `agente-academico-alb-1773861184.us-east-1.elb.amazonaws.com`. Regra `/chat`→agente, default→API. **NUNCA desligar** (o DNS é endereço fixo do front/Lambda/webhook) |
| ECS cluster | `agente-academico-cluster` | Fargate |
| ECS service (API) | `agente-academico-service` | esta API |
| ECS service (agente) | `agente-strands-service` | o agente |
| RDS | `agente-academico-db` | MySQL, db.t3.micro |
| EC2 | `i-0a912387b31dfb831` | Evolution API + Postgres + Redis (docker-compose em `/opt/evolution/`). Elastic IP `3.226.119.5` (não muda ao desligar) |
| Lambda | `agente-whatsapp-router` | consome o SQS, roteia |
| SQS | `whatsapp-messages` | fila do webhook |
| DynamoDB | `Unifor-users` | sessão telefone→matrícula, chave `phone`, TTL em `expires_at` |
| ECR | `agente-academico-api`, `agente-strands` | imagens |
| Secrets Manager | `agente-academico/database-url`, `/secret-key`, `/webhook-secret` | credenciais |

**Rotina liga/desliga** (para economizar — o projeto passa a maior parte parado): ligar =
`start-db-instance` + `start-instances` (EC2) + `update-service --desired-count 1` nos
dois serviços. Desligar = os dois serviços para 0, `stop-db-instance`, `stop-instances`.
**O ALB fica sempre.** Detalhes: o RDS demora ~poucos min para `available`; a task
definition da API já carrega `WEBHOOK_IPS_PERMITIDOS=3.226.119.5` e
`ACCESS_TOKEN_EXPIRE_MINUTES=1440`; a role da task tem `dynamodb:PutItem/GetItem/Scan/DeleteItem`.
Cuidado: **RDS parado religa sozinho após 7 dias** (comportamento AWS). A EC2 tem perfil
SSM, então dá para rodar comando nela sem SSH (`aws ssm send-command`).

Ao ligar, vale checar a saúde: `GET /` (API), `GET /chat` deve dar 405, os target groups
`healthy`, e a instância do WhatsApp `open` em `http://3.226.119.5:8080/instance/fetchInstances`.

---

## 9. Segurança já feita (card #45)

- **Rate limiting** (`app/core/seguranca_http.py`): login 5/min por matrícula + 30/min
  por IP; webhook 120/min. Contadores em memória do processo (com 1 task é o limite real;
  com N tasks, N×). O IP do chamador vem da **última** posição do `X-Forwarded-For` (o que
  o ALB observou; as anteriores o cliente pode forjar).
- **Origem fixa no webhook**: `WEBHOOK_IPS_PERMITIDOS` (só a EC2 da Evolution). Testado de
  ponta a ponta: da EC2 passa, de fora dá 403, forjar o header não engana. Vazio desliga
  a checagem (desenvolvimento).
- **CORS** só de `FRONTEND_ORIGIN` (sem localhost fixo). Métodos `GET/POST/DELETE/OPTIONS`.
- **Token 24h** (era 3 dias). **`DELETE /whatsapp/session`** para revogar.
- **Segredos rotacionados**: o webhook secret e a `AUTHENTICATION_API_KEY` da Evolution
  (esta é a mais sensível — dá controle da instância do WhatsApp) foram trocados e
  validados; a Lambda foi atualizada. Backup do compose antigo em
  `/opt/evolution/docker-compose.yml.bak` na EC2.

Decisão registrada (não implementar sem motivo): `iss`/`aud`/`jti` e blacklist de JWT —
um emissor só, endpoints de leitura, alcance de um token é um aluno, e o caso perigoso
(revincular telefone) já é coberto pelo DELETE.

Também há um documento à parte com **observações de segurança sobre o portal da própria
UNIFOR** (IDOR potencial não testado, credencial de cliente no bundle JS, session id na
URL) — foi entregue ao Pedro para a orientadora; não está no repo.

---

## 10. Como testar

O padrão usado foi: subir a API local contra um SQLite (Alembic cria as tabelas), com o
`unifor_client` e o DynamoDB **mockados** por fixtures reais, e exercitar cada endpoint —
e também rodar os **adapters reais do agente** contra essa API. Os arquivos de harness
ficaram em `%TEMP%` (efêmeros); se precisar, dá para recriá-los a partir das fixtures.
Lições que só apareceram testando **em produção de verdade** (nunca no mock): a role da
task sem permissão de `Scan`/`DeleteItem`, e o tratamento de erro que escondia a causa.
Sempre que mexer em algo que fala com serviço AWS, repetir o ciclo ligar→testar→desligar.

Ambiente: há um `.venv` na pasta. Windows + PowerShell (cuidado com here-strings do PS
em `git commit -F`; prefira `git commit -F -` via Bash com heredoc).

---

## 11. Estado dos cards (o que confirmar no GitHub e o que falta)

Este é o ponto que o Pedro quer que você avalie. Resumo do que sabemos:

- **#45 (segurança da API):** praticamente **feito** (seção 9). Falta só a revisão por
  outro integrante (processo do time), não código.
- **#40 (endpoints v2 + versionamento `/v2`):** financeiro/histórico e Swagger estão
  **feitos**; o prefixo `/v2` + `deprecated` **não** — e a recomendação é **fechar como
  "não fazer"**: há dois consumidores, ambos do time, e a compatibilidade já foi resolvida
  pelos campos duplicados (seção 5). Versionar seria duplicar 18 rotas para ninguém.
- **#41 (agendamento + resiliência do scraper):** **nada feito**, e o board estava
  marcado como concluído — vale corrigir. O Pedro **aceitou o risco** (o portal não muda
  layout há ~6 anos e o horizonte é ~3 meses). Duas tarefas ainda fariam sentido se
  quiserem: retry com backoff no client, e **fazer o sync marcar `sucesso=False` quando
  uma etapa volta com zero linhas** (hoje um layout mudado grava sucesso e o banco
  apodrece calado). A "carga agendada" esbarra em guardar senha do aluno — inviável sem
  mudar a decisão de segurança.
- **#44 (autenticação no WhatsApp):** a premissa "token de 60 min" está **desatualizada**
  (é 24h). O que **falta de verdade**: a **vinculação telefone↔matrícula não é
  verificada** — quem tem um token vincula o telefone que quiser, inclusive de outra
  pessoa. E o webhook **não filtra mensagem de grupo nem `fromMe`** (bot em grupo = custo
  de Bedrock por mensagem + link de login no grupo). Há também um detalhe de ordenação de
  TTL: o JWT (24h) expira antes ou junto da sessão do DynamoDB (24h), então há uma janela
  em que a Lambda acha a sessão mas o token já expirou e o aluno vê erro em vez do link.
  Correção barata: dar à sessão do DynamoDB um TTL um pouco menor que o do token.
- **"Próximas provas" (consolidar AV1/AV2/AV3):** **bloqueado** — data de prova não existe
  em nenhuma tela do UnifOR raspada. O schema do portal tem os campos (`dtProvaFinal`,
  `dsNotaAvaliacao1/2/3` no objeto `configuracaoNota` da Frequência), mas vêm **nulos** —
  possivelmente se preenchem mais tarde no semestre, ou a UNIFOR não os usa. Antes de
  implementar, confirmar a fonte (olhar a Página da Disciplina no portal, ou usar a janela
  do calendário acadêmico via `knowledge_base_query`). O caso "sem provas futuras" já está
  coberto (rota devolve vazio).

---

## 12. Armadilhas para quem continуa

- **Não commitar segredos.** `evolution-user-data.sh`, `create-instance-body.json`, os
  dumps `*.json`/`*.html` de fixture e os `.env` estão no `.gitignore` por isso.
- **A camada de compatibilidade é intencional** (seção 5). Campos duplicados e `float`
  em vez de `Decimal` existem por causa do agente.
- **Deploy da API é manual; do agente é automático** (seção 7). Um push na `main` do
  agente dispara deploy; nesta API não.
- **Testes em mock não pegam permissão IAM nem erro de serviço AWS** (seção 10).
- **O ALB nunca desliga**, o resto sim. IPs "extras" de Elastic IP não são desperdício —
  dois são do ALB e um é do RDS público.
- **Fortaleza é UTC-3 fixo** (sem horário de verão desde 2019); a data do agente usa isso.
