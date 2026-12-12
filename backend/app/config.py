import os

from dotenv import load_dotenv

# lê o .env e carrega os valores;
load_dotenv() 

DATABASE_URL = os.environ["DATABASE_URL"]
JWT_SECRET = os.environ["JWT_SECRET"]
JWT_DIAS = 7

ORIGENS_PERMITIDAS = [
    o.strip()
    for o in os.getenv("ORIGENS_PERMITIDAS", "http://localhost:5173").split(",")
    if o.strip()
]