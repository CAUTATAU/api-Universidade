import getpass
import json

from app.scraping.unifor_client import login, get_historico

MATRICULA = "2013702"


def main() -> None:
    senha = getpass.getpass("Senha: ")
    sess = login(MATRICULA, senha)
    print("Login OK.")

    dados = get_historico(sess, MATRICULA)

    with open("historico_completo.json", "w", encoding="utf-8") as f:
        json.dump(dados, f, ensure_ascii=False, indent=2)

    print(f"{len(dados)} registros salvos em historico_completo.json")


if __name__ == "__main__":
    main()