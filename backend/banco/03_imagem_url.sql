
BEGIN;


CREATE TEMP TABLE delua_imagens (
    card INTEGER PRIMARY KEY,
    titulo TEXT NOT NULL,
    variantes TEXT[] NOT NULL,
    imagem_url TEXT NOT NULL
) ON COMMIT DROP;

INSERT INTO delua_imagens (card, titulo, variantes, imagem_url) VALUES
    (1, 'Gênero: uma categoria útil de análise histórica', ARRAY['Gênero: uma categoria útil de análise histórica', 'Uma categoria útil de análise histórica'], 'https://images.ajkerpatrika.com/original_images/ld_yCfauij.jpg'),
    (2, 'O que é lugar de fala?', ARRAY['O que é lugar de fala?', 'O que é Lugar de fala?'], 'https://photos.enjoei.com.br/livro-o-que-e-lugar-de-fala-djamila-ribeiro/1200xN/czM6Ly9waG90b3MuZW5qb2VpLmNvbS5ici9wcm9kdWN0cy81ODc5NzA1LzA0ZTAzYWViM2RkMzU3Y2EyMzJmNzAwZDA4ZjhiNjk3LmpwZw'),
    (3, 'Mulheres, raça e classe', ARRAY['Mulheres, raça e classe'], 'https://is1-ssl.mzstatic.com/image/thumb/Publication117/v4/ed/eb/fe/edebfe2c-05a7-fe0c-9095-00d5b1e8d50e/1016510271.jpg/1200x900wz.jpg'),
    (4, 'Por um feminismo afro-latino-americano', ARRAY['Por um feminismo afro-latino-americano'], 'https://down-br.img.susercontent.com/file/sg-11134201-7rcdu-m69s6tf8cps022'),
    (5, 'Quarto de despejo: diário de uma favelada', ARRAY['Quarto de despejo: diário de uma favelada', 'Quarto de despejo'], 'https://livrariascuritiba.vteximg.com.br/arquivos/ids/2104864-1000-1000/LV375184.jpg?v=638727077518600000'),
    (6, 'Tudo sobre o amor: novas perspectivas', ARRAY['Tudo sobre o amor: novas perspectivas'], 'https://livrariascuritiba.vteximg.com.br/arquivos/ids/2121463-525-525/lv480412_1.jpg?v=638187384400530000'),
    (7, 'Olhos d’água', ARRAY['Olhos d’água'], 'https://images.tcdn.com.br/img/img_prod/1042630/olhos_d_agua_178090_1_16d6ff265dc1ea5f01cc376f4d97f00f.jpg'),
    (8, 'Gênero, patriarcado, violência', ARRAY['Gênero, patriarcado, violência'], 'https://martinsfontespaulista.vteximg.com.br/arquivos/ids/162425-1000-1000/794222_ampliada.jpg?v=637263522511530000'),
    (9, 'O feminismo é para todo mundo: políticas arrebatadoras', ARRAY['O feminismo é para todo mundo: políticas arrebatadoras'], 'https://livrariascuritiba.vteximg.com.br/arquivos/ids/1847425-1000-1000/LV439049.jpg?v=638503732929800000'),
    (10, 'Empoderamento', ARRAY['Empoderamento'], 'https://down-br.img.susercontent.com/file/br-11134207-7qukw-lfbxa5mbtr8e0a'),
    (11, 'Pequeno manual antirracista', ARRAY['Pequeno manual antirracista'], 'https://images.tcdn.com.br/img/img_prod/1073155/pequeno_manual_antirracista_10785_1_9513bbad92c289658022cd0575a342fe.jpg'),
    (12, 'Para educar crianças feministas', ARRAY['Para educar crianças feministas'], 'https://cdn.awsli.com.br/800x800/1423/1423450/produto/7526309311242c018d.jpg'),
    (13, 'Sejamos todos feministas', ARRAY['Sejamos todos feministas'], 'https://martinsfontespaulista.vteximg.com.br/arquivos/ids/1445230-1000-1000/748334.jpg?v=638281964058830000'),
    (14, 'E eu não sou uma mulher?', ARRAY['E eu não sou uma mulher?'], 'https://martinsfontespaulista.vteximg.com.br/arquivos/ids/219162-1000-1000/893507_ampliada.jpg?v=637299921176500000'),
    (15, 'Na minha pele', ARRAY['Na minha pele'], 'https://agenciamural.org.br/wp-content/uploads/2018/04/naminhapele.jpeg'),
    (16, 'O papel das relações raciais no mercado de trabalho brasileiro', ARRAY['O papel das relações raciais no mercado de trabalho brasileiro'], 'https://npca-world-view.shorthandstories.com/guide-to-graduate-schools/assets/Pe7ja0C8IS/interviews-1024x1024.jpg'),
    (17, 'Desigualdades no mercado de trabalho brasileiro', ARRAY['Desigualdades no mercado de trabalho brasileiro'], 'https://cdni.iconscout.com/illustration/premium/thumb/mujeres-en-diversas-profesiones-illustration-svg-download-png-13534745.png'),
    (18, 'Movimento feminista negro, ação coletiva e incidência em políticas públicas', ARRAY['Movimento feminista negro, ação coletiva e incidência em políticas públicas', 'Movimento feminista negro, ação coletiva e incidência em políticas'], 'https://spbancarios.com.br/sites/default/files/styles/juicebox_medium/public/galerias/2015-11/10825_marcha_mulheres_negras1_marcello_casal_jr_abr_6_grande.jpg?itok=LSZHi0NS'),
    (19, 'O que tem de novo nas novas formas de trabalho?', ARRAY['O que tem de novo nas novas formas de trabalho?'], 'https://wherewomenwork.s3-eu-west-1.amazonaws.com/insight/WhichCompany-822395.png'),
    (20, 'Trabalho invisível, sobrecarga real', ARRAY['Trabalho invisível, sobrecarga real'], 'https://pbs.twimg.com/media/F-QybtYXgAABF_Y.jpg'),
    (21, 'Precisamos falar com os homens?', ARRAY['Precisamos falar com os homens?'], 'https://i.ytimg.com/vi/jyKxmACaS5Q/hqdefault.jpg'),
    (22, 'Igualdade de gênero', ARRAY['Igualdade de gênero'], 'https://i.ytimg.com/vi/ZCGLC-vziRc/hqdefault.jpg'),
    (23, 'O perigo de uma história única', ARRAY['O perigo de uma história única'], 'https://i.ytimg.com/vi/D9Ihs241zeg/hqdefault.jpg'),
    (24, 'Racismo, sexismo e desigualdade no Brasil', ARRAY['Racismo, sexismo e desigualdade no Brasil'], 'https://down-br.img.susercontent.com/file/f2fb4b03eb750e1e20bafe2212d221d6'),
    (25, 'Quem tem medo do feminismo negro?', ARRAY['Quem tem medo do feminismo negro?'], 'https://amancheia.com.br/43545-large_default/quem-tem-medo-do-feminismo-negro-djamila-ribeiro.jpg'),
    (26, 'Meu crespo é de rainha', ARRAY['Meu crespo é de rainha'], 'https://livrariascuritiba.vteximg.com.br/arquivos/ids/1649852-1000-1000/LV427951.jpg?v=638997346049130000'),
    (27, 'Eu sou Malala', ARRAY['Eu sou Malala'], 'https://static.wixstatic.com/media/62fbbf_854f9f099d0741c5a432aed4f067faa6~mv2.jpg/v1/fit/w_500%2Ch_500%2Cq_90/file.jpg'),
    (28, 'Gênero, raça, classe: opressões cruzadas e convergências na reprodução das desigualdades', ARRAY['Gênero, raça, classe: opressões cruzadas e convergências na reprodução das desigualdades', 'Gênero, raça, classe: opressões cruzadas e convergências na'], 'https://blob.lacaderadeeva.com/images/2024/11/13/mujeres-afromexicanas.png'),
    (29, 'Ativismo feminista negro no Brasil', ARRAY['Ativismo feminista negro no Brasil'], 'https://sintunesp.org.br/images/060326.jpg'),
    (30, 'Informação e interseccionalidade na Biblioteconomia', ARRAY['Informação e interseccionalidade na Biblioteconomia'], 'https://images.squarespace-cdn.com/content/v1/57f574f3d1758ed0dea9b165/0cbf0224-7a7f-4650-a590-38af526fe364/stylist%2Billustration%2Bsquare.jpg'),
    (31, 'Mulheres negras: um retrato da discriminação racial no Brasil', ARRAY['Mulheres negras: um retrato da discriminação racial no Brasil'], 'https://static.portaldaindustria.com.br/portaldaindustria/noticias/media/imagem_plugin/shutterstock_q1zQcfG.jpg'),
    (32, 'Projeto As Simoas: ancestralidade é o hoje', ARRAY['Projeto As Simoas: ancestralidade é o hoje'], 'https://i.ytimg.com/vi/Nnr9APRZe4A/hqdefault.jpg'),
    (33, 'Relatos de mulheres negras sobre o mercado de trabalho', ARRAY['Relatos de mulheres negras sobre o mercado de trabalho'], 'https://i.ytimg.com/vi/hGNNcrQQJHk/hqdefault.jpg'),
    (34, 'A categoria político-cultural de amefricanidade', ARRAY['A categoria político-cultural de amefricanidade'], 'https://nova-escola-producao.s3.amazonaws.com/Tqnr35cmzjVExy2yHA76zBZq8b6T5q7RqGPvfqP5jQCpsvJu6ruTbecdgK7m/ce21dez20-pensadoresnegros-yarasantos-c5-texto.jpg'),
    (35, 'O movimento negro educador', ARRAY['O movimento negro educador'], 'https://martinsfontespaulista.vteximg.com.br/arquivos/ids/1431562-1000-1000/827978.jpg?v=638398181085030000'),
    (36, 'A mulher na sociedade de classes: mito e realidade', ARRAY['A mulher na sociedade de classes: mito e realidade', 'A mulher na sociedade de classes'], 'https://http2.mlstatic.com/D_Q_NP_686102-MLA99475858122_112025-O.webp'),
    (37, 'Um teto todo seu', ARRAY['Um teto todo seu'], 'https://martinsfontespaulista.vteximg.com.br/arquivos/ids/1646719-1000-1000/1107167.jpg?v=638575275148570000'),
    (38, 'O segundo sexo', ARRAY['O segundo sexo'], 'https://s2-glamour.glbimg.com/avGTWuZDD8Z76qc2Vu_D9_1iS4Q%3D/0x0%3A607x869/1000x0/smart/filters%3Astrip_icc%28%29/i.s3.glbimg.com/v1/AUTH_ba3db981e6d14e54bb84be31c923b00c/internal_photos/bs/2021/R/x/XUoBY4TgKe69BamXV4Pw/2018-01-15-osegundo.jpg'),
    (39, 'Feminismo em comum: para todas, todes e todos', ARRAY['Feminismo em comum: para todas, todes e todos', 'Feminismo em comum'], 'https://http2.mlstatic.com/D_Q_NP_2X_895415-MLU50709755470_072022-P.webp'),
    (40, 'Calibã e a bruxa: mulheres, corpo e acumulação primitiva', ARRAY['Calibã e a bruxa: mulheres, corpo e acumulação primitiva', 'Calibã e a bruxa'], 'https://livrariascuritiba.vteximg.com.br/arquivos/ids/2218485-1000-1000/lv504856_1.jpg?v=638871640131730000'),
    (41, 'Interseccionalidade', ARRAY['Interseccionalidade'], 'https://boitempoeditorial.fbitsstatic.net/img/p/interseccionalidade-capa-sobre-pintura-152655/338306.jpg?h=420&v=no-value&w=420'),
    (42, 'Ensinando a transgredir: a educação como prática da liberdade', ARRAY['Ensinando a transgredir: a educação como prática da liberdade', 'Ensinando a transgredir'], 'https://s3.amazonaws.com/mediacdn.hamilton.edu/images/1%3A1/500/teachingtransgresspng.png'),
    (43, 'A invenção das mulheres: construindo um sentido africano para os discursos ocidentais de gênero', ARRAY['A invenção das mulheres: construindo um sentido africano para os discursos ocidentais de gênero', 'A invenção das mulheres'], 'https://www.bazardotempo.com.br/cdn/shop/files/A_invencao_das_mulheres_60492fb2-4100-4484-bd2b-e33a980c1373.jpg?v=1755687842'),
    (44, 'Memórias da plantação: episódios de racismo cotidiano', ARRAY['Memórias da plantação: episódios de racismo cotidiano'], 'https://cdn.vnda.com.br/cobogo/2022/08/12/16_32_00_671_memorias-da-plantacao-episodios-de-racismo-cotidiano-98.jpeg?v=1660332720'),
    (45, 'A liberdade é uma luta constante', ARRAY['A liberdade é uma luta constante'], 'https://martinsfontespaulista.vteximg.com.br/arquivos/ids/333887-800-800/835546_ampliada.jpg?v=637260326684600000'),
    (46, 'Sobrevivi... posso contar', ARRAY['Sobrevivi... posso contar'], 'https://acdn-us.mitiendanube.com/stores/004/584/359/products/livro_sobrevivi_posso-contar-8771d77ecca7d362d517405072464673-1024-1024.webp'),
    (47, 'A vida invisível de Eurídice Gusmão', ARRAY['A vida invisível de Eurídice Gusmão'], 'https://m.media-amazon.com/images/I/41lj9UoZXRL._SL500_.jpg'),
    (48, 'We Should All Be Feminists (Sejamos todos feministas)', ARRAY['We Should All Be Feminists (Sejamos todos feministas)', 'Por que precisamos de feminismo?', 'We Should All Be Feminists'], 'https://i.ytimg.com/vi/hg3umXU_qWc/hqdefault.jpg'),
    (49, 'Progress on the Sustainable Development Goals: The Gender Snapshot 2024', ARRAY['Progress on the Sustainable Development Goals: The Gender Snapshot 2024', 'The Gender Snapshot 2024'], 'https://www.rural21.com/fileadmin/_processed_/0/8/csm_Pub_47_24_SDG_Gender_Snapshot_1bc4e03d4d.jpg'),
    (50, 'My daughter, Malala (Minha filha, Malala)', ARRAY['My daughter, Malala (Minha filha, Malala)', 'My daughter, Malala'], 'https://i.ytimg.com/vi/h4mmeN8gv9o/hqdefault.jpg');

