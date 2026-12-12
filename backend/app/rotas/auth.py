from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from ..banco import get_db
from ..esquemas import CadastroEntrada, LoginEntrada
from ..seguranca import (
    conferir_senha,
    criar_token,
    gerar_hash,
    limitar_tentativas,
    usuario_logado,
)

router = APIRouter(prefix="/api/auth", tags=["Conta"])


def _publico(u: dict) -> dict:
    return {k: u[k] for k in ("id", "nome", "nome_usuario", "email", "perfil")}


@router.post("/cadastro", status_code=201, dependencies=[Depends(limitar_tentativas)])
def cadastro(dados: CadastroEntrada, db: Session = Depends(get_db)):
    """Cria a conta e já devolve o token de login."""
    try:
        linha = db.execute(
            text(
                """INSERT INTO usuario (nome, nome_usuario, email, senha_hash)
                   VALUES (:nome, :nome_usuario, :email, :senha_hash)
                   RETURNING id, nome, nome_usuario, email, perfil"""
            ),
            {
                "nome": dados.nome.strip(),
                "nome_usuario": dados.nome_usuario,
                "email": dados.email.lower(),
                "senha_hash": gerar_hash(dados.senha),
            },
        ).mappings().one()
        db.commit()
    except IntegrityError:
        db.rollback()
        raise HTTPException(status_code=409, detail="Já existe uma conta com esse e-mail ou nome de usuário.")
    usuario = dict(linha)
    return {"token": criar_token(usuario["id"]), "usuario": _publico(usuario)}


@router.post("/login", dependencies=[Depends(limitar_tentativas)])
def login(dados: LoginEntrada, db: Session = Depends(get_db)):
    """Entra com e-mail ou nome de usuário e devolve o token JWT."""
    linha = db.execute(
        text(
            """SELECT id, nome, nome_usuario, email, perfil, senha_hash FROM usuario
               WHERE lower(email) = lower(:ident) OR nome_usuario = :ident"""
        ),
        {"ident": dados.identificador.strip()},
    ).mappings().first()
    # mesma mensagem para conta inexistente e senha errada: não revela quais contas existem
    if linha is None or not conferir_senha(dados.senha, linha["senha_hash"]):
        raise HTTPException(status_code=401, detail="E-mail, usuário ou senha incorretos.")
    usuario = dict(linha)
    return {"token": criar_token(usuario["id"]), "usuario": _publico(usuario)}


@router.get("/eu")
def eu(usuario: dict = Depends(usuario_logado)):
    """Devolve quem está logada."""
    return {"usuario": usuario}


@router.delete("/eu", status_code=204)
def excluir_conta(usuario: dict = Depends(usuario_logado), db: Session = Depends(get_db)):
    """Apaga a própria conta e o que depende dela."""
    if usuario["perfil"] == "admin":
        raise HTTPException(status_code=400, detail="Contas da equipe não são excluídas por aqui.")
    uid = {"id": usuario["id"]}
    db.execute(text("DELETE FROM curtida WHERE usuario_id = :id"), uid)
    db.execute(text("DELETE FROM salvo WHERE usuario_id = :id"), uid)
    db.execute(text("UPDATE resposta_afirmacao SET usuario_id = NULL WHERE usuario_id = :id"), uid)
    db.execute(text("DELETE FROM profissional WHERE usuario_id = :id"), uid)
    db.execute(text("DELETE FROM usuario WHERE id = :id"), uid)
    db.commit()