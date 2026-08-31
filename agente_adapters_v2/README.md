# Adapters do agente — contrato v2 (parte 1, núcleo acadêmico)

Estes arquivos substituem os do repositório do **agente** (`agente-strands`), em
`app/adapters/`. Foram extraídos da imagem em produção
(`agente-strands:e844448311c8f7cbe9686af9b829f87a60930534`), corrigidos contra o
contrato revisado e testados contra a API real.

| Arquivo | Copiar para | O que muda |
| --- | --- | --- |
| `api_erros.py` | `app/adapters/api_erros.py` (novo) | Lê o envelope de erro único da API (`erro.codigo` / `erro.mensagem`) |
| `desempenho_adapter.py` | `app/adapters/desempenho_adapter.py` | `carga_horaria` vinha sempre `null`; agora sai de `disciplina.carga_horaria` |
| `disciplinas_adapter.py` | `app/adapters/disciplinas_adapter.py` | `get_disciplines_unique` lia campos no nível errado — **todos vinham `null`** |

Os outros quatro adapters acadêmicos (`horario_disciplinas`, `data_avaliacoes`,
`situacao_academica`, `historico_academico`) já estavam corretos contra o contrato
revisado e não precisam de alteração.

## Os dois bugs corrigidos

**1. `desempenho_adapter.get_student_performance`** lia `item.get("carga_horaria")`
no topo do item. A API sempre devolveu a carga horária dentro do objeto aninhado
`disciplina`, então o campo chegava `null` no agente em toda resposta.

**2. `disciplinas_adapter.get_disciplines_unique`** chama `/aluno/disciplinas/{codigo}`
esperando um `DisciplinaOutput` (`codDisciplina`, `nome`, `professor`, `horario`…),
mas essa rota devolve um `DesempenhoOutput`, com esses dados em `disciplina.*`.
Resultado: a tool `student_disciplines_unique` respondia com todos os campos `null`.
Como a mesma rota é usada por `get_student_performance_unique` (que já lia o campo
aninhado corretamente), a rota foi mantida como está e o adapter foi ajustado.

## Tratamento de erro

A API agora responde erro sempre no mesmo formato:

```json
{"erro": {"codigo": "DISCIPLINA_NAO_ENCONTRADA", "mensagem": "Disciplina X não encontrada para este aluno"}, "detail": "..."}
```

`api_erros.mensagem_de_erro(exc)` extrai `erro.mensagem` e o código, para a tool
devolver ao modelo o motivo real ("disciplina não encontrada") em vez de
`404 Client Error: Not Found for url: ...`. O campo `detail` continua existindo,
então adapters antigos não quebram.
