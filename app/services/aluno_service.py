from sqlalchemy.orm import Session
from fastapi import HTTPException, status

from app.models.models import Aluno, Nota, Disciplina


def get_aluno_by_usuario_id(db: Session, usuario_id: int) -> Aluno:
    aluno = db.query(Aluno).filter(Aluno.usuario_id == usuario_id).first()
    if not aluno:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Aluno não encontrado",
        )
    return aluno


def get_perfil(db: Session, usuario_id: int) -> Aluno:
    return get_aluno_by_usuario_id(db, usuario_id)


def get_notas(db: Session, usuario_id: int) -> list:
    aluno = get_aluno_by_usuario_id(db, usuario_id)
    return db.query(Nota).filter(Nota.aluno_id == aluno.id).all()


def get_disciplinas(db: Session, usuario_id: int) -> list:
    aluno = get_aluno_by_usuario_id(db, usuario_id)
    notas = db.query(Nota).filter(Nota.aluno_id == aluno.id).all()
    return [n.disciplina for n in notas]


def get_horarios(db: Session, usuario_id: int) -> list:
    """
    Retorna as disciplinas do aluno formatadas como horários.
    Estrutura pode ser expandida conforme modelo de horários do João.
    """
    aluno = get_aluno_by_usuario_id(db, usuario_id)
    notas = db.query(Nota).filter(
        Nota.aluno_id == aluno.id,
        Nota.situacao == "cursando"
    ).all()

    horarios = []
    for nota in notas:
        horarios.append({
            "disciplina": nota.disciplina.nome,
            "codigo": nota.disciplina.codigo,
            "professor": nota.disciplina.professor,
            "carga_horaria": nota.disciplina.carga_horaria,
        })
    return horarios
