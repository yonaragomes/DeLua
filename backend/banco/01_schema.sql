CREATE TABLE usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    nome_usuario VARCHAR(40) NOT NULL UNIQUE,
    email VARCHAR(160) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    perfil VARCHAR(20) NOT NULL DEFAULT 'usuario' CHECK (perfil IN ('usuario', 'admin')),
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profissional (
    usuario_id INTEGER NOT NULL PRIMARY KEY,
    profissao VARCHAR(60) NOT NULL,
    registro_profissional VARCHAR(40) NOT NULL,
    modalidade VARCHAR(20) NOT NULL,
    disponibilidade VARCHAR(160),
    contato VARCHAR(160) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pendente' CHECK (status IN ('pendente', 'aprovado', 'recusado')),
    validado_por INTEGER,
    validado_em TIMESTAMP,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuario (id),
    FOREIGN KEY (validado_por) REFERENCES usuario (id)
);

CREATE TABLE tema (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE palavra_chave (
    id SERIAL PRIMARY KEY,
    termo VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE fonte (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    instituicao VARCHAR(120),
    url VARCHAR(300),
    ano INTEGER
);

CREATE TABLE conteudo (
    id SERIAL PRIMARY KEY,
    tipo VARCHAR(30) NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT,
    autor VARCHAR(160),
    url_externo VARCHAR(300),
    imagem_url VARCHAR(300),
    ano_publicacao INTEGER,
    destaque BOOLEAN NOT NULL DEFAULT FALSE,
    cadastrado_por INTEGER NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cadastrado_por) REFERENCES usuario (id)
);

CREATE TABLE conteudo_tema (
    conteudo_id INTEGER NOT NULL,
    tema_id INTEGER NOT NULL,
    PRIMARY KEY (conteudo_id, tema_id),
    FOREIGN KEY (conteudo_id) REFERENCES conteudo (id),
    FOREIGN KEY (tema_id) REFERENCES tema (id)
);

CREATE TABLE conteudo_palavra_chave (
    conteudo_id INTEGER NOT NULL,
    palavra_chave_id INTEGER NOT NULL,
    PRIMARY KEY (conteudo_id, palavra_chave_id),
    FOREIGN KEY (conteudo_id) REFERENCES conteudo (id),
    FOREIGN KEY (palavra_chave_id) REFERENCES palavra_chave (id)
);

CREATE TABLE curtida (
    usuario_id INTEGER NOT NULL,
    conteudo_id INTEGER NOT NULL,
    criada_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (usuario_id, conteudo_id),
    FOREIGN KEY (usuario_id) REFERENCES usuario (id),
    FOREIGN KEY (conteudo_id) REFERENCES conteudo (id)
);

CREATE TABLE salvo (
    usuario_id INTEGER NOT NULL,
    conteudo_id INTEGER NOT NULL,
    salvo_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (usuario_id, conteudo_id),
    FOREIGN KEY (usuario_id) REFERENCES usuario (id),
    FOREIGN KEY (conteudo_id) REFERENCES conteudo (id)
);

CREATE TABLE afirmacao (
    id SERIAL PRIMARY KEY,
    tema_id INTEGER NOT NULL,
    enunciado TEXT NOT NULL,
    eh_verdade BOOLEAN NOT NULL,
    explicacao TEXT NOT NULL,
    explicacao_erro TEXT, 
    FOREIGN KEY (tema_id) REFERENCES tema (id)
);

CREATE TABLE afirmacao_fonte (
    afirmacao_id INTEGER NOT NULL,
    fonte_id INTEGER NOT NULL,
    PRIMARY KEY (afirmacao_id, fonte_id),
    FOREIGN KEY (afirmacao_id) REFERENCES afirmacao (id),
    FOREIGN KEY (fonte_id) REFERENCES fonte (id)
);

CREATE TABLE resposta_afirmacao (
    id SERIAL PRIMARY KEY,
    afirmacao_id INTEGER NOT NULL,
    usuario_id INTEGER,
    escolheu_verdade BOOLEAN NOT NULL,
    acertou BOOLEAN NOT NULL,
    respondida_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (afirmacao_id) REFERENCES afirmacao (id),
    FOREIGN KEY (usuario_id) REFERENCES usuario (id)
);

CREATE TABLE indicador (
    id SERIAL PRIMARY KEY,
    fonte_id INTEGER NOT NULL,
    categoria VARCHAR(40) NOT NULL,
    nome VARCHAR(160) NOT NULL,
    unidade VARCHAR(40),
    FOREIGN KEY (fonte_id) REFERENCES fonte (id)
);

CREATE TABLE indicador_valor (
    id SERIAL PRIMARY KEY,
    indicador_id INTEGER NOT NULL,
    ano INTEGER NOT NULL,
    recorte VARCHAR(80),
    valor DECIMAL(14,2) NOT NULL,
    FOREIGN KEY (indicador_id) REFERENCES indicador (id)
);

CREATE TABLE servico_ajuda (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(160) NOT NULL,
    tipo VARCHAR(40),
    telefone VARCHAR(30),
    url VARCHAR(300),
    descricao TEXT
);

CREATE TABLE situacao_ajuda (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(160) NOT NULL,
    orientacao TEXT NOT NULL
);

CREATE TABLE servico_situacao (
    servico_id INTEGER NOT NULL,
    situacao_id INTEGER NOT NULL,
    PRIMARY KEY (servico_id, situacao_id),
    FOREIGN KEY (servico_id) REFERENCES servico_ajuda (id),
    FOREIGN KEY (situacao_id) REFERENCES situacao_ajuda (id)
);