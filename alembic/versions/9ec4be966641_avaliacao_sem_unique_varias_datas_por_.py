"""avaliacao sem unique (varias datas por prova)

Revision ID: 9ec4be966641
Revises: 5972380d1779
Create Date: 2026-09-17 00:00:42.383691

"""
from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision: str = '9ec4be966641'
down_revision: Union[str, Sequence[str], None] = '5972380d1779'
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    # a FK em nr_matricula usava o indice da constraint unica; cria um indice
    # proprio antes de dropar a unica, senao o MySQL recusa (errno 150)
    op.create_index('ix_avaliacao_nr_matricula', 'avaliacao', ['nr_matricula'])
    bind = op.get_bind()
    if bind.dialect.name == 'sqlite':
        with op.batch_alter_table('avaliacao', schema=None) as batch_op:
            batch_op.drop_constraint('uq_avaliacao', type_='unique')
    else:
        op.drop_constraint('uq_avaliacao', 'avaliacao', type_='unique')


def downgrade() -> None:
    bind = op.get_bind()
    if bind.dialect.name == 'sqlite':
        with op.batch_alter_table('avaliacao', schema=None) as batch_op:
            batch_op.create_unique_constraint('uq_avaliacao', ['nr_matricula', 'cd_disciplina', 'nr_turma', 'tipo_prova', 'nr_sequencia'])
    else:
        op.create_unique_constraint('uq_avaliacao', 'avaliacao', ['nr_matricula', 'cd_disciplina', 'nr_turma', 'tipo_prova', 'nr_sequencia'])
    op.drop_index('ix_avaliacao_nr_matricula', table_name='avaliacao')

