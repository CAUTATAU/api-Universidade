import getpass
import json

from app.scraping.unifor_client import login, get_frequencia

MATRICULA = "2013702"


def main() -> None:
    senha = getpass.getpass("Senha: ")
    sess = login(MATRICULA, senha)
    print("Login OK.")

    disciplinas = get_frequencia(sess)

    with open("frequencia.json", "w", encoding="utf-8") as f:
        json.dump(disciplinas, f, ensure_ascii=False, indent=2)

    print(f"{len(disciplinas)} disciplinas com frequência salvas em frequencia.json")


if __name__ == "__main__":
    main()