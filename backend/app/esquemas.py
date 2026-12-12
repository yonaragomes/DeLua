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