from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from ..banco import get_db
from ..esquemas import ProfissionalEntrada
from ..seguranca import usuario_logado

router = APIRouter(prefix="/api/profissionais", tags=["Profissionais"])


@router.get("")
def listar_aprovados(db: Session = Depends(get_db)):
    """Lista pública: só quem foi aprovado, e sem o registro profissional."""
    linhas = db.execute(
        text(
            """SELECT u.nome, p.profissao, p.modalidade, p.disponibilidade, p.contato
               FROM profissional p JOIN usuario u ON u.id = p.usuario_id
               WHERE p.status = 'aprovado' ORDER BY u.nome"""
        )
    ).mappings()
    return [dict(l) for l in linhas]


@router.post("", status_code=201)
def cadastrar(dados: ProfissionalEntrada, usuario: dict = Depends(usuario_logado), db: Session = Depends(get_db)):
    """A pessoa logada se cadastra como profissional. O cadastro fica pendente até a equipe aprovar."""
    try:
        db.execute(
            text(
                """INSERT INTO profissional (usuario_id, profissao, registro_profissional,
                                             modalidade, disponibilidade, contato)
                   VALUES (:uid, :profissao, :registro_profissional, :modalidade, :disponibilidade, :contato)"""
            ),
            {"uid": usuario["id"], **dados.model_dump()},
        )
        db.commit()
    except IntegrityError:
        db.rollback()
        raise HTTPException(status_code=409, detail="Você já enviou um cadastro de profissional.")
    return {"status": "pendente"}