from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import text
from sqlalchemy.orm import Session

from ..banco import get_db
from ..esquemas import RespostaEntrada
from ..seguranca import usuario_opcional

router = APIRouter(prefix="/api/afirmacoes", tags=["Mito ou Verdade"])


@router.get("/sorteada")
def sorteada(db: Session = Depends(get_db)):
    """Uma afirmação ao acaso, sem o gabarito."""
    linha = db.execute(
        text(
            """SELECT a.id, t.nome AS tema, a.enunciado
               FROM afirmacao a JOIN tema t ON t.id = a.tema_id
               ORDER BY random() LIMIT 1"""
        )
    ).mappings().first()
    if linha is None:
        raise HTTPException(status_code=404, detail="Ainda não há afirmações cadastradas.")
    return dict(linha)


@router.post("/{afirmacao_id}/resposta")
def responder(
    afirmacao_id: int,
    dados: RespostaEntrada,
    usuario: dict | None = Depends(usuario_opcional),
    db: Session = Depends(get_db),
):
    """Registra a escolha e devolve se acertou, a explicação e as fontes."""
    a = db.execute(
        text("SELECT eh_verdade, explicacao, explicacao_erro FROM afirmacao WHERE id = :id"),  
        {"id": afirmacao_id},
    ).mappings().first()
    if a is None:
        raise HTTPException(status_code=404, detail="Afirmação não encontrada.")

    acertou = dados.escolheu_verdade == a["eh_verdade"]
    db.execute(
        text(
            """INSERT INTO resposta_afirmacao (afirmacao_id, usuario_id, escolheu_verdade, acertou)
               VALUES (:a, :u, :e, :ok)"""
        ),
        {
            "a": afirmacao_id,
            "u": usuario["id"] if usuario else None,
            "e": dados.escolheu_verdade,
            "ok": acertou,
        },
    )
    db.commit()

    fontes = db.execute(
        text(
            """SELECT f.titulo, f.instituicao, f.url, f.ano
               FROM afirmacao_fonte af JOIN fonte f ON f.id = af.fonte_id
               WHERE af.afirmacao_id = :id ORDER BY f.id"""
        ),
        {"id": afirmacao_id},
    ).mappings().all()

    return {
        "acertou": acertou,
        "eh_verdade": a["eh_verdade"],
        "explicacao": a["explicacao"] if acertou else (a["explicacao_erro"] or a["explicacao"]), 
        "fontes": [dict(f) for f in fontes],
    }