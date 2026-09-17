# Testes de integração da API (#48)

Suíte pytest que sobe a API real (`main.app`) contra um SQLite temporário, com o
cliente do UnifOR e o DynamoDB trocados por dublês em memória. **Nenhum teste toca
a rede ou a AWS**, e todos os dados são sintéticos (matrícula 9999999) — nenhuma PII
de aluno real entra no repositório.

## Rodar

```bash
pip install -r requirements-dev.txt
pytest
```

## O que cobre

- `test_parsers.py` — parsing do scraping (nota "----"/"ZERO", grafo DWR, soma de
  turmas na frequência, horário de 2 dias, notas e datas de prova, incluindo a
  duplicata de data que já quebrou em produção).
- `test_auth.py` — login (credencial inválida → 401, portal fora → 502, sucesso
  dispara o sync), register desativado (410), validação (422), rate limiting (429
  por matrícula, sem afetar outra matrícula).
- `test_aluno.py` — perfil, histórico, desempenho, disciplina/{codigo} (404),
  notas do semestre, calendário de provas (ordenação futura-primeiro), frequência,
  situação acadêmica oficial, e a camada de compatibilidade (nota_av3=float,
  status_pagamento derivado).
- `test_seguranca.py` — limitador de taxa, IP lido do fim do X-Forwarded-For,
  origem do webhook (403), segredo do webhook (401), CORS (preflight DELETE ok,
  origem desconhecida bloqueada).
