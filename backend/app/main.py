from fastapi import FastAPI
from fastapi.exceptions import RequestValidationError
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse
from sqlalchemy import text

from .banco import engine
from .config import ORIGENS_PERMITIDAS
from .rotas import auth, conteudos, interacoes, afirmacoes, indicadores, ajuda, profissionais, admin  

app = FastAPI(title="DeLua API", version="1.0.0", description="API do Projeto Integrador DeLua.")

# O front (Vite ou Vercel) fica em outro endereço; o CORS diz quais endereços podem chamar a API.
app.add_middleware(
    CORSMiddleware,
    allow_origins=ORIGENS_PERMITIDAS,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.exception_handler(RequestValidationError)
async def erro_de_validacao(request, exc):
    """Troca a lista de erros do Pydantic por uma frase curta em português."""
    erro = exc.errors()[0]
    campo = str(erro["loc"][-1]) if erro["loc"][-1] != "body" else ""
    if campo == "email":
        mensagem = "E-mail inválido."
    elif erro["type"] == "string_too_short":
        mensagem = f"{campo}: precisa ter pelo menos {erro['ctx']['min_length']} caracteres."
    elif erro["type"] == "string_too_long":
        mensagem = f"{campo}: passou de {erro['ctx']['max_length']} caracteres."
    elif erro["type"] == "missing":
        mensagem = f"{campo}: é obrigatório."
    elif erro["type"] == "value_error":
        mensagem = erro["msg"].removeprefix("Value error, ")
    else:
        mensagem = f"{campo}: valor inválido." if campo else "Dados inválidos."
    return JSONResponse(status_code=422, content={"detail": mensagem})


for modulo in (auth, conteudos, interacoes, afirmacoes, indicadores, ajuda, profissionais, admin): 
    app.include_router(modulo.router) 


@app.get("/api/saude", tags=["Sistema"])
def saude():
    """Responde ok se a API está no ar e enxerga o banco."""
    with engine.connect() as conexao:
        conexao.execute(text("SELECT 1"))
    return {"ok": True}