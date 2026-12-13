from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import text
from sqlalchemy.orm import Session

from ..banco import get_db
from ..seguranca import usuario_logado
from .conteudos import consultar

router = APIRouter(prefix="/api", tags=["Curtidas e salvos"])


def _garantir_conteudo(db: Session, conteudo_id: int):
    if db.execute(text("SELECT 1 FROM conteudo WHERE id = :id"), {"id": conteudo_id}).first() is None:
        raise HTTPException(status_code=404, detail="Conteúdo não encontrado.")


@router.post("/conteudos/{conteudo_id}/curtida", status_code=204)
def curtir(conteudo_id: int, usuario: dict = Depends(usuario_logado), db: Session = Depends(get_db)):
    _garantir_conteudo(db, conteudo_id)
    db.execute(
        text("INSERT INTO curtida (usuario_id, conteudo_id) VALUES (:u, :c) ON CONFLICT DO NOTHING"),
        {"u": usuario["id"], "c": conteudo_id},
    )
    db.commit()


@router.delete("/conteudos/{conteudo_id}/curtida", status_code=204)
def descurtir(conteudo_id: int, usuario: dict = Depends(usuario_logado), db: Session = Depends(get_db)):
    db.execute(
        text("DELETE FROM curtida WHERE usuario_id = :u AND conteudo_id = :c"),
        {"u": usuario["id"], "c": conteudo_id},
    )
    db.commit()


@router.post("/conteudos/{conteudo_id}/salvo", status_code=204)
def salvar(conteudo_id: int, usuario: dict = Depends(usuario_logado), db: Session = Depends(get_db)):
    _garantir_conteudo(db, conteudo_id)
    db.execute(
        text("INSERT INTO salvo (usuario_id, conteudo_id) VALUES (:u, :c) ON CONFLICT DO NOTHING"),
        {"u": usuario["id"], "c": conteudo_id},
    )
    db.commit()


@router.delete("/conteudos/{conteudo_id}/salvo", status_code=204)
def desalvar(conteudo_id: int, usuario: dict = Depends(usuario_logado), db: Session = Depends(get_db)):
    db.execute(
        text("DELETE FROM salvo WHERE usuario_id = :u AND conteudo_id = :c"),
        {"u": usuario["id"], "c": conteudo_id},
    )
    db.commit()


@router.get("/salvos")
def meus_salvos(usuario: dict = Depends(usuario_logado), db: Session = Depends(get_db)):
    """'Meus salvos': os conteúdos que a pessoa guardou."""
    return consultar(db, uid=usuario["id"], salvos_de=usuario["id"])