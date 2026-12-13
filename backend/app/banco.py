from sqlalchemy import create_engine
from sqlalchemy.orm import Session

from .config import DATABASE_URL

# O Render entrega a URL começando com "postgres://"; o SQLAlchemy quer "postgresql+psycopg2://".
url = DATABASE_URL
if url.startswith("postgres://"):
    url = url.replace("postgres://", "postgresql+psycopg2://", 1)

# é a ligação com o banco, criada uma vez só
engine = create_engine(url, pool_pre_ping=True)


def get_db():
    """Abre uma sessão por pedido e a fecha no fim."""
    with Session(engine) as db:
        yield db