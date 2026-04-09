"""
Script para criar as tabelas no banco e inserir dados de teste.
Execute: python seed.py
"""
from datetime import date, timedelta
from app.db.session import engine, SessionLocal, Base
from app.models.models import Usuario, Aluno, Disciplina, Nota, Boleto
from app.services.auth_service import hash_senha


def criar_tabelas():
    print("Criando tabelas no banco...")
    Base.metadata.create_all(bind=engine)
    print("Tabelas criadas!")


def popular_banco():
    db = SessionLocal()
    try:
        # Verifica se já tem dados
        if db.query(Usuario).first():
            print("Banco ja possui dados. Pulando seed.")
            return

        print("Inserindo dados de teste...")

        # Usuário/Aluno de teste
        usuario = Usuario(
            nome="Pedro Teste",
            email="pedro@unifor.br",
            senha_hash=hash_senha("123456"),
            tipo="aluno",
        )
        db.add(usuario)
        db.flush()

        aluno = Aluno(
            usuario_id=usuario.id,
            matricula="2021001",
            curso="Ciencia da Computacao",
            periodo=8,
        )
        db.add(aluno)
        db.flush()

        # Disciplinas
        disciplinas = [
            Disciplina(nome="Inteligencia Artificial", codigo="CC801", carga_horaria=80, professor="Prof. Silva"),
            Disciplina(nome="Engenharia de Software", codigo="CC802", carga_horaria=60, professor="Prof. Costa"),
            Disciplina(nome="Banco de Dados II", codigo="CC803", carga_horaria=60, professor="Prof. Almeida"),
        ]
        for d in disciplinas:
            db.add(d)
        db.flush()

        # Notas
        notas = [
            Nota(aluno_id=aluno.id, disciplina_id=disciplinas[0].id, nota1=8.5, nota2=7.0, nota3=9.0, media=8.2, situacao="cursando"),
            Nota(aluno_id=aluno.id, disciplina_id=disciplinas[1].id, nota1=6.0, nota2=7.5, nota3=None, media=None, situacao="cursando"),
            Nota(aluno_id=aluno.id, disciplina_id=disciplinas[2].id, nota1=9.0, nota2=8.0, nota3=8.5, media=8.5, situacao="aprovado"),
        ]
        for n in notas:
            db.add(n)

        # Boletos
        hoje = date.today()
        boletos = [
            Boleto(aluno_id=aluno.id, descricao="Mensalidade Maio/2025", valor=1250.00, vencimento=hoje + timedelta(days=10), status="pendente"),
            Boleto(aluno_id=aluno.id, descricao="Mensalidade Abril/2025", valor=1250.00, vencimento=hoje - timedelta(days=5), status="vencido"),
            Boleto(aluno_id=aluno.id, descricao="Mensalidade Marco/2025", valor=1250.00, vencimento=hoje - timedelta(days=35), status="pago"),
        ]
        for b in boletos:
            db.add(b)

        db.commit()
        print("Dados de teste inseridos!")
        print("")
        print("Credenciais para testar:")
        print("  Email: pedro@unifor.br")
        print("  Senha: 123456")

    except Exception as e:
        db.rollback()
        print(f"Erro ao popular banco: {e}")
        raise
    finally:
        db.close()


if __name__ == "__main__":
    criar_tabelas()
    popular_banco()
