# Updates da API para o repositório do agente (`agente-strands`)

A API deixou de usar o banco fictício e passou a servir dados reais raspados do
UnifOR Online. Isso muda o nome de vários campos, remove uma rota, devolve outra
com formato novo e cria duas rotas novas. **Os adapters em `app/adapters/`
precisam de um passe.**

Base da API (inalterada): `http://agente-academico-alb-1773861184.us-east-1.elb.amazonaws.com`
Swagger sempre atualizado em `/docs`.

---

## 1. O que NÃO mudou

- **`/auth/login`**: mesma URL, mesmo corpo (`{matricula, senha}`), mesma resposta
  (`access_token`, `token_type`, `aluno{matricula, nome, curso}`). O
  `token_provider` do agente continua igual. A diferença é interna: a senha agora
  é validada no UnifOR Online, não mais contra um hash local.
- **Envelope de erro**: `{"erro": {"codigo", "mensagem"}, "detail"}`. `detail`
  continua repetindo a mensagem, então quem lia esse campo não quebra.
- **Códigos de erro** já conhecidos: `CREDENCIAIS_INVALIDAS`, `TOKEN_INVALIDO`,
  `ALUNO_NAO_ENCONTRADO`, `DISCIPLINA_NAO_ENCONTRADA`.
- **Financeiro**: as quatro rotas continuam nos mesmos caminhos (mudaram os campos
  do corpo — ver seção 4).

## 2. Campos que mudaram (acadêmico)

| Adapter | Lê hoje | Passa a ser |
| --- | --- | --- |
| `desempenho_adapter` | `nota_av1`, `nota_av2`, `nota_av3` | `nota_parcial1`, `nota_parcial2`, `nota_final` (e `media`) |
| `desempenho_adapter` | `frequencia` | `pc_frequencia` (inteiro, 0–100) |
| `desempenho_adapter` | `num_faltas` | não existe mais aqui — faltas vêm de `/aluno/frequencia` |
| `desempenho_adapter` | `semestre_letivo` | `cd_periodo` (int, ex: `261`) + `ds_periodo` (str, `"2026.1"`) |
| `desempenho_adapter` | `disciplina.codDisciplina`, `disciplina.nome` | `disciplina.cd_disciplina`, `disciplina.nm_disciplina` |
| `disciplinas_adapter` | `codDisciplina`, `nome` | `cd_disciplina`, `nm_disciplina` |
| `disciplinas_adapter` | `professor`, `horario` | **não existem mais** no cadastro da disciplina; horário agora tem rota própria |
| `historico_academico_adapter` | `semestre_data["semestre_letivo"]` | `ds_periodo` (a resposta é uma lista de períodos) |
| `situacao_academica_adapter` | os 6 campos de carga | ver seção 5 — três deles agora vêm `null` |

Um lembrete que já valia antes e continua valendo: **`/aluno/disciplinas/{codigo}`
devolve um desempenho, não um cadastro de disciplina** — os dados da disciplina
estão no campo aninhado `disciplina`.

## 3. Cuidado: "este semestre" ≠ último período lançado

Esse é o ponto que mais afeta a qualidade da resposta do agente.

O histórico do UnifOR só recebe a linha de uma disciplina **quando o período
fecha**. Enquanto o semestre corre, ele não aparece no histórico.

| Pergunta do aluno | Rota certa | O que ela cobre |
| --- | --- | --- |
| "quais disciplinas estou cursando?" | `/aluno/disciplinas` | semestre corrente (ex: 2026.2) |
| "qual meu horário de aula?" | `/aluno/horarios` | semestre corrente |
| "quantas faltas eu tenho?" | `/aluno/frequencia` | semestre corrente |
| "quais foram minhas notas?" | `/aluno/desempenho` | **último período lançado** (ex: 2026.1) |
| "como foi meu histórico?" | `/aluno/historico` | todos os períodos |

`/aluno/perfil` traz os dois valores separados, `semestre_corrente` e
`ultimo_periodo_com_notas`, e cada item de desempenho traz `ds_periodo`. **O prompt
precisa usar isso no texto**, senão o agente responde nota de 2026.1 como se fosse
da prova que o aluno ainda vai fazer em 2026.2.

## 4. Rotas: o que saiu, o que voltou, o que é novo

### Saiu: `exam_dates` → `/aluno/calendario-avaliacoes` (404)

Data de prova não aparece em nenhuma tela do UnifOR raspada até agora. Os valores
que existiam antes eram sintéticos. **A tool precisa sair do `agent_factory`**, ou
o agente chama rota inexistente.

### Voltou com formato novo: `disciplines_schedule` → `/aluno/horarios`

Agora vem do Mapa de Disciplinas do UnifOR, com dado real:

```json
[{"cd_disciplina": "T337", "nm_disciplina": "Ger de serviços no ciberespaço",
  "nr_turma": 40, "nr_dia_semana": 1, "dia_semana": "segunda",
  "turno_hora": "NA", "hr_inicio": "19:00", "hr_fim": "19:50",
  "cd_sala": "B12", "sem_horario_fixo": false}]
```

- O horário **já vem legível** (`hr_inicio`/`hr_fim`): o `decodificar_horarios()` do
  `academic_rules` **não serve mais para esta rota** — o formato aqui é turno + uma
  letra (`"NA"`), diferente do `"N3AB"` de antes.
