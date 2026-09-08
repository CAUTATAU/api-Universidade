import getpass
import json

from app.scraping.unifor_client import login, get_id_pessoa, get_extrato

MATRICULA = "2013702"


def main() -> None:
    senha = getpass.getpass("Senha: ")
    sess = login(MATRICULA, senha)
    print("Login OK. access_token expira em", sess.token_expires_in, "s")

    pessoa = get_id_pessoa(sess, MATRICULA)
    id_pessoa = pessoa["idPessoa"]
    print(f"idPessoa resolvido: {id_pessoa}")

    abertos = get_extrato(sess, id_pessoa, matricula=MATRICULA, situacao=1)
    baixados = get_extrato(sess, id_pessoa, matricula=MATRICULA, situacao=3, page_size=50)

    resultado = {"pessoa": pessoa, "abertos": abertos, "baixados": baixados}

    with open("financeiro.json", "w", encoding="utf-8") as f:
        json.dump(resultado, f, ensure_ascii=False, indent=2)

    n_abertos = len(abertos["content"]) if abertos else 0
    n_baixados = baixados["total_elements"] if baixados else 0
    print(f"{n_abertos} títulos em aberto, {n_baixados} baixados no total. Salvo em financeiro.json")


if __name__ == "__main__":
    main()