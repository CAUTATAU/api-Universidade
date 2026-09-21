"""tabela disciplina_concluida (concluidas do fluxograma, inclui aproveitamento)

Revision ID: b7e2f4a91c3d
Revises: 9ec4be966641
Create Date: 2026-09-21 20:40:00.000000

"""
from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision: str = 'b7e2f4a91c3d'
down_revision: Union[str, Sequence[str], None] = '9ec4be966641'
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    """Upgrade schema."""
    op.create_table('disciplina_concluida',
    sa.Column('id', sa.Integer(), autoincrement=True, nullable=False),
    sa.Column('nr_matricula', sa.Integer(), nullable=False),
    sa.Column('cd_disciplina', sa.String(length=10), nullable=False),
    sa.Column('aproveitada', sa.Boolean(), nullable=True),
    sa.ForeignKeyConstraint(['cd_disciplina'], ['disciplina.cd_disciplina'], ),
    sa.ForeignKeyConstraint(['nr_matricula'], ['aluno.nr_matricula'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('nr_matricula', 'cd_disciplina', name='uq_disciplina_concluida')
    )


def downgrade() -> None:
    """Downgrade schema."""
    op.drop_table('disciplina_concluida')
