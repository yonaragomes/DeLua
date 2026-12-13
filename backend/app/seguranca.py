from datetime import datetime, timedelta, timezone

import bcrypt
import jwt
from fastapi import Depends, HTTPException, Request
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlalchemy import text
from sqlalchemy.orm import Session

from .banco import get_db
from .config import JWT_DIAS, JWT_SECRET

bearer = HTTPBearer(auto_error=False)


def gerar_hash(senha: str) -> str:
    return bcrypt.hashpw(senha.encode()[:72], bcrypt.gensalt()).decode()


def conferir_senha(senha: str, hash_guardado: str) -> bool:
    return bcrypt.checkpw(senha.encode()[:72], hash_guardado.encode())

    
def criar_token(usuario_id: int) -> str:
    expira = datetime.now(timezone.utc) + timedelta(days=JWT_DIAS)
    return jwt.encode({"sub": str(usuario_id), "exp": expira}, JWT_SECRET, algorithm="HS256")


def _buscar_usuario(db: Session, credenciais: HTTPAuthorizationCredentials | None):
    if credenciais is None:
        return None
    try:
        dados = jwt.decode(credenciais.credentials, JWT_SECRET, algorithms=["HS256"])
        usuario_id = int(dados["sub"])
    except (jwt.PyJWTError, KeyError, ValueError):
        return None
    linha = db.execute(
        text("SELECT id, nome, nome_usuario, email, perfil FROM usuario WHERE id = :id"),
        {"id": usuario_id},
    ).mappings().first()
    return dict(linha) if linha else None


def usuario_opcional(
    credenciais: HTTPAuthorizationCredentials | None = Depends(bearer),
    db: Session = Depends(get_db),
):
    """Identifica quem está logada, se houver token válido. Sem token, devolve None."""
    return _buscar_usuario(db, credenciais)


def usuario_logado(
    credenciais: HTTPAuthorizationCredentials | None = Depends(bearer),
    db: Session = Depends(get_db),
):
    """Exige token válido. Sem token ou com token inválido, responde 401."""
    usuario = _buscar_usuario(db, credenciais)
    if usuario is None:
        raise HTTPException(
            status_code=401,
            detail="Entre na sua conta para continuar.",
            headers={"WWW-Authenticate": "Bearer"},
        )
    return usuario


def exigir_admin(usuario: dict = Depends(usuario_logado)):
    """Confere o perfil no banco (não no token): quem deixou de ser admin perde o acesso na hora."""
    if usuario["perfil"] != "admin":
        raise HTTPException(status_code=403, detail="Só a equipe do DeLua pode fazer isso.")
    return usuario


# Limite simples de tentativas por endereço (fica na memória: vale para um único processo).
_tentativas: dict[str, list[datetime]] = {}


def limitar_tentativas(request: Request):
    quem = request.client.host if request.client else "desconhecido"
    agora = datetime.now(timezone.utc)
    recentes = [t for t in _tentativas.get(quem, []) if agora - t < timedelta(minutes=15)]
    if len(recentes) >= 20:
        raise HTTPException(status_code=429, detail="Muitas tentativas. Aguarde alguns minutos.")
    recentes.append(agora)
    _tentativas[quem] = recentes