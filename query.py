"""
Roda uma query SELECT no RDS e imprime o resultado em tabela simples.

Uso:
    python query.py "<query SQL>" <host> <usuario> [banco]

Senha vem de DB_PASSWORD (variavel de ambiente) ou pede via prompt seguro,
mesmo padrao do run_sql.py.

Exemplo:
    $env:DB_PASSWORD = "..."
    py query.py "SELECT id, nome, LEFT(senha,4) FROM Aluno WHERE nome LIKE '%Tatiana%'" agente-academico-db.cavyuwa0qnu0.us-east-1.rds.amazonaws.com admin tcc_universidade
"""
import os
import sys
import getpass

try:
    import pymysql
except ImportError:
    print("Faltou instalar a lib. Roda: pip install pymysql")
    sys.exit(1)


def main():
    if len(sys.argv) < 4:
        print('Uso: python query.py "<query SQL>" <host> <usuario> [banco]')
        sys.exit(1)

    query = sys.argv[1]
    host = sys.argv[2]
    user = sys.argv[3]
    database = sys.argv[4] if len(sys.argv) > 4 else None

    password = os.environ.get("DB_PASSWORD")
    if password:
        print(f"Usando senha da variavel DB_PASSWORD ({len(password)} caracteres).")
    else:
        password = getpass.getpass("Senha do MySQL: ")

    conn = pymysql.connect(
        host=host,
        user=user,
        password=password,
        database=database,
        port=3306,
        connect_timeout=15,
    )
    cur = conn.cursor()
    cur.execute(query)

    if cur.description is None:
        conn.commit()
        print(f"OK -- {cur.rowcount} linha(s) afetada(s).")
        conn.close()
        return

    cols = [d[0] for d in cur.description]
    rows = cur.fetchall()

    print(" | ".join(cols))
    print("-" * (len(" | ".join(cols))))
    for row in rows:
        print(" | ".join(str(v) for v in row))

    print(f"\n{len(rows)} linha(s).")
    conn.close()


if __name__ == "__main__":
    main()
