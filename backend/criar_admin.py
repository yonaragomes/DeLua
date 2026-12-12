"""Uso: python criar_admin.py "Nome" nome_usuario email@exemplo.com SenhaForte123"""
import sys

from sqlalchemy import text

from app.banco import engine
from app.seguranca import gerar_hash

if len(sys.argv) != 5:
    sys.exit('Uso: python criar_admin.py "Nome" nome_usuario email senha')

nome, nome_usuario, email, senha = sys.argv[1:]

if len(senha) < 8:
    sys.exit("A senha precisa ter pelo menos 8 caracteres.")

with engine.begin() as conexao:
    conexao.execute(
        text(
            """INSERT INTO usuario (nome, nome_usuario, email, senha_hash, perfil)
               VALUES (:nome, :nome_usuario, :email, :hash, 'admin')"""
        ),
        {"nome": nome, "nome_usuario": nome_usuario, "email": email.lower(), "hash": gerar_hash(senha)},
    )

print("Conta admin criada:", nome_usuario)