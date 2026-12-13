from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from ..banco import get_db
from ..esquemas import ServicoEntrada
from ..seguranca import exigir_admin

router = APIRouter(prefix="/api/ajuda", tags=["Onde buscar ajuda"])

CONSULTA = """
SELECT s.id, s.nome, s.tipo, s.telefone, s.url, s.descricao,
       COALESCE((SELECT array_agg(si.titulo ORDER BY si.titulo)
                 FROM servico_situacao ss JOIN situacao_ajuda si ON si.id = ss.situacao_id
                 WHERE ss.servico_id = s.id), '{}') AS situacoes
FROM servico_ajuda s
WHERE CAST(:sid AS INTEGER) IS NULL OR s.id = :sid
ORDER BY s.tipo, s.nome
"""


def _servicos(db: Session, sid=None):
    return [dict(l) for l in db.execute(text(CONSULTA), {"sid": sid}).mappings()]


def _ligar_situacoes(db: Session, servico_id: int, situacoes: list[int]):
    for situacao_id in dict.fromkeys(situacoes):
        db.execute(
            text("INSERT INTO servico_situacao (servico_id, situacao_id) VALUES (:s, :si)"),
            {"s": servico_id, "si": situacao_id},
        )


@router.get("/servicos")
def listar_servicos(db: Session = Depends(get_db)):
    """Lista os serviços de ajuda, com as situações em que cada um é indicado."""
    return _servicos(db)


@router.get("/servicos/{servico_id}")
def buscar_servico(servico_id: int, db: Session = Depends(get_db)):
    achados = _servicos(db, servico_id)
    if not achados:
        raise HTTPException(status_code=404, detail="Serviço não encontrado.")
    return achados[0]


@router.post("/servicos", status_code=201)
def cadastrar_servico(dados: ServicoEntrada, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    try:
        novo_id = db.execute(
            text(
                """INSERT INTO servico_ajuda (nome, tipo, telefone, url, descricao)
                   VALUES (:nome, :tipo, :telefone, :url, :descricao) RETURNING id"""
            ),
            dados.model_dump(exclude={"situacoes"}),
        ).scalar()
        _ligar_situacoes(db, novo_id, dados.situacoes)
        db.commit()
    except IntegrityError:
        db.rollback()
        raise HTTPException(status_code=400, detail="Uma das situações informadas não existe.")
    return _servicos(db, novo_id)[0]


@router.put("/servicos/{servico_id}")
def editar_servico(servico_id: int, dados: ServicoEntrada, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    try:
        alterou = db.execute(
            text(
                """UPDATE servico_ajuda SET nome = :nome, tipo = :tipo, telefone = :telefone,
                          url = :url, descricao = :descricao WHERE id = :id"""
            ),
            {**dados.model_dump(exclude={"situacoes"}), "id": servico_id},
        ).rowcount
        if alterou:
            db.execute(text("DELETE FROM servico_situacao WHERE servico_id = :id"), {"id": servico_id})
            _ligar_situacoes(db, servico_id, dados.situacoes)
        db.commit()
    except IntegrityError:
        db.rollback()
        raise HTTPException(status_code=400, detail="Uma das situações informadas não existe.")
    if not alterou:
        raise HTTPException(status_code=404, detail="Serviço não encontrado.")
    return _servicos(db, servico_id)[0]


@router.delete("/servicos/{servico_id}", status_code=204)
def excluir_servico(servico_id: int, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    db.execute(text("DELETE FROM servico_situacao WHERE servico_id = :id"), {"id": servico_id})
    apagou = db.execute(text("DELETE FROM servico_ajuda WHERE id = :id"), {"id": servico_id}).rowcount
    if not apagou:
        db.rollback()
        raise HTTPException(status_code=404, detail="Serviço não encontrado.")
    db.commit()


@router.get("/situacoes")
def listar_situacoes(db: Session = Depends(get_db)):
    """Orientações por situação, cada uma com os serviços indicados."""
    linhas = db.execute(
        text(
            """SELECT si.id, si.titulo, si.orientacao,
                      COALESCE((SELECT array_agg(s.nome ORDER BY s.nome)
                                FROM servico_situacao ss JOIN servico_ajuda s ON s.id = ss.servico_id
                                WHERE ss.situacao_id = si.id), '{}') AS servicos
               FROM situacao_ajuda si ORDER BY si.id"""
        )
    ).mappings()
    return [dict(l) for l in linhas]