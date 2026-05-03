"""
Popula o banco com dados de teste.
Execute: python seed.py
Login de teste → Matrícula: 1 | Senha: 123456
"""
from datetime import date
from sqlalchemy import text
from app.db.session import engine, SessionLocal, Base
from app.models.models import Aluno, Disciplina, Desempenho, SituacaoAcademica, Financeiro
from app.services.auth_service import hash_senha


def criar_tabelas():
    print("Criando tabelas...")
    Base.metadata.create_all(bind=engine)
    print("Tabelas OK!")


def limpar_banco(db):
    db.query(Desempenho).delete()
    db.query(SituacaoAcademica).delete()
    db.query(Financeiro).delete()
    db.query(Aluno).delete()
    db.query(Disciplina).delete()
    db.commit()
    # Reseta autoincrement para que Aluno.id comece em 1 novamente
    db.execute(text("ALTER TABLE Aluno AUTO_INCREMENT = 1"))


def popular_banco():
    db = SessionLocal()
    try:
        limpar_banco(db)

        # Disciplinas
        disciplinas = [
            Disciplina(
                codDisciplina="S983",
                nome="Primeiros Socorros",
                professor="Prof. Tatiana Martins",
                horario="M6AB",
                data_prova_av1=date(2026, 3, 10),
                data_prova_av2=date(2026, 5, 22),
                data_prova_av3=date(2026, 6, 25),
                carga_horaria=36,
                tipo_disciplina="Optativa",
                tipo_avaliacao="Unica",
            ),
            Disciplina(
                codDisciplina="S961",
                nome="Histologia",
                professor="Prof. Olivia Ferreira",
                horario="N3CD",
                data_prova_av1=date(2026, 3, 17),
                data_prova_av2=date(2026, 5, 25),
                data_prova_av3=date(2026, 6, 25),
                carga_horaria=36,
                tipo_disciplina="Optativa",
                tipo_avaliacao="Tradicional",
            ),
            Disciplina(
                codDisciplina="S981",
                nome="Epidemiologia",
                professor="Prof. Rafaela Martins",
                horario="T5AB",
                data_prova_av1=date(2026, 3, 21),
                data_prova_av2=date(2026, 5, 16),
                data_prova_av3=date(2026, 6, 20),
                carga_horaria=72,
                tipo_disciplina="Optativa",
                tipo_avaliacao="Unica",
            ),
        ]
        for d in disciplinas:
            db.add(d)
        db.flush()

        # Aluno de teste (matrícula = id autoincrement, será 1 após limpar_banco)
        aluno = Aluno(
            nome="Lucas Silva Gomes",
            CPF="10000000001",
            senha=hash_senha("123456"),
            curso="Medicina",
            semestre_atual="2026.1",
            status_aluno="Ativo",
        )
        db.add(aluno)
        db.flush()

        # Desempenho
        desempenhos = [
            Desempenho(
                codigo_disciplina="S983",
                matricula_aluno=aluno.id,
                nota_av1=2.6,
                nota_av2=3.1,
                nota_av3=9.9,
                frequencia=64.11,
                num_faltas=13,
                semestre_letivo=1,
                situacao="REPROVADO",
            ),
            Desempenho(
                codigo_disciplina="S961",
                matricula_aluno=aluno.id,
                nota_av1=3.3,
                nota_av2=9.0,
                nota_av3=9.6,
                frequencia=97.27,
                num_faltas=1,
                semestre_letivo=1,
                situacao="APROVADO",
            ),
            Desempenho(
                codigo_disciplina="S981",
                matricula_aluno=aluno.id,
                nota_av1=9.9,
                nota_av2=4.7,
                nota_av3=8.0,
                frequencia=66.38,
                num_faltas=24,
                semestre_letivo=1,
                situacao="REPROVADO",
            ),
        ]
        for d in desempenhos:
            db.add(d)

        # Situação acadêmica
        db.add(SituacaoAcademica(
            fk_matricula_aluno=aluno.id,
            carga_horaria_obrigatoria_obtida=851,
            carga_horaria_obrigatoria_exigida=3000,
            carga_horaria_optativa_exigida=200,
            carga_horaria_optativa_obtida=131,
        ))

        # Financeiro
        db.add(Financeiro(
            fk_matricula_aluno=aluno.id,
            mes_referencia="04/2026",
            valor_integral=1467.18,
            valor_desconto=0.0,
            status_pagamento="Pago",
        ))
        db.add(Financeiro(
            fk_matricula_aluno=aluno.id,
            mes_referencia="03/2026",
            valor_integral=1467.18,
            valor_desconto=0.0,
            status_pagamento="Atrasado",
        ))

        db.commit()
        print("✅ Banco populado com sucesso!")
        print(f"   Login de teste → Matrícula: {aluno.id} | Senha: 123456")

    except Exception as e:
        db.rollback()
        print(f"Erro ao popular banco: {e}")
        raise
    finally:
        db.close()


if __name__ == "__main__":
    criar_tabelas()
    popular_banco()
