from typing import Literal

from pydantic import BaseModel, EmailStr, Field, model_validator


class CadastroEntrada(BaseModel):
    nome: str = Field(min_length=2, max_length=120)
    nome_usuario: str = Field(min_length=3, max_length=40, pattern=r"^[A-Za-z0-9_.]+$")
    email: EmailStr
    senha: str = Field(min_length=8, max_length=72)
    confirmacao: str

    @model_validator(mode="after")
    def confirmar_senha(self):
        if self.senha != self.confirmacao:
            raise ValueError("A confirmação não é igual à senha.")
        return self


class LoginEntrada(BaseModel):
    identificador: str = Field(min_length=1, max_length=160)
    senha: str = Field(min_length=1, max_length=72)


class ConteudoEntrada(BaseModel):
    tipo: Literal["artigo", "livro", "video"]
    titulo: str = Field(min_length=1, max_length=200)
    descricao: str | None = None
    autor: str | None = Field(default=None, max_length=160)
    url_externo: str | None = Field(default=None, max_length=300)
    imagem_url: str | None = Field(default=None, max_length=300)  
    ano_publicacao: int | None = None
    destaque: bool = False
    temas: list[str] = []
    palavras_chave: list[str] = []


class RespostaEntrada(BaseModel):
    escolheu_verdade: bool


class IndicadorEntrada(BaseModel):  
    fonte_id: int  
    categoria: str = Field(min_length=1, max_length=40)  
    nome: str = Field(min_length=1, max_length=160)  
    unidade: str | None = Field(default=None, max_length=40)  


class ValorEntrada(BaseModel): 
    ano: int  
    recorte: str | None = Field(default=None, max_length=80)  
    valor: float  

class FonteEntrada(BaseModel):  
    titulo: str = Field(min_length=1, max_length=200) 
    instituicao: str | None = Field(default=None, max_length=120)  
    url: str | None = Field(default=None, max_length=300)
    ano: int | None = None  

class ServicoEntrada(BaseModel):
    nome: str = Field(min_length=1, max_length=160)
    tipo: str | None = Field(default=None, max_length=40)
    telefone: str | None = Field(default=None, max_length=30)
    url: str | None = Field(default=None, max_length=300)
    descricao: str | None = None
    situacoes: list[int] = []


class ProfissionalEntrada(BaseModel):
    profissao: str = Field(min_length=2, max_length=60)
    registro_profissional: str = Field(min_length=2, max_length=40)
    modalidade: str = Field(min_length=2, max_length=20)
    disponibilidade: str | None = Field(default=None, max_length=160)
    contato: str = Field(min_length=3, max_length=160)


class DecisaoEntrada(BaseModel):  
    status: Literal["aprovado", "recusado"]  