- Ordenado por dia da semana e hora.
- Disciplina sem horário fixo (EAD, atividade complementar) vem no fim, com
  `sem_horario_fixo: true` e dia/horário nulos.

### Nova: `/aluno/frequencia`

Responde "quantas faltas eu tenho?", que antes não existia no banco:

```json
[{"cd_disciplina": "T338", "nm_disciplina": "Ger da implantação de sistemas",
  "ano": 2026, "nr_faltas": 4, "nr_presencas": 12, "pc_frequencia": 95,
  "meses": [{"nr_mes": 8, "nr_faltas": 2, "nr_presencas": 6, "mes_disponivel": true}]}]
```

Uma disciplina com dois encontros semanais tem duas turmas no UnifOR, cada uma com
sua contagem — **a API já soma as turmas**, não precisa somar de novo.

### Nova: `/aluno/sincronizacoes`

Última tentativa de cada tipo de sincronização (`financeiro`, `historico`,
`fluxograma`, `frequencia`, `horario`) com `sucesso`, `erro` e `executado_em`.
Serve para o agente saber a idade do cache — e para debugar quando um dado parecer
velho.

## 5. Situação acadêmica: três campos agora vêm `null`

```json
{"carga_horaria_obrigatoria_obtida": 2628,
 "carga_horaria_obrigatoria_exigida": null,
 "progresso_obrigatoria_pct": 88.9,
 "carga_horaria_optativa_obtida": 72,
 "carga_horaria_optativa_exigida": null,
 "progresso_optativa_pct": null,
 "disciplinas_obrigatorias_total": 45,
 "disciplinas_obrigatorias_aprovadas": 40,
 "disciplinas_aprovadas": 41,
 "disciplinas_pendentes": 5}
```

O fluxograma do UnifOR só informa carga horária de disciplina **já cursada**, então
a carga total do curso não é calculável — publicar uma soma parcial daria um falso
"100% concluído". **`progresso_obrigatoria_pct` agora é percentual de disciplinas,
não de carga horária.** O texto do agente precisa dizer "40 de 45 disciplinas", não
"X de Y horas".

## 6. Financeiro: campos novos

O extrato real do UnifOR tem só duas situações, `Aberto` e `Baixado`. **Não existe
mais `Atrasado`**: título vencido é um `Aberto` com `vencimento` no passado — o
atraso é derivado da data.

| Antes | Agora |
| --- | --- |
| `mes_referencia` (`"08/2026"`) | `competencia` (date, `"2026-08-01"`) |
| `valor_integral`, `valor_desconto`, `valor_final` | `vl_titulo`, `vl_a_pagar` |
| `status_pagamento` (`Pago`/`Em aberto`/`Atrasado`) | `situacao` (`Aberto`/`Baixado`) |
| `data_vencimento` | `vencimento` |
| — | `especie` (`"Mensalidade Acadêmica"`, `"Processo"`, negociação…) |

`/financeiro/resumo` também mudou: `total_aberto`, `total_pago`, `qtd_titulos`,
`qtd_em_aberto`, `titulos[]`.

## 7. Sessão do WhatsApp expira todo dia

O item no DynamoDB (`Unifor-users`) passou de 48h para **24h** de TTL. Efeito
prático no fluxo da Lambda:

- Depois de 24h sem novo login, `get_session()` não acha a sessão e o aluno recebe o
  link de login — comportamento que a Lambda já implementa, nada a mudar lá.
- Como **todo login ressincroniza os dados do UnifOR**, o cache de quem usa o
  WhatsApp nunca fica mais de um dia velho.
- Um token vazado tem janela de uso de no máximo 24h.

O JWT da aplicação continua com validade de 3 dias (`ACCESS_TOKEN_EXPIRE_MINUTES`),
mas quem manda no WhatsApp é o TTL da sessão: 24h.

## 8. Erro novo

| Código | Status | Quando |
| --- | --- | --- |
| `UNIFOR_INDISPONIVEL` | 502 | O portal da UNIFOR não respondeu no login |

É diferente de `CREDENCIAIS_INVALIDAS` (401): aqui a senha pode estar certa, o
portal é que está fora. Vale o agente dizer "o sistema da UNIFOR está fora do ar,
tenta em instantes" em vez de "sua senha está errada".

## 9. Checklist para o repositório do agente

- [ ] `desempenho_adapter`: renomear os campos de nota, frequência e período
- [ ] `disciplinas_adapter`: `cd_disciplina`/`nm_disciplina`; parar de esperar `professor`/`horario`
- [ ] `historico_academico_adapter`: `ds_periodo` no lugar de `semestre_letivo`
- [ ] `situacao_academica_adapter`: tratar os três campos `null`; usar contagem de disciplinas
- [ ] `mensalidades_adapter`: campos novos do financeiro
- [ ] `horario_disciplinas_adapter`: novo formato, sem `decodificar_horarios()`
- [ ] Remover a tool `exam_dates` do `agent_factory`
- [ ] Criar tool para `/aluno/frequencia` (faltas)
- [ ] Prompt: distinguir semestre corrente de último período lançado
- [ ] Prompt: falar em disciplinas aprovadas, não em carga horária exigida

Dúvida sobre qualquer campo: `/docs` na API tem o schema de todas as rotas, com
exemplo e descrição de cada campo.
