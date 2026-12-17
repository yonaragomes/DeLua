from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from ..banco import get_db
from ..esquemas import FonteEntrada, IndicadorEntrada, ValorEntrada
from ..seguranca import exigir_admin

router = APIRouter(prefix="/api", tags=["Dados sociais"])

# Cada indicador já vem com os dados da fonte (título, instituição, link e ano).
BASE = """SELECT i.id, i.categoria, i.nome, i.unidade,
                 f.titulo AS fonte, f.instituicao, f.url AS fonte_url, f.ano AS fonte_ano
          FROM indicador i JOIN fonte f ON f.id = i.fonte_id"""


def _valores(db: Session, indicador_id: int):
    """Os valores de um indicador, por ano. O DECIMAL do banco vira float para o JSON."""
    linhas = db.execute(
        text("SELECT id, ano, recorte, valor FROM indicador_valor WHERE indicador_id = :id ORDER BY ano, id"),
        {"id": indicador_id},
    ).mappings().all()
    return [{**l, "valor": float(l["valor"])} for l in linhas]


@router.get("/fontes")
def listar_fontes(db: Session = Depends(get_db)):
    """As fontes cadastradas (o admin precisa do id para criar um indicador)."""
    return [dict(l) for l in db.execute(text("SELECT id, titulo, instituicao, url, ano FROM fonte ORDER BY id")).mappings()]

@router.post("/fontes", status_code=201) 
def cadastrar_fonte(dados: FonteEntrada, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):  
    """Cadastra uma fonte (só a equipe). Devolve a fonte com o id, para usar em indicadores e afirmações."""  
    linha = db.execute(  
        text(  
            """INSERT INTO fonte (titulo, instituicao, url, ano)  
               VALUES (:titulo, :instituicao, :url, :ano)
               RETURNING id, titulo, instituicao, url, ano"""  
        ),  
        dados.model_dump(), 
    ).mappings().one()  
    db.commit()  
    return dict(linha)  

@router.get("/indicadores")
def listar(db: Session = Depends(get_db)):
    """Lista os indicadores, com a fonte de cada um."""
    return [dict(l) for l in db.execute(text(BASE + " ORDER BY i.categoria, i.id")).mappings()]


@router.get("/indicadores/{indicador_id}")
def buscar(indicador_id: int, db: Session = Depends(get_db)):
    """Um indicador, com a fonte e os valores por ano."""
    linha = db.execute(text(BASE + " WHERE i.id = :id"), {"id": indicador_id}).mappings().first()
    if linha is None:
        raise HTTPException(status_code=404, detail="Indicador não encontrado.")
    return {**linha, "valores": _valores(db, indicador_id)}


@router.get("/indicadores/{indicador_id}/valores")
def valores(indicador_id: int, db: Session = Depends(get_db)):
    """Só os valores de um indicador."""
    return _valores(db, indicador_id)


@router.post("/indicadores", status_code=201)
def cadastrar(dados: IndicadorEntrada, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    """Cria um indicador. Se a fonte não existir, o banco recusa e respondemos 400."""
    try:
        novo_id = db.execute(
            text(
                """INSERT INTO indicador (fonte_id, categoria, nome, unidade)
                   VALUES (:fonte_id, :categoria, :nome, :unidade) RETURNING id"""
            ),
            dados.model_dump(),
        ).scalar()
        db.commit()
    except IntegrityError:
        db.rollback()
        raise HTTPException(status_code=400, detail="A fonte informada não existe.")
    return buscar(novo_id, db)


@router.put("/indicadores/{indicador_id}")
def editar(indicador_id: int, dados: IndicadorEntrada, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    """Edita um indicador (os valores continuam os mesmos)."""
    try:
        alterou = db.execute(
            text(
                """UPDATE indicador SET fonte_id = :fonte_id, categoria = :categoria,
                          nome = :nome, unidade = :unidade WHERE id = :id"""
            ),
            {**dados.model_dump(), "id": indicador_id},
        ).rowcount
        db.commit()
    except IntegrityError:
        db.rollback()
        raise HTTPException(status_code=400, detail="A fonte informada não existe.")
    if not alterou:
        raise HTTPException(status_code=404, detail="Indicador não encontrado.")
    return buscar(indicador_id, db)


@router.delete("/indicadores/{indicador_id}", status_code=204)
def excluir(indicador_id: int, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    """Apaga os valores primeiro (eles apontam para o indicador) e depois o indicador."""
    db.execute(text("DELETE FROM indicador_valor WHERE indicador_id = :id"), {"id": indicador_id})
    apagou = db.execute(text("DELETE FROM indicador WHERE id = :id"), {"id": indicador_id}).rowcount
    if not apagou:
        db.rollback()
        raise HTTPException(status_code=404, detail="Indicador não encontrado.")
    db.commit()


@router.post("/indicadores/{indicador_id}/valores", status_code=201)
def cadastrar_valor(indicador_id: int, dados: ValorEntrada, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    """Acrescenta um valor (ano, recorte, valor) e devolve a lista atualizada."""
    if db.execute(text("SELECT 1 FROM indicador WHERE id = :id"), {"id": indicador_id}).first() is None:
        raise HTTPException(status_code=404, detail="Indicador não encontrado.")
    db.execute(
        text("INSERT INTO indicador_valor (indicador_id, ano, recorte, valor) VALUES (:i, :ano, :recorte, :valor)"),
        {"i": indicador_id, **dados.model_dump()},
    )
    db.commit()
    return _valores(db, indicador_id)