"""Cadastra na Biblioteca todos os conteúdos de um arquivo JSON, usando a API.

Uso (dentro de backend, com o .venv ativo e a API no ar):
    python cadastrar_conteudos.py banco/03_conteudos.json
    python cadastrar_conteudos.py banco/03_conteudos.json https://NOME.onrender.com

O script pede o usuário e a senha da conta admin. Conteúdos com um título
que já existe na Biblioteca são pulados, então dá para rodar de novo sem duplicar.
"""
import getpass
import json
import sys
import urllib.error
import urllib.request


def pedir(metodo, url, corpo=None, token=None):
    """Faz um pedido à API e devolve (código, resposta em JSON)."""
    dados = json.dumps(corpo).encode() if corpo is not None else None
    pedido = urllib.request.Request(url, data=dados, method=metodo)
    pedido.add_header("Content-Type", "application/json")
    if token:
        pedido.add_header("Authorization", f"Bearer {token}")
    try:
        with urllib.request.urlopen(pedido, timeout=90) as resposta:
            return resposta.status, json.loads(resposta.read() or "null")
    except urllib.error.HTTPError as erro:
        return erro.code, json.loads(erro.read() or "null")


if len(sys.argv) not in (2, 3):
    sys.exit("Uso: python cadastrar_conteudos.py ARQUIVO.json [ENDERECO_DA_API]")

arquivo = sys.argv[1]
api = sys.argv[2].rstrip("/") if len(sys.argv) == 3 else "http://localhost:8000"

with open(arquivo, encoding="utf-8") as f:
    conteudos = json.load(f)

print(f"API: {api}")
print(f"Conteúdos no arquivo: {len(conteudos)}")

usuario = input("Usuário admin: ")
senha = getpass.getpass("Senha (não aparece enquanto digita): ")

codigo, resposta = pedir("POST", f"{api}/api/auth/login", {"identificador": usuario, "senha": senha})
if codigo != 200:
    sys.exit(f"Não consegui entrar ({codigo}): {resposta}")
token = resposta["token"]
if resposta["usuario"]["perfil"] != "admin":
    sys.exit("Essa conta não é admin.")

# títulos que já estão na Biblioteca, para não cadastrar duas vezes
_, existentes = pedir("GET", f"{api}/api/conteudos")
titulos_existentes = {c["titulo"] for c in existentes}

criados, pulados, falhas = 0, 0, []
for numero, conteudo in enumerate(conteudos, start=1):
    titulo = conteudo.get("titulo", "(sem título)")
    if titulo in titulos_existentes:
        print(f"{numero:>3}. já existe, pulei: {titulo}")
        pulados += 1
        continue
    codigo, resposta = pedir("POST", f"{api}/api/conteudos", conteudo, token)
    if codigo == 201:
        print(f"{numero:>3}. ok (id {resposta['id']}): {titulo}")
        criados += 1
    else:
        detalhe = resposta.get("detail") if isinstance(resposta, dict) else resposta
        print(f"{numero:>3}. ERRO {codigo}: {titulo} -> {detalhe}")
        falhas.append(numero)

print()
print(f"Criados: {criados} | Já existiam: {pulados} | Com erro: {len(falhas)}")
if falhas:
    print("Números com erro:", falhas)