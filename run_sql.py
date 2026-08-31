"""
Executa um arquivo .sql inteiro contra um banco MySQL, sem precisar do
cliente `mysql` instalado -- usa pymysql (a mesma lib que a API ja usa).

Uso:
    python run_sql.py <arquivo.sql> <host> <usuario> [banco]

Pede a senha de forma segura (nao aparece na tela, nao fica no historico do shell).
"""
import os
import sys
import getpass

try:
    import pymysql
except ImportError:
    print("Faltou instalar a lib. Roda: pip install pymysql")
    sys.exit(1)


def split_statements(sql_text: str):
    """Split simples por ';', ignorando linhas de comentario com --."""
    cleaned_lines = []
    for line in sql_text.splitlines():
        stripped = line.strip()
        if stripped.startswith("--"):
            continue
        cleaned_lines.append(line)
    cleaned = "\n".join(cleaned_lines)
    statements = [s.strip() for s in cleaned.split(";") if s.strip()]
    return statements


def main():
    if len(sys.argv) < 4:
        print("Uso: python run_sql.py <arquivo.sql> <host> <usuario> [banco]")
        sys.exit(1)

    path = sys.argv[1]
    host = sys.argv[2]
    user = sys.argv[3]
    database = sys.argv[4] if len(sys.argv) > 4 else None

    password = os.environ.get("DB_PASSWORD")
    if password:
        print(f"Usando senha da variavel DB_PASSWORD ({len(password)} caracteres).")
    else:
        password = getpass.getpass("Senha do MySQL: ")

    with open(path, "r", encoding="utf-8") as f:
        sql_text = f.read()

    statements = split_statements(sql_text)
    print(f"{len(statements)} instrucoes encontradas em {path}. Conectando...")

    conn = pymysql.connect(
        host=host,
        user=user,
        password=password,
        database=database,
        port=3306,
        autocommit=True,
        connect_timeout=15,
    )
    cur = conn.cursor()

    ok = 0
    for i, stmt in enumerate(statements, start=1):
        try:
            cur.execute(stmt)
            ok += 1
        except Exception as e:
            print(f"\nERRO na instrucao {i}/{len(statements)}:")
            print(stmt[:300])
            print(f"-> {e}")
            conn.close()
            sys.exit(1)

    conn.close()
    print(f"OK -- {ok} instrucoes executadas com sucesso em {path}.")


if __name__ == "__main__":
    main()