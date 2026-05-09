"""
gera_seed_financeiro.py

Regenera a tabela Financeiro com dados realistas:
- 1 boleto/mês por aluno entre 01/2024 e 12/2026 (36 meses)
- Boletos < 06/2026: 90% "Pago", 10% "Atrasado"
- Boletos >= 06/2026: "Em aberto"

Uso: python gera_seed_financeiro.py
"""

import pymysql
import random
from datetime import date

# --- Config ---
HOST = "tcc-universidade-db.c8pmgki887qb.us-east-1.rds.amazonaws.com"
PORT = 3306
USER = "admin"
PASSWORD = "Unifor123"
DATABASE = "tcc_universidade"

PRIMEIRO_MES = (2024, 1)
ULTIMO_MES = (2026, 12)
CORTE_EM_ABERTO = (2026, 6)   # >= junho/2026 -> Em aberto
PCT_ATRASADO = 0.10           # 10% dos antigos viram Atrasado

VALOR_INT_MIN = 1500.00
VALOR_INT_MAX = 2200.00
DESCONTO_MIN = 0.10
DESCONTO_MAX = 0.20


def gerar_meses(inicio, fim):
    meses = []
    ano, mes = inicio
    while (ano, mes) <= fim:
        meses.append((ano, mes))
        mes += 1
        if mes > 12:
            mes = 1
            ano += 1
    return meses


def main():
    print("Conectando ao RDS...")
    conn = pymysql.connect(
        host=HOST, port=PORT, user=USER,
        password=PASSWORD, database=DATABASE, charset="utf8mb4",
    )
    cur = conn.cursor()

    cur.execute("SELECT id FROM Aluno ORDER BY id")
    alunos = [r[0] for r in cur.fetchall()]
    print(f"  {len(alunos)} alunos encontrados")

    print("Apagando Financeiro atual...")
    cur.execute("DELETE FROM Financeiro")
    print(f"  {cur.rowcount} linhas removidas")

    meses = gerar_meses(PRIMEIRO_MES, ULTIMO_MES)
    total_esperado = len(alunos) * len(meses)
    print(f"Gerando {len(alunos)} alunos x {len(meses)} meses = {total_esperado} boletos")

    rows = []
    random.seed(42)  # determinístico
    for matricula in alunos:
        for ano, mes in meses:
            mes_ref = f"{mes:02d}/{ano}"
            data_venc = date(ano, mes, 10)

            valor_integral = round(random.uniform(VALOR_INT_MIN, VALOR_INT_MAX), 2)
            desconto_pct = random.uniform(DESCONTO_MIN, DESCONTO_MAX)
            valor_desconto = round(valor_integral * (1 - desconto_pct), 2)

            if (ano, mes) >= CORTE_EM_ABERTO:
                status = "Em aberto"
            else:
                status = "Atrasado" if random.random() < PCT_ATRASADO else "Pago"

            rows.append((matricula, mes_ref, valor_integral, valor_desconto, status, data_venc))

    print("Inserindo em batch...")
    cur.executemany(
        """
        INSERT INTO Financeiro
            (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
        VALUES (%s, %s, %s, %s, %s, %s)
        """,
        rows,
    )
    conn.commit()
    print(f"  {cur.rowcount} boletos inseridos")

    # Validação
    print("\n--- Distribuição por status ---")
    cur.execute("SELECT status_pagamento, COUNT(*) FROM Financeiro GROUP BY status_pagamento")
    for status, qtd in cur.fetchall():
        print(f"  {status}: {qtd}")

    print("\n--- Próximos 8 meses em aberto ---")
    cur.execute("""
        SELECT mes_referencia, COUNT(*) qtd
        FROM Financeiro
        WHERE status_pagamento = 'Em aberto'
        GROUP BY mes_referencia
        ORDER BY data_vencimento
        LIMIT 8
    """)
    for mes_ref, qtd in cur.fetchall():
        print(f"  {mes_ref}: {qtd}")

    print("\n--- Sample do aluno 1 ---")
    cur.execute("""
        SELECT mes_referencia, valor_desconto, status_pagamento, data_vencimento
        FROM Financeiro
        WHERE fk_matricula_aluno = 1
        ORDER BY data_vencimento DESC
        LIMIT 5
    """)
    for r in cur.fetchall():
        print(f"  {r}")

    cur.close()
    conn.close()
    print("\n✓ Pronto.")


if __name__ == "__main__":
    main()
