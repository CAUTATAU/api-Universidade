# Novo schema do banco — api-Universidade

Baseado 100% em dados reais raspados do UnifOR Online (não mais na estrutura
fictícia original). Substitui as tabelas Aluno/Disciplina/Desempenho/
Situacao_Academica/Financeiro antigas.

## Decisão: dropar o RDS e recriar do zero

Os 500 registros fictícios não têm valor nenhum, e os 2 reais (Pedro/Cauã)
inseridos manualmente vão ser repostos — com mais completude — pela própria
raspagem. O schema mudou de forma estrutural (chaves diferentes,
granularidade diferente, tabelas novas), então migração incremental
(ALTER TABLE) custaria mais que recriar. Recomendo: `pg_dump`/snapshot só
por precaução, depois `DROP` de tudo e recriação via Alembic a partir dos
models novos.

## Mudança no fluxo de autenticação

**Elimina completamente a senha local.** Hoje `/auth/login` compara hash
bcrypt salvo no banco. Fluxo novo:

1. `/auth/login` recebe `{matricula, senha}`
2. Chama `unifor_client.login(matricula, senha)` (repo já entregue)
3. Se `UniforAuthError` → 401
4. Se sucesso → resolve/atualiza `id_pessoa` via `get_id_pessoa()` (só na
   primeira vez ou se ainda não tiver), faz `upsert` do registro em `aluno`
5. Emite o JWT próprio da aplicação (`sub=matricula`) — igual já fazia
6. Dispara sync em background (ver abaixo) — não bloqueia a resposta do login

Não existe mais campo de senha na tabela `aluno`.

## Estratégia de sincronização

Raspar ao vivo a cada pergunta do WhatsApp é lento demais (login + bootstrap
+ chamada, repetido por endpoint) e usa a matrícula/senha em toda mensagem.
Em vez disso:

- **No login**: dispara sync completo em background (Histórico, Fluxograma,
  Frequência, Financeiro) pra aquele aluno, populando as tabelas de cache.
- **Periódico**: job agendado (cron/EventBridge) reexecuta o sync pra todos
  os alunos ativos — 1x/dia é razoável dado que nota/frequência não mudam a
  toda hora.
- O agente de IA sempre responde a partir do cache local, nunca chamando o
  UnifOR ao vivo por pergunta.
- Tabela `sincronizacao_log` registra cada tentativa (sucesso/erro/quando),
  serve tanto pra debug quanto pra decidir se um sync está muito velho.

## Tabelas

### `aluno`
| Campo | Tipo | Origem |
|---|---|---|
| `nr_matricula` (PK) | int | login |
| `id_pessoa` | int, unique | `get_id_pessoa()` |
| `nm_pessoa` | str | `get_id_pessoa()` |
| `cpf` | str(11) | `get_id_pessoa()` (nrCpf+dvCpf concatenado) |
| `sexo` | str | `get_id_pessoa()` |
| `cd_curso`, `cd_habilitacao` | str | conhecidos hoje só pro Pedro (10/7) — **para outros alunos, ainda não sabemos de onde vêm automaticamente**, ver Gaps |
| `nm_curso` | str | `get_id_pessoa()` → `matriculas[].nmCurso` |
| `telefone` | str, unique, nullable | vínculo telefone↔matrícula, já existia |
| `criado_em`, `atualizado_em` | datetime | controle interno |

### `disciplina` (catálogo, não é por aluno)
| Campo | Tipo | Origem |
|---|---|---|
| `cd_disciplina` (PK) | str | Histórico/Fluxograma |
| `nm_disciplina` | str | idem |
| `carga_horaria` | int | `vlCargaHorariaDisc` parseado |
| `nr_creditos_teoricos`, `nr_creditos_praticos` | int | idem |

### `grade_curricular` (currículo do curso — obrigatórias + optativas por semestre)
| Campo | Tipo | Origem |
|---|---|---|
| `id` (PK) | serial | — |
| `cd_curso`, `cd_habilitacao` | str | parâmetros usados no `get_fluxograma()` |
| `cd_disciplina` (FK) | str | Fluxograma |
| `semestre` | int, nullable | Fluxograma (`null` = optativa) |
| `ds_semestre` | str | "Semestre 01".."08" ou "Optativas do ciclo profissional" |
| `tp_disciplina` | int | 1=obrigatória, 3=optativa |

