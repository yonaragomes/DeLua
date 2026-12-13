import os

from dotenv import load_dotenv

# lê o .env e carrega os valores;
load_dotenv() 

# pega os dois valores obrigatórios do ambiente (ou do .env) e guarda em constantes
DATABASE_URL = os.environ["DATABASE_URL"]
JWT_SECRET = os.environ["JWT_SECRET"]
JWT_DIAS = 8

# lista de quem pode chamar a API
ORIGENS_PERMITIDAS = [
    o.strip()
    for o in os.getenv("ORIGENS_PERMITIDAS", "http://localhost:5173").split(",")
    if o.strip()
]