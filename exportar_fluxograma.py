import getpass
import json

from app.scraping.unifor_client import login, get_fluxograma

MATRICULA = "2013702"


def main() -> None:
    senha = getpass.getpass("Senha: ")
    sess = login(MATRICULA, senha)
    print("Login OK.")

    grade = get_fluxograma(sess, MATRICULA)

    with open("fluxograma.json", "w", encoding="utf-8") as f:
        json.dump(grade, f, ensure_ascii=False, indent=2)

    print(f"{len(grade)} disciplinas na grade curricular salvas em fluxograma.json")


if __name__ == "__main__":
    main()