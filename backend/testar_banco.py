from sqlalchemy import text

from app.banco import engine

with engine.connect() as conexao:
    total = conexao.execute(
        text("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public'")
    ).scalar()

print("Tabelas encontradas:", total)