-- Compara títulos completos e abreviados, ignorando acentos e pontuação.
CREATE OR REPLACE FUNCTION pg_temp.chave_delua(t TEXT) RETURNS TEXT
LANGUAGE sql IMMUTABLE AS $$
    SELECT regexp_replace(translate(lower(t), 'áàâãäéèêëíìîïóòôõöúùûüç', 'aaaaaeeeeiiiiooooouuuuc'), '[^a-z0-9]', '', 'g')
$$;

WITH nomes AS (
    SELECT DISTINCT i.card, pg_temp.chave_delua(v.nome) AS chave
    FROM delua_imagens i CROSS JOIN LATERAL unnest(i.variantes) AS v(nome)
), pares AS (
    SELECT DISTINCT n.card, c.id
    FROM nomes n JOIN conteudo c ON pg_temp.chave_delua(c.titulo) = n.chave
), unicos AS (
    SELECT card, min(id) AS id FROM pares
    GROUP BY card HAVING count(*) = 1
), atualizados AS (
    UPDATE conteudo c SET imagem_url = i.imagem_url
    FROM delua_imagens i JOIN unicos u ON u.card = i.card
    WHERE c.id = u.id AND nullif(btrim(c.imagem_url), '') IS NULL
      AND NOT EXISTS (SELECT 1 FROM pares p WHERE p.id = c.id AND p.card <> i.card)
    RETURNING c.id
)
SELECT i.card, i.titulo, u.id AS conteudo_id,
       CASE WHEN a.id IS NOT NULL THEN 'Imagem adicionada'
            WHEN NOT EXISTS (SELECT 1 FROM pares p WHERE p.card = i.card) THEN 'Título não encontrado'
            WHEN u.id IS NULL OR EXISTS (SELECT 1 FROM pares p WHERE p.id = u.id AND p.card <> i.card) THEN 'Revisar duplicidade'
            ELSE 'Imagem já cadastrada' END AS resultado
FROM delua_imagens i
LEFT JOIN unicos u ON u.card = i.card
LEFT JOIN atualizados a ON a.id = u.id
ORDER BY i.card;
COMMIT;
