from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy import text
from sqlalchemy.orm import Session

from ..banco import get_db
from ..esquemas import ConteudoEntrada
from ..seguranca import exigir_admin, usuario_opcional

router = APIRouter(prefix="/api/conteudos", tags=["Conteúdos (Biblioteca)"])

CONSULTA = """
SELECT c.id, c.tipo, c.titulo, c.descricao, c.autor, c.url_externo, c.ano_publicacao,
       c.imagem_url, c.destaque, c.criado_em, 
       COALESCE((SELECT array_agg(t.nome ORDER BY t.nome)
                 FROM conteudo_tema ct JOIN tema t ON t.id = ct.tema_id
                 WHERE ct.conteudo_id = c.id), '{}') AS temas,
       (SELECT COUNT(*) FROM curtida cu WHERE cu.conteudo_id = c.id) AS curtidas,
       EXISTS (SELECT 1 FROM curtida cu WHERE cu.conteudo_id = c.id AND cu.usuario_id = :uid) AS curtiu,
       EXISTS (SELECT 1 FROM salvo s WHERE s.conteudo_id = c.id AND s.usuario_id = :uid) AS salvou
FROM conteudo c
WHERE (CAST(:cid AS INTEGER) IS NULL OR c.id = :cid)
  AND (CAST(:tipo AS TEXT) IS NULL OR c.tipo = :tipo)
  AND (CAST(:tema AS TEXT) IS NULL OR EXISTS (
        SELECT 1 FROM conteudo_tema ct JOIN tema t ON t.id = ct.tema_id
        WHERE ct.conteudo_id = c.id AND t.nome = :tema))
  AND (CAST(:padrao AS TEXT) IS NULL
       OR c.titulo ILIKE :padrao OR c.descricao ILIKE :padrao OR c.autor ILIKE :padrao
       OR EXISTS (SELECT 1 FROM conteudo_palavra_chave cp
                  JOIN palavra_chave p ON p.id = cp.palavra_chave_id
                  WHERE cp.conteudo_id = c.id AND p.termo ILIKE :padrao))
  AND (CAST(:salvos_de AS INTEGER) IS NULL OR EXISTS (
        SELECT 1 FROM salvo sv WHERE sv.conteudo_id = c.id AND sv.usuario_id = :salvos_de))
ORDER BY c.destaque DESC, c.criado_em DESC, c.id DESC
"""


def consultar(db, uid=None, cid=None, tipo=None, tema=None, busca=None, salvos_de=None):
    """Lista conteúdos com temas, total de curtidas e as marcas da pessoa logada."""
    padrao = None
    if busca:
        escapado = busca.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_")
        padrao = f"%{escapado}%"
    linhas = db.execute(
        text(CONSULTA),
        {"uid": uid, "cid": cid, "tipo": tipo, "tema": tema, "padrao": padrao, "salvos_de": salvos_de},
    ).mappings().all()
    return [dict(l) for l in linhas]


def _ligar_termos(db, conteudo_id: int, dados: ConteudoEntrada):
    for nome in dict.fromkeys(dados.temas):
        tema_id = db.execute(text("SELECT id FROM tema WHERE nome = :n"), {"n": nome}).scalar()
        if tema_id is None:
            raise HTTPException(status_code=400, detail=f"O tema '{nome}' não existe.")
        db.execute(
            text("INSERT INTO conteudo_tema (conteudo_id, tema_id) VALUES (:c, :t)"),
            {"c": conteudo_id, "t": tema_id},
        )
    for termo in dict.fromkeys(p.strip().lower() for p in dados.palavras_chave if p.strip()):
        palavra_id = db.execute(
            text(
                """INSERT INTO palavra_chave (termo) VALUES (:t)
                   ON CONFLICT (termo) DO UPDATE SET termo = EXCLUDED.termo RETURNING id"""
            ),
            {"t": termo},
        ).scalar()
        db.execute(
            text("INSERT INTO conteudo_palavra_chave (conteudo_id, palavra_chave_id) VALUES (:c, :p)"),
            {"c": conteudo_id, "p": palavra_id},
        )


@router.get("")
def listar(
    busca: str | None = Query(default=None, max_length=100),
    tipo: str | None = None,
    tema: str | None = None,
    usuario: dict | None = Depends(usuario_opcional),
    db: Session = Depends(get_db),
):
    """Lista a Biblioteca. A busca olha título, descrição, autor e palavras-chave."""
    # o front pode mandar filtros vazios (tipo=''): tratamos como 'sem filtro'
    return consultar(
        db,
        uid=usuario["id"] if usuario else None,
        tipo=tipo or None,
        tema=tema or None,
        busca=busca,
    )


@router.get("/{conteudo_id}")
def buscar(conteudo_id: int, usuario: dict | None = Depends(usuario_opcional), db: Session = Depends(get_db)):
    achados = consultar(db, uid=usuario["id"] if usuario else None, cid=conteudo_id)
    if not achados:
        raise HTTPException(status_code=404, detail="Conteúdo não encontrado.")
    return achados[0]


@router.post("", status_code=201)
def cadastrar(dados: ConteudoEntrada, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    try:
        novo_id = db.execute(
            text(
                """INSERT INTO conteudo (tipo, titulo, descricao, autor, url_externo, imagem_url,
                                         ano_publicacao, destaque, cadastrado_por)
                   VALUES (:tipo, :titulo, :descricao, :autor, :url_externo, :imagem_url,
                           :ano_publicacao, :destaque, :admin)
                   RETURNING id"""
            ),
            {**dados.model_dump(exclude={"temas", "palavras_chave"}), "admin": admin["id"]},
        ).scalar()
        _ligar_termos(db, novo_id, dados)
        db.commit()
    except Exception:
        db.rollback()
        raise
    return consultar(db, cid=novo_id)[0]


@router.put("/{conteudo_id}")
def editar(conteudo_id: int, dados: ConteudoEntrada, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    try:
        alterou = db.execute(
            text(
                """UPDATE conteudo SET tipo = :tipo, titulo = :titulo, descricao = :descricao,
                                       autor = :autor, url_externo = :url_externo, imagem_url = :imagem_url,
                                       ano_publicacao = :ano_publicacao, destaque = :destaque
                   WHERE id = :id"""
            ),
            {**dados.model_dump(exclude={"temas", "palavras_chave"}), "id": conteudo_id},
        ).rowcount
        if not alterou:
            raise HTTPException(status_code=404, detail="Conteúdo não encontrado.")
        db.execute(text("DELETE FROM conteudo_tema WHERE conteudo_id = :id"), {"id": conteudo_id})
        db.execute(text("DELETE FROM conteudo_palavra_chave WHERE conteudo_id = :id"), {"id": conteudo_id})
        _ligar_termos(db, conteudo_id, dados)
        db.commit()
    except Exception:
        db.rollback()
        raise
    return consultar(db, cid=conteudo_id)[0]


@router.delete("/{conteudo_id}", status_code=204)
def excluir(conteudo_id: int, admin: dict = Depends(exigir_admin), db: Session = Depends(get_db)):
    p = {"id": conteudo_id}
    for tabela in ("curtida", "salvo", "conteudo_tema", "conteudo_palavra_chave"):
        db.execute(text(f"DELETE FROM {tabela} WHERE conteudo_id = :id"), p)
    apagou = db.execute(text("DELETE FROM conteudo WHERE id = :id"), p).rowcount
    if not apagou:
        db.rollback()
        raise HTTPException(status_code=404, detail="Conteúdo não encontrado.")
    db.commit()