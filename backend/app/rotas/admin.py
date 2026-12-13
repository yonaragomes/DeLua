from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import text
from sqlalchemy.orm import Session

from ..banco import get_db
from ..esquemas import DecisaoEntrada
from ..seguranca import exigir_admin

router = APIRouter(prefix="/api/admin", tags=["Administração"])


@router.get("/profissionais")
def pendentes(status: str = "pendente", admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    """Cadastros de profissionais para a equipe conferir (inclui o registro profissional)."""
    linhas = db.execute(
        text(
            """SELECT p.usuario_id, u.nome, u.email, p.profissao, p.registro_profissional,
                      p.modalidade, p.disponibilidade, p.contato, p.status, p.criado_em
               FROM profissional p JOIN usuario u ON u.id = p.usuario_id
               WHERE p.status = :status ORDER BY p.criado_em"""
        ),
        {"status": status},
    ).mappings()
    return [dict(l) for l in linhas]


@router.patch("/profissionais/{usuario_id}")
def decidir(usuario_id: int, dados: DecisaoEntrada, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    """Aprova ou recusa, registrando quem decidiu e quando."""
    alterou = db.execute(
        text(
            """UPDATE profissional SET status = :status, validado_por = :admin, validado_em = CURRENT_TIMESTAMP
               WHERE usuario_id = :id"""
        ),
        {"status": dados.status, "admin": admin["id"], "id": usuario_id},
    ).rowcount
    if not alterou:
        db.rollback()
        raise HTTPException(status_code=404, detail="Cadastro de profissional não encontrado.")
    db.commit()
    return {"usuario_id": usuario_id, "status": dados.status}