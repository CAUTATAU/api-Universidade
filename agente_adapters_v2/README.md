# Adapters do agente — o que muda com o contrato do UnifOR

> **Estado:** os adapters corrigidos que estavam nesta pasta (`desempenho_adapter.py`,
> `disciplinas_adapter.py`) foram removidos — eles foram escritos para o modelo
> fictício antigo (`nota_av1/av2/av3`, `semestre_letivo`, `codDisciplina`), que não
> existe mais. Só `api_erros.py` continua válido: o envelope de erro da API não mudou.

O repositório do agente (`agente-strands`) precisa de um passe novo em
`app/adapters/`. Abaixo, o de-para completo entre o que os adapters leem hoje e o
que a API passa a devolver.

## Campos que mudaram

| Adapter | Lê hoje | Passa a ser |
| --- | --- | --- |
| `desempenho_adapter` | `item["nota_av1"]`, `nota_av2`, `nota_av3` | `nota_parcial1`, `nota_parcial2`, `nota_final` (mais `media`) |
| `desempenho_adapter` | `item["frequencia"]` | `item["pc_frequencia"]` (percentual inteiro, 0–100) |
| `desempenho_adapter` | `item["num_faltas"]` | não existe mais aqui — faltas agora vêm de `GET /aluno/frequencia` |
| `desempenho_adapter` | `item["semestre_letivo"]` | `cd_periodo` (int, ex: 261) + `ds_periodo` (str, "2026.1") |
| `desempenho_adapter` | `disciplina.codDisciplina`, `disciplina.nome` | `disciplina.cd_disciplina`, `disciplina.nm_disciplina` |
| `disciplinas_adapter` | `codDisciplina`, `nome`, `professor`, `horario` | `cd_disciplina`, `nm_disciplina` — **`professor` e `horario` não existem mais** |
| `historico_academico_adapter` | `semestre_data["semestre_letivo"]` | `ds_periodo` (a resposta agora é uma lista de períodos) |
| `situacao_academica_adapter` | os 6 campos de carga | mesmos nomes, mas `carga_horaria_obrigatoria_exigida`, `carga_horaria_optativa_exigida` e `progresso_optativa_pct` vêm `null`; `progresso_obrigatoria_pct` passa a ser % de **disciplinas**, e entram `disciplinas_obrigatorias_total`/`_aprovadas` |

## Tools que perdem a fonte de dados

- **`exam_dates`** (rota `/aluno/calendario-avaliacoes`, removida da API): data de
  prova não aparece em nenhuma tela do UnifOR raspada até agora — os valores que
  existiam antes eram sintéticos. A tool precisa sair do `agent_factory`, ou o
  agente vai chamar rota que não existe.
- **`disciplines_schedule`** (`/aluno/horarios`): **voltou**, agora com dado real do
  Mapa de Disciplinas. Mudou o formato: em vez de um código tipo `"N3AB"` para
  decodificar, cada item já vem com `dia_semana`, `nr_dia_semana` (1=segunda),
  `hr_inicio`, `hr_fim`, `cd_sala`, `nr_turma` e `sem_horario_fixo`. O
  `decodificar_horarios()` do `academic_rules` não serve mais para esta rota —
  o texto já vem pronto.
- **`student_disciplines_unique`**: continua funcionando, mas sem `professor`/`horario`.

## Cuidado ao responder sobre "este semestre"

`/aluno/desempenho` devolve o **último período lançado** (ex: 2026.1), não o semestre em
curso — o UnifOR só lança nota no histórico quando o período fecha. As disciplinas do
semestre atual estão em `/aluno/disciplinas` e `/aluno/frequencia`, ainda sem nota. O
prompt do agente precisa dessa distinção, senão ele responde nota velha como se fosse
da prova que o aluno ainda vai fazer. Cada item traz `ds_periodo` — use no texto.

## Tool nova recomendada

`GET /aluno/frequencia` devolve faltas e presenças reais por disciplina no semestre
corrente, com detalhamento mês a mês — é o dado que responde "quantas faltas eu
tenho?", que antes não existia no banco:

```json
[{"cd_disciplina": "T338", "nm_disciplina": "...", "ano": 2026,
  "nr_faltas": 4, "nr_presencas": 28, "pc_frequencia": 88,
  "meses": [{"nr_mes": 8, "nr_faltas": 2, "nr_presencas": 14, "mes_disponivel": true}]}]
```

As turmas já vêm somadas pela API (uma disciplina com dois encontros semanais tem
duas turmas no UnifOR, cada uma com sua contagem).

## O que não mudou

- URL, corpo e resposta de `/auth/login` — o front e o `token_provider` do agente
  continuam iguais.
- O envelope de erro: `{"erro": {"codigo", "mensagem"}, "detail"}`. Use
  `api_erros.py` deste diretório para ler `erro.codigo` em vez do texto.
- Os códigos de erro já conhecidos (`CREDENCIAIS_INVALIDAS`, `TOKEN_INVALIDO`,
  `DISCIPLINA_NAO_ENCONTRADA`, `ALUNO_NAO_ENCONTRADO`). Entrou um novo:
  `UNIFOR_INDISPONIVEL` (502), quando o portal da UNIFOR não responde no login.
