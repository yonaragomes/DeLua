INSERT INTO tema (nome) VALUES
    ('raça'), ('classe'), ('gênero'), ('geração'), ('comportamento'), ('relacionamento');

INSERT INTO conteudo (tipo, titulo, descricao, autor, destaque, cadastrado_por)
SELECT 'artigo', 'Artigo de exemplo', 'Texto de exemplo para testar a Biblioteca.', 'Autora de exemplo', TRUE, id
FROM usuario WHERE nome_usuario = 'admin';

INSERT INTO conteudo_tema (conteudo_id, tema_id)
SELECT c.id, t.id FROM conteudo c, tema t
WHERE c.titulo = 'Artigo de exemplo' AND t.nome = 'gênero';

INSERT INTO fonte (titulo, instituicao, ano) VALUES ('Fonte de exemplo', 'Instituição de exemplo', 2024);

INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao)
SELECT id, 'Afirmação de exemplo para testar o Mito ou Verdade?', TRUE,
       'Explicação de exemplo. Trocar por texto revisado, com fonte.'
FROM tema WHERE nome = 'gênero';

INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado LIKE 'Afirmação de exemplo%' AND f.titulo = 'Fonte de exemplo';

INSERT INTO servico_ajuda (nome, tipo, telefone) VALUES
    ('Central de Atendimento à Mulher', 'emergencia', '180'),
    ('Polícia Militar', 'emergencia', '190'),
    ('SAMU', 'emergencia', '192'),
    ('Disque Direitos Humanos', 'emergencia', '100'),
    ('CVV, apoio emocional', 'emergencia', '188');