Unique: `(cd_curso, cd_habilitacao, cd_disciplina)`

### `desempenho` (histórico de notas por período já cursado)
| Campo | Tipo | Origem |
|---|---|---|
| `id` (PK) | serial | — |
| `nr_matricula` (FK) | int | Histórico |
| `cd_disciplina` (FK) | str | idem |
| `cd_periodo` | int | idem (ex: 221) |
| `ds_periodo` | str | idem ("2022.1") |
| `nota_parcial1_raw`, `nota_parcial2_raw`, `nota_final_raw` | str, nullable | valor cru — pode vir `"----"` (não lançada) ou `"ZERO"` |
| `nota_final`, `media` | numeric(4,2), nullable | **parseado**: `"----"`→`null`, `"ZERO"`→`0`, senão `float()` |
| `pc_frequencia` | int, nullable | parseado de string |
| `st_historico` | str(5) | APR / REF / REP / TRC |
| `nr_cred_validados` | int, nullable | idem |
| `qt_creditos_obtidos_periodo` | int, nullable | acumulado de carga horária até aquele período |

Unique: `(nr_matricula, cd_disciplina, cd_periodo)`

### `frequencia_mensal` (frequência do semestre atual, granularidade mensal)
| Campo | Tipo | Origem |
|---|---|---|
| `id` (PK) | serial | — |
| `nr_matricula` (FK) | int | contexto da sessão (não vem no payload) |
| `cd_disciplina` (FK) | str | Frequência |
| `nr_turma` | int | Frequência — **disciplina pode ter mais de uma turma** (encontros semanais diferentes) |
| `ano` | int | **não vem no payload** — o sync job precisa injetar o ano corrente |
| `nr_mes` | int (1-12) | Frequência |
| `nr_faltas`, `nr_presencas` | int, nullable | idem |
| `pc_frequencia` | int, nullable | percentual agregado da disciplina (repetido em cada turma) |
| `mes_disponivel` | bool | `fgMesDisponivel` — mês já tem dado real ou é futuro |

Unique: `(nr_matricula, cd_disciplina, nr_turma, ano, nr_mes)`

**Importante**: pra saber a frequência agregada de uma disciplina num mês,
**somar** `nr_faltas`/`nr_presencas` de todas as `nr_turma` daquele
`cd_disciplina` — não pegar uma turma isolada.

### `financeiro`
| Campo | Tipo | Origem |
|---|---|---|
| `id` (PK) | int | **reaproveita o `id` do UnifOR** (já é globalmente único) |
| `nr_matricula` (FK), `id_pessoa` | int | `get_extrato()` |
| `competencia`, `vencimento` | date | idem |
| `especie` | str(100) | texto livre — não é só "Mensalidade Acadêmica" (tem "Processo", "...Negociação de Títulos Vencidos" etc) |
| `situacao` | str(20) | Aberto / Baixado |
| `vl_titulo`, `vl_a_pagar` | numeric(10,2) | idem |
| `nm_modalidade_cobranca` | str, nullable | idem |
| `has_checkout` | bool | idem |
| `bordero` | int, nullable | idem |

### `sincronizacao_log`
| Campo | Tipo |
|---|---|
| `id` (PK) | serial |
| `nr_matricula` (FK) | int |
| `tipo` | str — historico / fluxograma / frequencia / financeiro |
| `executado_em` | datetime |
| `sucesso` | bool |
| `erro` | str, nullable |

## Gaps conhecidos (não resolvidos ainda)

1. **`cd_curso`/`cd_habilitacao` de outros alunos**: só sabemos os do Pedro
   (10/7) porque vieram fixos no cURL dele. Pra funcionar com qualquer
   aluno, falta achar de onde a tela tira isso automaticamente (provavelmente
   outro campo em `get_id_pessoa()` ou uma chamada auxiliar ainda não
   mapeada) — sem isso, `get_fluxograma()` só funciona pro curso certo se
   passado na mão.
2. **Situação Acadêmica (carga horária exigida vs obtida, visão de curso
   inteiro)**: os campos `qtCreditosExigidos`/`qtCreditosObtidos` vêm sempre
   `null` no Histórico e Fluxograma — precisa de outra tela/endpoint ainda
   não investigado.
3. **`ano` da Frequência**: precisa ser inferido pelo sync job a partir do
   período letivo corrente, não vem no payload da API.
