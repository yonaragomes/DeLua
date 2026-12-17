-- DeLua: cadastra as afirmações do Mito ou Verdade.
-- Rode inteiro no DBeaver com Alt+X. Pode rodar de novo: o que já existe é pulado.
BEGIN;

-- 1. coluna do texto de quem erra
ALTER TABLE afirmacao ADD COLUMN IF NOT EXISTS explicacao_erro TEXT;

-- 2. tira a afirmação de exemplo dos seeds
DELETE FROM resposta_afirmacao WHERE afirmacao_id IN (SELECT id FROM afirmacao WHERE enunciado LIKE 'Afirmação de exemplo%');
DELETE FROM afirmacao_fonte WHERE afirmacao_id IN (SELECT id FROM afirmacao WHERE enunciado LIKE 'Afirmação de exemplo%');
DELETE FROM afirmacao WHERE enunciado LIKE 'Afirmação de exemplo%';
DELETE FROM fonte WHERE titulo = 'Fonte de exemplo' AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte af WHERE af.fonte_id = fonte.id) AND NOT EXISTS (SELECT 1 FROM indicador i WHERE i.fonte_id = fonte.id);

-- 3. temas das categorias
INSERT INTO tema (nome) VALUES
    ('menstruação e corpo'),
    ('dignidade menstrual'),
    ('saúde sexual'),
    ('leis e direitos'),
    ('dados sobre violência'),
    ('onde buscar ajuda'),
    ('autoestima'),
    ('conhecimento e direitos')
ON CONFLICT (nome) DO NOTHING;

-- 4. fontes (sem repetir)
INSERT INTO fonte (titulo, url) SELECT $t$NHS (Serviço Nacional de Saúde do Reino Unido). Periods and fertility in the menstrual cycle. s.d. (sem data de publicação).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$NHS (Serviço Nacional de Saúde do Reino Unido). Periods and fertility in the menstrual cycle. s.d. (sem data de publicação).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Cartilha do Programa Dignidade Menstrual. 2025$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Cartilha do Programa Dignidade Menstrual. 2025$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Cartilha do Programa Dignidade Menstrual. 2025.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Cartilha do Programa Dignidade Menstrual. 2025.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$UNFPA e UNICEF, Pobreza menstrual no Brasil (2021).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$UNFPA e UNICEF, Pobreza menstrual no Brasil (2021).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde (via Agência Gov), 2025.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde (via Agência Gov), 2025.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Conselho Federal de Farmácia (CFF), 2023.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Conselho Federal de Farmácia (CFF), 2023.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Lei nº 14.188/2021.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Lei nº 14.188/2021.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$STF, ADI 4424 (2012).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$STF, ADI 4424 (2012).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Lei nº 11.340/2006, art. 5º.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Lei nº 11.340/2006, art. 5º.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Lei nº 11.340/2006, art. 5º, parágrafo único.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Lei nº 11.340/2006, art. 5º, parágrafo único.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Lei nº 14.994/2024 (art. 121-A do Código Penal).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Lei nº 14.994/2024 (art. 121-A do Código Penal).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Brasil. Lei nº 14.132, de 31 de março de 2021.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Brasil. Lei nº 14.132, de 31 de março de 2021.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Lei nº 14.188/2021; FBSP, Visível e Invisível (2025).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Lei nº 14.188/2021; FBSP, Visível e Invisível (2025).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério dos Transportes. Cartilha de Prevenção ao Assédio Sexual. 2024.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério dos Transportes. Cartilha de Prevenção ao Assédio Sexual. 2024.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Brasil. Lei nº 13.718, de 24 de setembro de 2018. Inclusão do art. 218-C no Código Penal.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Brasil. Lei nº 13.718, de 24 de setembro de 2018. Inclusão do art. 218-C no Código Penal.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Brasil. Lei nº 11.340/2006 (Lei Maria da Penha), artigo 7º, inciso II.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Brasil. Lei nº 11.340/2006 (Lei Maria da Penha), artigo 7º, inciso II.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$FBSP, Anuário Brasileiro de Segurança Pública 2026 (2026).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$FBSP, Anuário Brasileiro de Segurança Pública 2026 (2026).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$FBSP/Datafolha, Visível e Invisível, 5ª edição (2025).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$FBSP/Datafolha, Visível e Invisível, 5ª edição (2025).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério das Mulheres / gov.br (2026).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério das Mulheres / gov.br (2026).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério das Mulheres / Agência Gov (2023); gov.br (2026).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério das Mulheres / Agência Gov (2023); gov.br (2026).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$UNICEF Brasil. Conversa sem filtro: autoestima e confiança com o corpo na adolescência (2023).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$UNICEF Brasil. Conversa sem filtro: autoestima e confiança com o corpo na adolescência (2023).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$IBGE. Pesquisa Nacional de Saúde do Escolar – PeNSE 2019.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$IBGE. Pesquisa Nacional de Saúde do Escolar – PeNSE 2019.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$UNICEF Brasil. Guia Topity+: Promovendo a autoestima e a confiança corporal de adolescentes e jovens. 2022.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$UNICEF Brasil. Guia Topity+: Promovendo a autoestima e a confiança corporal de adolescentes e jovens. 2022.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Prevenção do HIV e outras ISTs – Profilaxia Pós-Exposição (PEP).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Prevenção do HIV e outras ISTs – Profilaxia Pós-Exposição (PEP).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Prevenção das Infecções Sexualmente Transmissíveis (ISTs). s.d. (acesso em 2026).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Prevenção das Infecções Sexualmente Transmissíveis (ISTs). s.d. (acesso em 2026).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Perguntas e respostas sobre infecções sexualmente transmissíveis: consolidado dos webinários de 2020.$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Perguntas e respostas sobre infecções sexualmente transmissíveis: consolidado dos webinários de 2020.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Contracepção. s.d. (acesso em 2026).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Contracepção. s.d. (acesso em 2026).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Secretaria de Estado de Saúde do Rio de Janeiro. Gravidez na adolescência – Métodos contraceptivos. s.d. (sem data de publicação; acesso em 2026).$t$, NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Secretaria de Estado de Saúde do Rio de Janeiro. Gravidez na adolescência – Métodos contraceptivos. s.d. (sem data de publicação; acesso em 2026).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Saúde da mulher — ciclo menstrual.$t$, $t$https://www.gov.br/saude/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Saúde da mulher — ciclo menstrual.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Saúde da mulher.$t$, $t$https://www.gov.br/saude/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Saúde da mulher.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$UNFPA e UNICEF. Pobreza menstrual no Brasil: desigualdades e violações de direitos (2021).$t$, $t$https://www.unicef.org/brazil/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$UNFPA e UNICEF. Pobreza menstrual no Brasil: desigualdades e violações de direitos (2021).$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. HIV/Aids — prevenção e transmissão.$t$, $t$https://www.gov.br/saude/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. HIV/Aids — prevenção e transmissão.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Prevenção das ISTs.$t$, $t$https://www.gov.br/saude/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Prevenção das ISTs.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Contracepção e prevenção das ISTs.$t$, $t$https://www.gov.br/saude/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Contracepção e prevenção das ISTs.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Prevenção combinada das ISTs.$t$, $t$https://www.gov.br/saude/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Prevenção combinada das ISTs.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério da Saúde. Materiais de prevenção e enfrentamento à violência sexual.$t$, $t$https://www.gov.br/saude/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério da Saúde. Materiais de prevenção e enfrentamento à violência sexual.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Lei nº 11.340/2006 (Lei Maria da Penha), art. 7º; Lei nº 14.188/2021.$t$, $t$https://www.planalto.gov.br/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Lei nº 11.340/2006 (Lei Maria da Penha), art. 7º; Lei nº 14.188/2021.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Lei nº 11.340/2006, art. 7º.$t$, $t$https://www.planalto.gov.br/ccivil_03/_ato2004-2006/2006/lei/l11340.htm$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Lei nº 11.340/2006, art. 7º.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério das Mulheres. Ligue 180 e serviços de atendimento.$t$, $t$https://www.gov.br/mulheres/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério das Mulheres. Ligue 180 e serviços de atendimento.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$Ministério das Mulheres. Central de Atendimento à Mulher — Ligue 180.$t$, $t$https://www.gov.br/mulheres/$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$Ministério das Mulheres. Central de Atendimento à Mulher — Ligue 180.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$IBGE. Estatísticas de gênero.$t$, $t$https://www.ibge.gov.br/estatisticas/multidominio/genero.html$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$IBGE. Estatísticas de gênero.$t$);
INSERT INTO fonte (titulo, url) SELECT $t$IBGE. Pesquisa Nacional por Amostra de Domicílios Contínua — outras formas de trabalho.$t$, $t$https://www.ibge.gov.br/estatisticas/sociais/trabalho.html$t$
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = $t$IBGE. Pesquisa Nacional por Amostra de Domicílios Contínua — outras formas de trabalho.$t$);

-- 5. afirmações, cada uma ligada à sua fonte
-- 1
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'menstruação e corpo'), $t$É possível engravidar durante a menstruação.$t$, TRUE,
       $t$Bem assim! Menstruada também dá para engravidar. Sexo sem camisinha nesse período também pode causar infecções sexualmente transmissíveis (IST), como a hepatite B.$t$,
       $t$Na verdade, é possível engravidar durante a menstruação, e também existe o risco de contrair ISTs, como a hepatite B. Estar menstruada não é um passe para sexo sem proteção.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$É possível engravidar durante a menstruação.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$É possível engravidar durante a menstruação.$t$ AND f.titulo = $t$NHS (Serviço Nacional de Saúde do Reino Unido). Periods and fertility in the menstrual cycle. s.d. (sem data de publicação).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 2
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'menstruação e corpo'), $t$A mulher precisa menstruar todo mês para desintoxicar o corpo.$t$, FALSE,
       $t$Bem assim! A menstruação é a eliminação do revestimento do útero quando não há fecundação. Esse tecido é livre de toxinas, então não é um processo de desintoxicação.$t$,
       $t$Essa informação é um mito! A menstruação acontece pela eliminação do revestimento do útero quando não há fecundação. Ela não serve para eliminar toxinas do organismo.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A mulher precisa menstruar todo mês para desintoxicar o corpo.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A mulher precisa menstruar todo mês para desintoxicar o corpo.$t$ AND f.titulo = $t$Ministério da Saúde. Cartilha do Programa Dignidade Menstrual. 2025$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 3
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'menstruação e corpo'), $t$Fazer atividade física durante a menstruação faz mal.$t$, FALSE,
       $t$Isso mesmo! Não há razão para evitar exercícios, a menos que a cólica seja muito forte ou o fluxo seja excessivo a ponto de atrapalhar. Muitos especialistas recomendam atividade física para reduzir as cólicas.$t$,
       $t$Não é bem assim! A menstruação não impede a prática de exercícios. Só vale evitar atividades se houver cólica muito forte ou fluxo excessivo que atrapalhe. Muitos especialistas até recomendam atividade física para aliviar as cólicas.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Fazer atividade física durante a menstruação faz mal.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Fazer atividade física durante a menstruação faz mal.$t$ AND f.titulo = $t$Ministério da Saúde. Cartilha do Programa Dignidade Menstrual. 2025.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 4
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'menstruação e corpo'), $t$Todo ciclo menstrual normal tem exatamente 28 dias.$t$, FALSE,
       $t$Acertou! O ciclo é considerado regular quando dura de 21 a 35 dias, e a menstruação costuma durar de 3 a 7 dias.$t$,
       $t$Na realidade, o ciclo menstrual não precisa ter exatamente 28 dias. Ele pode durar de 21 a 35 dias, e a menstruação costuma durar de 3 a 7 dias. Anotar o próprio ciclo ajuda a conhecer melhor o corpo.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Todo ciclo menstrual normal tem exatamente 28 dias.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Todo ciclo menstrual normal tem exatamente 28 dias.$t$ AND f.titulo = $t$Ministério da Saúde. Cartilha do Programa Dignidade Menstrual. 2025$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 5
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'dignidade menstrual'), $t$Pobreza menstrual é só não ter dinheiro para comprar absorvente.$t$, FALSE,
       $t$Bem assim! Dignidade menstrual é ter acesso a produtos e a condições de higiene adequados, como absorventes, sabonete e água. A falta de qualquer um desses itens, ou de informação, faz parte da pobreza menstrual.$t$,
       $t$Essa afirmação não está correta. A pobreza menstrual vai além do dinheiro para comprar absorventes: envolve também a falta de banheiro, água, sabonete e informação.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Pobreza menstrual é só não ter dinheiro para comprar absorvente.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Pobreza menstrual é só não ter dinheiro para comprar absorvente.$t$ AND f.titulo = $t$UNFPA e UNICEF, Pobreza menstrual no Brasil (2021).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 6
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'dignidade menstrual'), $t$O governo federal oferece absorventes gratuitos.$t$, TRUE,
       $t$Acertou! O Programa Dignidade Menstrual oferece absorventes pelo Farmácia Popular para pessoas de baixa renda, como estudantes da rede pública e pessoas em situação de rua. São 40 unidades a cada 56 dias, com autorização emitida no Meu SUS Digital ou nas UBS. Confira as regras atuais em gov.br/dignidademenstrual.$t$,
       $t$Na verdade, o governo possui, sim, o Programa Dignidade Menstrual, que oferece absorventes gratuitos pelo Farmácia Popular a pessoas de baixa renda. São 40 unidades a cada 56 dias, com autorização emitida no Meu SUS Digital ou nas UBS. Confira as regras atuais em gov.br/dignidademenstrual.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$O governo federal oferece absorventes gratuitos.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$O governo federal oferece absorventes gratuitos.$t$ AND f.titulo = $t$Ministério da Saúde (via Agência Gov), 2025.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 7
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'saúde sexual'), $t$A pílula do dia seguinte é abortiva.$t$, FALSE,
       $t$Muito bem! A contracepção de emergência não interrompe uma gravidez já estabelecida e não prejudica o embrião em desenvolvimento.$t$,
       $t$O correto é o contrário! A pílula do dia seguinte não interrompe uma gravidez já estabelecida nem prejudica o embrião em desenvolvimento. Ela é um método contraceptivo de emergência.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A pílula do dia seguinte é abortiva.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A pílula do dia seguinte é abortiva.$t$ AND f.titulo = $t$Conselho Federal de Farmácia (CFF), 2023.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 8
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'saúde sexual'), $t$A pílula do dia seguinte pode ser usada no lugar do método contraceptivo de rotina.$t$, FALSE,
       $t$Isso mesmo! Ela é para emergências, como camisinha que rompeu ou sexo sem proteção. O uso frequente ou sem orientação pode causar problemas de saúde por causa da dose hormonal elevada.$t$,
       $t$Quase! A pílula do dia seguinte não substitui um método contraceptivo de rotina. Ela é indicada para emergências, como quando a camisinha rompe ou ocorre uma relação sem proteção.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A pílula do dia seguinte pode ser usada no lugar do método contraceptivo de rotina.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A pílula do dia seguinte pode ser usada no lugar do método contraceptivo de rotina.$t$ AND f.titulo = $t$Conselho Federal de Farmácia (CFF), 2023.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 9
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'saúde sexual'), $t$A contracepção de emergência está disponível no SUS.$t$, TRUE,
       $t$Bem assim! Dois produtos de contracepção de emergência estão disponíveis no SUS. O DIU de cobre, colocado em até 120 horas após a relação desprotegida, também funciona como método de emergência.$t$,
       $t$Sim, está disponível! Dois produtos de contracepção de emergência são oferecidos pelo SUS. O DIU de cobre, colocado em até 120 horas após a relação desprotegida, também funciona como método de emergência.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A contracepção de emergência está disponível no SUS.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A contracepção de emergência está disponível no SUS.$t$ AND f.titulo = $t$Conselho Federal de Farmácia (CFF), 2023.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 11
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$Violência psicológica não é crime; só conta se houver agressão física.$t$, FALSE,
       $t$Acertou! Desde 2021, causar dano emocional à mulher, ou tentar degradar ou controlar suas ações, comportamentos e decisões, é crime (art. 147-B do Código Penal).$t$,
       $t$Essa ideia está equivocada! Desde 2021, a violência psicológica contra a mulher é crime (art. 147-B do Código Penal). Ela não precisa vir acompanhada de agressão física.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Violência psicológica não é crime; só conta se houver agressão física.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Violência psicológica não é crime; só conta se houver agressão física.$t$ AND f.titulo = $t$Lei nº 14.188/2021.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 12
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$Se a mulher agredida não quiser denunciar, nada pode ser feito.$t$, FALSE,
       $t$Bem assim! Em casos de lesão corporal por violência doméstica, o Ministério Público pode processar o agressor mesmo sem a denúncia da vítima. Isso foi decidido pelo STF em 2012. Atenção: outros crimes, como a ameaça, têm regras próprias.$t$,
       $t$Na realidade, existem situações em que o processo pode acontecer mesmo sem a denúncia da vítima. Em casos de lesão corporal por violência doméstica, o STF decidiu em 2012 que o Ministério Público pode processar o agressor. Atenção: outros crimes, como a ameaça, têm regras próprias.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Se a mulher agredida não quiser denunciar, nada pode ser feito.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Se a mulher agredida não quiser denunciar, nada pode ser feito.$t$ AND f.titulo = $t$STF, ADI 4424 (2012).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 13
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$A Lei Maria da Penha só protege mulher casada ou que mora com o agressor.$t$, FALSE,
       $t$Isso mesmo! A lei vale para qualquer relação íntima de afeto em que o agressor conviva ou tenha convivido com a mulher, independentemente de morarem juntos.$t$,
       $t$Não é bem assim! A Lei Maria da Penha não exige que a mulher seja casada ou more com o agressor. Ela também vale para relações íntimas de afeto, mesmo quando não existe convivência na mesma casa.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A Lei Maria da Penha só protege mulher casada ou que mora com o agressor.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A Lei Maria da Penha só protege mulher casada ou que mora com o agressor.$t$ AND f.titulo = $t$Lei nº 11.340/2006, art. 5º.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 14
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$A Lei Maria da Penha só vale para mulheres que se relacionam com homens.$t$, FALSE,
       $t$Muito bem! A própria lei diz que as relações protegidas independem de orientação sexual.$t$,
       $t$Essa afirmação é falsa! A própria Lei Maria da Penha estabelece que as relações pessoais protegidas por ela independem de orientação sexual.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A Lei Maria da Penha só vale para mulheres que se relacionam com homens.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A Lei Maria da Penha só vale para mulheres que se relacionam com homens.$t$ AND f.titulo = $t$Lei nº 11.340/2006, art. 5º, parágrafo único.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 15
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$Feminicídio é qualquer assassinato de mulher.$t$, FALSE,
       $t$Acertou! Feminicídio é matar mulher por razões da condição do sexo feminino, ou seja, em contexto de violência doméstica e familiar ou de menosprezo e discriminação à mulher. Desde 2024 é crime autônomo, com pena de 20 a 40 anos de reclusão.$t$,
       $t$Cuidado! Nem todo assassinato de mulher é feminicídio. Ele acontece quando o crime envolve violência doméstica e familiar ou menosprezo e discriminação à condição de mulher. Desde 2024 é crime autônomo, com pena de 20 a 40 anos.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Feminicídio é qualquer assassinato de mulher.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Feminicídio é qualquer assassinato de mulher.$t$ AND f.titulo = $t$Lei nº 14.994/2024 (art. 121-A do Código Penal).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 16
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$Perseguir uma mulher repetidamente (stalking) não é crime.$t$, FALSE,
       $t$Isso mesmo! A perseguição é crime, previsto no art. 147-A do Código Penal desde a Lei nº 14.132/2021.$t$,
       $t$Na verdade, a perseguição repetida, conhecida como stalking, é crime no Brasil. Ela está prevista no art. 147-A do Código Penal desde a Lei nº 14.132/2021.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Perseguir uma mulher repetidamente (stalking) não é crime.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Perseguir uma mulher repetidamente (stalking) não é crime.$t$ AND f.titulo = $t$Brasil. Lei nº 14.132, de 31 de março de 2021.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 17
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$Um X vermelho desenhado na palma da mão pode ser um pedido de ajuda.$t$, TRUE,
       $t$Bem assim! É o sinal do Programa Sinal Vermelho contra a Violência Doméstica. A mulher pode mostrá-lo em estabelecimentos comerciais, e os atendentes devem acionar o 190.$t$,
       $t$Sim, esse sinal existe! O X vermelho na palma da mão faz parte do Programa Sinal Vermelho contra a Violência Doméstica. A mulher pode mostrá-lo em estabelecimentos comerciais para pedir ajuda, e os atendentes devem acionar o 190.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Um X vermelho desenhado na palma da mão pode ser um pedido de ajuda.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Um X vermelho desenhado na palma da mão pode ser um pedido de ajuda.$t$ AND f.titulo = $t$Lei nº 14.188/2021; FBSP, Visível e Invisível (2025).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 18
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$A roupa que uma mulher usa pode justificar uma situação de assédio ou violência sexual.$t$, FALSE,
       $t$Acertou! Nenhuma roupa justifica assédio ou violência sexual. A responsabilidade é sempre de quem pratica a violência, independentemente da aparência ou vestimenta da vítima.$t$,
       $t$De jeito nenhum! A roupa de uma mulher nunca representa autorização para alguém tocar nela, assediá-la ou praticar qualquer violência.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A roupa que uma mulher usa pode justificar uma situação de assédio ou violência sexual.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A roupa que uma mulher usa pode justificar uma situação de assédio ou violência sexual.$t$ AND f.titulo = $t$Ministério dos Transportes. Cartilha de Prevenção ao Assédio Sexual. 2024.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 19
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$Divulgar fotos ou vídeos íntimos de uma mulher sem autorização pode ser crime.$t$, TRUE,
       $t$Isso mesmo! Divulgar imagens de nudez ou conteúdo sexual sem consentimento é crime no Brasil, conforme o artigo 218-C do Código Penal. A intimidade deve ser respeitada.$t$,
       $t$Na verdade, divulgar imagens íntimas sem autorização pode resultar em responsabilização criminal. Compartilhar esse conteúdo sem consentimento é uma violação grave da privacidade.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Divulgar fotos ou vídeos íntimos de uma mulher sem autorização pode ser crime.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Divulgar fotos ou vídeos íntimos de uma mulher sem autorização pode ser crime.$t$ AND f.titulo = $t$Brasil. Lei nº 13.718, de 24 de setembro de 2018. Inclusão do art. 218-C no Código Penal.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 20
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'leis e direitos'), $t$O ciúme excessivo e o controle das roupas e amizades da mulher podem ser sinais de violência.$t$, TRUE,
       $t$Muito bem! Controlar as roupas, amizades, saídas e decisões de uma mulher pode fazer parte de comportamentos abusivos e de violência psicológica.$t$,
       $t$Essa afirmação é verdadeira! O controle excessivo não é uma demonstração de amor. Pode ser um sinal de violência psicológica e de tentativa de limitar a liberdade da mulher.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$O ciúme excessivo e o controle das roupas e amizades da mulher podem ser sinais de violência.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$O ciúme excessivo e o controle das roupas e amizades da mulher podem ser sinais de violência.$t$ AND f.titulo = $t$Brasil. Lei nº 11.340/2006 (Lei Maria da Penha), artigo 7º, inciso II.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 21
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'dados sobre violência'), $t$Se os registros de estupro caíram em 2025, a violência sexual diminuiu.$t$, FALSE,
       $t$Bem assim! Os registros caíram em 2025, mas o Fórum Brasileiro de Segurança Pública (FBSP) explica que isso pode refletir menos capacidade de denúncia, e não necessariamente menos violência. O tema é historicamente marcado por subnotificação.$t$,
       $t$Não necessariamente! Os registros caíram em 2025, mas o FBSP explica que isso pode refletir menos capacidade de denúncia, e não necessariamente menos violência. Muitos casos nunca chegam a ser registrados.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Se os registros de estupro caíram em 2025, a violência sexual diminuiu.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Se os registros de estupro caíram em 2025, a violência sexual diminuiu.$t$ AND f.titulo = $t$FBSP, Anuário Brasileiro de Segurança Pública 2026 (2026).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 22
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'dados sobre violência'), $t$A violência contra a mulher só atinge quem tem pouca escolaridade.$t$, FALSE,
       $t$Acertou! A pesquisa mostra violência em todos os níveis de instrução. Entre mulheres com ensino superior, 32,9% relataram insulto, humilhação ou xingamento. O que muda é a forma: as violências mais agudas aparecem mais entre quem tem só o ensino fundamental.$t$,
       $t$Essa informação não corresponde à realidade! A violência aparece em todos os níveis de instrução. Entre mulheres com ensino superior, 32,9% relataram insulto, humilhação ou xingamento. O que muda é a forma da violência.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A violência contra a mulher só atinge quem tem pouca escolaridade.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A violência contra a mulher só atinge quem tem pouca escolaridade.$t$ AND f.titulo = $t$FBSP/Datafolha, Visível e Invisível, 5ª edição (2025).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 23
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'dados sobre violência'), $t$A violência mais grave contra a mulher costuma acontecer dentro de casa.$t$, TRUE,
       $t$Bem assim! Para 57% das mulheres, a violência mais grave do último ano aconteceu na residência. Os principais autores foram o companheiro, marido ou namorado (40%) e o ex (26,8%).$t$,
       $t$Na verdade, isso acontece com frequência dentro de casa. Para 57% das mulheres, a violência mais grave do último ano aconteceu na residência. Os principais autores foram o companheiro, marido ou namorado (40%) e o ex (26,8%).$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A violência mais grave contra a mulher costuma acontecer dentro de casa.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A violência mais grave contra a mulher costuma acontecer dentro de casa.$t$ AND f.titulo = $t$FBSP/Datafolha, Visível e Invisível, 5ª edição (2025).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 24
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'dados sobre violência'), $t$Para cada feminicídio, o Brasil registra centenas de ameaças e agressões contra mulheres.$t$, TRUE,
       $t$Bem assim! Em 2025, foram 1.571 feminicídios. Para cada um, o país registrou cerca de 502 ameaças e 182 agressões físicas em violência doméstica. Por isso o FBSP defende prevenção e intervenção precoce.$t$,
       $t$Os números mostram outra realidade! Em 2025, foram 1.571 feminicídios, e para cada um o país registrou cerca de 502 ameaças e 182 agressões físicas em violência doméstica. Por isso o FBSP defende prevenção e intervenção precoce.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Para cada feminicídio, o Brasil registra centenas de ameaças e agressões contra mulheres.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Para cada feminicídio, o Brasil registra centenas de ameaças e agressões contra mulheres.$t$ AND f.titulo = $t$FBSP, Anuário Brasileiro de Segurança Pública 2026 (2026).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 25
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'onde buscar ajuda'), $t$O Ligue 180 serve só para denunciar violência.$t$, FALSE,
       $t$Muito bem! O Ligue 180 também orienta sobre os direitos das mulheres e dá informação e acolhimento. Dá para ligar só para tirar dúvidas.$t$,
       $t$Na verdade, o Ligue 180 oferece outros serviços além das denúncias. Ele também orienta sobre os direitos das mulheres e oferece informação e acolhimento. É possível ligar apenas para tirar dúvidas.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$O Ligue 180 serve só para denunciar violência.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$O Ligue 180 serve só para denunciar violência.$t$ AND f.titulo = $t$Ministério das Mulheres / gov.br (2026).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 26
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'onde buscar ajuda'), $t$A ligação para o Ligue 180 é gratuita, funciona 24 horas e pode ser anônima.$t$, TRUE,
       $t$Isso mesmo! Quem liga recebe um número de protocolo para acompanhar o caso. Também dá para falar pelo WhatsApp: (61) 9610-0180.$t$,
       $t$Sim, essas informações estão corretas! A ligação é gratuita, funciona 24 horas e pode ser anônima. Quem liga recebe um número de protocolo para acompanhar o caso. Também dá para falar pelo WhatsApp: (61) 9610-0180.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A ligação para o Ligue 180 é gratuita, funciona 24 horas e pode ser anônima.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A ligação para o Ligue 180 é gratuita, funciona 24 horas e pode ser anônima.$t$ AND f.titulo = $t$Ministério das Mulheres / Agência Gov (2023); gov.br (2026).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 27
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'autoestima'), $t$A autoestima está relacionada apenas à aparência física.$t$, FALSE,
       $t$Muito bem! A autoestima vai muito além da aparência. Ela também envolve a maneira como reconhecemos nossas qualidades, capacidades, sentimentos e nosso próprio valor.$t$,
       $t$Na verdade, a autoestima não depende apenas da aparência. Ela também está relacionada à forma como nos enxergamos, reconhecemos nossas qualidades e valorizamos quem somos.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A autoestima está relacionada apenas à aparência física.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A autoestima está relacionada apenas à aparência física.$t$ AND f.titulo = $t$UNICEF Brasil. Conversa sem filtro: autoestima e confiança com o corpo na adolescência (2023).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 28
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'autoestima'), $t$Ter baixa autoestima pode afetar a saúde mental e os relacionamentos.$t$, TRUE,
       $t$Muito bem! A autoestima está relacionada ao bem-estar e à maneira como nos relacionamos com outras pessoas. Quando está prejudicada, pode afetar diferentes áreas da vida.$t$,
       $t$Na verdade, a autoestima está ligada ao bem-estar, à saúde mental e aos relacionamentos interpessoais. Por isso, cuidar da maneira como nos enxergamos também é importante.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Ter baixa autoestima pode afetar a saúde mental e os relacionamentos.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Ter baixa autoestima pode afetar a saúde mental e os relacionamentos.$t$ AND f.titulo = $t$UNICEF Brasil. Conversa sem filtro: autoestima e confiança com o corpo na adolescência (2023).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 29
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'autoestima'), $t$A insatisfação com o próprio corpo é mais frequente entre meninas adolescentes do que entre meninos.$t$, TRUE,
       $t$Isso mesmo! Dados da Pesquisa Nacional de Saúde do Escolar mostram que as meninas apresentam proporções maiores de insatisfação com a imagem corporal em comparação aos meninos.$t$,
       $t$Na realidade, pesquisas brasileiras identificaram maior insatisfação corporal entre adolescentes do sexo feminino. Isso mostra a importância de conversar sobre padrões de beleza e aceitação corporal.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A insatisfação com o próprio corpo é mais frequente entre meninas adolescentes do que entre meninos.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A insatisfação com o próprio corpo é mais frequente entre meninas adolescentes do que entre meninos.$t$ AND f.titulo = $t$IBGE. Pesquisa Nacional de Saúde do Escolar – PeNSE 2019.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 30
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'autoestima'), $t$Dizer não a uma situação que causa desconforto significa ser uma pessoa egoísta.$t$, FALSE,
       $t$Muito bem! Saber estabelecer limites é uma forma de respeitar suas necessidades e sentimentos. Você pode recusar algo sem precisar se sentir culpada por isso.$t$,
       $t$Essa afirmação é um mito! Dizer não quando algo ultrapassa seus limites não é egoísmo. É importante aprender a expressar suas vontades e opiniões com respeito.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Dizer não a uma situação que causa desconforto significa ser uma pessoa egoísta.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Dizer não a uma situação que causa desconforto significa ser uma pessoa egoísta.$t$ AND f.titulo = $t$UNICEF Brasil. Guia Topity+: Promovendo a autoestima e a confiança corporal de adolescentes e jovens. 2022.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 31
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'saúde sexual'), $t$Se a camisinha estourar durante a relação, tomar banho logo depois evita uma gravidez ou IST.$t$, FALSE,
       $t$Isso mesmo! Tomar banho ou lavar a região íntima não evita uma gravidez nem impede a transmissão de infecções sexualmente transmissíveis (ISTs). Se houver risco de gravidez, é importante procurar orientação sobre contracepção de emergência. Já em situações de possível exposição ao HIV, a PEP deve ser iniciada o mais rápido possível, em até 72 horas após a exposição.$t$,
       $t$Na verdade, a higiene íntima não funciona como método contraceptivo nem como prevenção de ISTs. Se a camisinha romper, procure uma unidade de saúde para receber orientações sobre prevenção da gravidez e das infecções.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Se a camisinha estourar durante a relação, tomar banho logo depois evita uma gravidez ou IST.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Se a camisinha estourar durante a relação, tomar banho logo depois evita uma gravidez ou IST.$t$ AND f.titulo = $t$Ministério da Saúde. Prevenção do HIV e outras ISTs – Profilaxia Pós-Exposição (PEP).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 32
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'saúde sexual'), $t$A camisinha pode ser retirada gratuitamente nos postos de saúde do SUS.$t$, TRUE,
       $t$Acertou! O SUS disponibiliza preservativos externos e internos gratuitamente nas unidades de saúde. Não é necessário pagar para ter acesso a esse método de prevenção.$t$,
       $t$Na verdade, os preservativos são distribuídos gratuitamente pelo SUS. Você pode procurar uma Unidade Básica de Saúde (UBS) para conseguir os seus.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A camisinha pode ser retirada gratuitamente nos postos de saúde do SUS.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A camisinha pode ser retirada gratuitamente nos postos de saúde do SUS.$t$ AND f.titulo = $t$Ministério da Saúde. Prevenção das Infecções Sexualmente Transmissíveis (ISTs). s.d. (acesso em 2026).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 33
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'saúde sexual'), $t$Sexo oral também pode transmitir infecções sexualmente transmissíveis.$t$, TRUE,
       $t$Acertou! Algumas ISTs, como sífilis, gonorreia, herpes e HPV, podem ser transmitidas durante o sexo oral. O preservativo também é importante nessa prática.$t$,
       $t$Essa afirmação é verdadeira! O sexo oral não está livre de riscos. Algumas infecções podem ser transmitidas pelo contato com mucosas e secreções.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Sexo oral também pode transmitir infecções sexualmente transmissíveis.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Sexo oral também pode transmitir infecções sexualmente transmissíveis.$t$ AND f.titulo = $t$Ministério da Saúde. Perguntas e respostas sobre infecções sexualmente transmissíveis: consolidado dos webinários de 2020.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 34
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'saúde sexual'), $t$Colocar duas camisinhas ao mesmo tempo oferece proteção em dobro.$t$, FALSE,
       $t$Muito bem! Usar duas camisinhas, sejam externas ou uma externa e outra interna, aumenta o atrito e pode provocar rompimento. Uma camisinha usada corretamente é a escolha adequada.$t$,
       $t$Na verdade, usar duas camisinhas ao mesmo tempo não aumenta a proteção. Pelo contrário, o atrito pode fazer com que elas se rompam.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Colocar duas camisinhas ao mesmo tempo oferece proteção em dobro.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Colocar duas camisinhas ao mesmo tempo oferece proteção em dobro.$t$ AND f.titulo = $t$Ministério da Saúde. Prevenção das Infecções Sexualmente Transmissíveis (ISTs). s.d. (acesso em 2026).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 35
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'saúde sexual'), $t$Se a pessoa toma anticoncepcional, não precisa usar camisinha.$t$, FALSE,
       $t$Arrasou! O anticoncepcional ajuda a prevenir a gravidez, mas não protege contra HIV e outras ISTs. A camisinha continua sendo importante.$t$,
       $t$Na verdade, o anticoncepcional não protege contra infecções sexualmente transmissíveis. A combinação de métodos contraceptivos com preservativo oferece dupla proteção.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Se a pessoa toma anticoncepcional, não precisa usar camisinha.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Se a pessoa toma anticoncepcional, não precisa usar camisinha.$t$ AND f.titulo = $t$Ministério da Saúde. Contracepção. s.d. (acesso em 2026).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 36
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'saúde sexual'), $t$Na primeira relação sexual, não existe risco de gravidez.$t$, FALSE,
       $t$Acertou! A primeira relação sexual também pode resultar em gravidez. Não existe proteção natural por ser a primeira vez. A camisinha é importante desde o início.$t$,
       $t$Cuidado! É possível engravidar na primeira relação sexual, mesmo que seja a primeira experiência da pessoa.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Na primeira relação sexual, não existe risco de gravidez.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Na primeira relação sexual, não existe risco de gravidez.$t$ AND f.titulo = $t$Secretaria de Estado de Saúde do Rio de Janeiro. Gravidez na adolescência – Métodos contraceptivos. s.d. (sem data de publicação; acesso em 2026).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 37
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$O ciclo menstrual pode variar de duração de uma pessoa para outra.$t$, TRUE,
       $t$Isso mesmo! O ciclo não precisa ter exatamente a mesma duração todos os meses. Variações podem acontecer, e acompanhar o ciclo ajuda a perceber o que é habitual para cada pessoa.$t$,
       $t$Na verdade, o ciclo menstrual pode variar. Não existe uma duração única e exata que seja igual para todas as pessoas.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$O ciclo menstrual pode variar de duração de uma pessoa para outra.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$O ciclo menstrual pode variar de duração de uma pessoa para outra.$t$ AND f.titulo = $t$Ministério da Saúde. Saúde da mulher — ciclo menstrual.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 38
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$Cólicas menstruais muito intensas que atrapalham a rotina devem ser ignoradas porque são sempre normais.$t$, FALSE,
       $t$Acertou! Cólicas podem acontecer, mas dor muito intensa ou que prejudica atividades do dia a dia merece avaliação em um serviço de saúde.$t$,
       $t$Não é bem assim! Dor intensa não deve ser automaticamente considerada normal. Se a cólica atrapalha a rotina, é importante buscar orientação de saúde.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Cólicas menstruais muito intensas que atrapalham a rotina devem ser ignoradas porque são sempre normais.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Cólicas menstruais muito intensas que atrapalham a rotina devem ser ignoradas porque são sempre normais.$t$ AND f.titulo = $t$Ministério da Saúde. Saúde da mulher.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 39
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$A higiene menstrual também depende de acesso a água limpa e banheiro adequado.$t$, TRUE,
       $t$Isso mesmo! Dignidade menstrual envolve produtos de higiene, água, saneamento, privacidade e informação.$t$,
       $t$Na verdade, absorventes sozinhos não resolvem a falta de condições adequadas. Água limpa, banheiro e informação também são essenciais.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A higiene menstrual também depende de acesso a água limpa e banheiro adequado.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A higiene menstrual também depende de acesso a água limpa e banheiro adequado.$t$ AND f.titulo = $t$UNFPA e UNICEF. Pobreza menstrual no Brasil: desigualdades e violações de direitos (2021).$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 40
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$Pessoas com HIV podem estudar, trabalhar e conviver normalmente com outras pessoas sem transmitir o vírus pelo contato cotidiano.$t$, TRUE,
       $t$Correto! HIV não é transmitido por abraço, aperto de mão, convivência, compartilhamento de talheres ou uso do mesmo banheiro.$t$,
       $t$Essa informação é falsa. O convívio cotidiano não transmite HIV. Informação correta ajuda a combater o preconceito.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Pessoas com HIV podem estudar, trabalhar e conviver normalmente com outras pessoas sem transmitir o vírus pelo contato cotidiano.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Pessoas com HIV podem estudar, trabalhar e conviver normalmente com outras pessoas sem transmitir o vírus pelo contato cotidiano.$t$ AND f.titulo = $t$Ministério da Saúde. HIV/Aids — prevenção e transmissão.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 41
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$A camisinha ajuda a prevenir tanto gravidez quanto várias infecções sexualmente transmissíveis.$t$, TRUE,
       $t$Isso mesmo! O preservativo é um método importante para reduzir o risco de gravidez e de várias ISTs, quando utilizado corretamente.$t$,
       $t$Na verdade, a camisinha é importante porque ajuda a prevenir gravidez e reduz o risco de transmissão de várias ISTs.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A camisinha ajuda a prevenir tanto gravidez quanto várias infecções sexualmente transmissíveis.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A camisinha ajuda a prevenir tanto gravidez quanto várias infecções sexualmente transmissíveis.$t$ AND f.titulo = $t$Ministério da Saúde. Prevenção das ISTs.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 42
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$Anticoncepcionais hormonais protegem contra todas as infecções sexualmente transmissíveis.$t$, FALSE,
       $t$Acertou! Métodos hormonais ajudam a prevenir gravidez, mas não protegem contra ISTs. O preservativo continua sendo importante.$t$,
       $t$Essa afirmação é um mito. Anticoncepcionais hormonais não impedem a transmissão de HIV e outras ISTs.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Anticoncepcionais hormonais protegem contra todas as infecções sexualmente transmissíveis.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Anticoncepcionais hormonais protegem contra todas as infecções sexualmente transmissíveis.$t$ AND f.titulo = $t$Ministério da Saúde. Contracepção e prevenção das ISTs.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 43
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$A prevenção combinada pode reunir preservativos, testagem e vacinação, conforme a necessidade de cada pessoa.$t$, TRUE,
       $t$Muito bem! A prevenção combinada reúne diferentes estratégias de cuidado. A orientação de profissionais de saúde ajuda a escolher as opções adequadas.$t$,
       $t$Na verdade, a prevenção não depende de uma única medida. Existem estratégias complementares, como preservativos, testagem e vacinas disponíveis para determinadas infecções.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A prevenção combinada pode reunir preservativos, testagem e vacinação, conforme a necessidade de cada pessoa.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A prevenção combinada pode reunir preservativos, testagem e vacinação, conforme a necessidade de cada pessoa.$t$ AND f.titulo = $t$Ministério da Saúde. Prevenção combinada das ISTs.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 44
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$O consentimento precisa ser livre e pode ser retirado a qualquer momento.$t$, TRUE,
       $t$Isso mesmo! Consentir significa concordar livremente, sem pressão. A pessoa pode mudar de ideia, e a decisão deve ser respeitada.$t$,
       $t$Na verdade, ninguém é obrigado a continuar uma situação com a qual não se sente confortável. O consentimento precisa ser respeitado durante todo o tempo.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$O consentimento precisa ser livre e pode ser retirado a qualquer momento.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$O consentimento precisa ser livre e pode ser retirado a qualquer momento.$t$ AND f.titulo = $t$Ministério da Saúde. Materiais de prevenção e enfrentamento à violência sexual.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 45
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$Uma pessoa pode sofrer violência psicológica mesmo sem receber agressões físicas.$t$, TRUE,
       $t$Acertou! Humilhações, ameaças, manipulação e controle podem configurar violência psicológica. A violência não precisa deixar marcas físicas para ser reconhecida.$t$,
       $t$Essa afirmação é verdadeira. A violência psicológica pode afetar a autonomia e o bem-estar, mesmo sem agressão física.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$Uma pessoa pode sofrer violência psicológica mesmo sem receber agressões físicas.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$Uma pessoa pode sofrer violência psicológica mesmo sem receber agressões físicas.$t$ AND f.titulo = $t$Lei nº 11.340/2006 (Lei Maria da Penha), art. 7º; Lei nº 14.188/2021.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 46
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$A Lei Maria da Penha também prevê proteção contra violência patrimonial.$t$, TRUE,
       $t$Isso mesmo! A lei reconhece a violência patrimonial, que envolve ações como reter, subtrair ou destruir bens, documentos e recursos econômicos da mulher.$t$,
       $t$Na verdade, a Lei Maria da Penha não trata apenas de violência física. Ela também reconhece formas de violência patrimonial, moral, psicológica e sexual.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A Lei Maria da Penha também prevê proteção contra violência patrimonial.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A Lei Maria da Penha também prevê proteção contra violência patrimonial.$t$ AND f.titulo = $t$Lei nº 11.340/2006, art. 7º.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 47
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$A divulgação de informações falsas sobre direitos pode dificultar que mulheres procurem ajuda.$t$, TRUE,
       $t$Correto! Informação confiável é importante para que cada pessoa conheça seus direitos e encontre os serviços adequados.$t$,
       $t$Na verdade, informações incorretas podem gerar confusão e afastar pessoas dos canais de orientação. É importante consultar fontes oficiais.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A divulgação de informações falsas sobre direitos pode dificultar que mulheres procurem ajuda.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A divulgação de informações falsas sobre direitos pode dificultar que mulheres procurem ajuda.$t$ AND f.titulo = $t$Ministério das Mulheres. Ligue 180 e serviços de atendimento.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 48
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$O Ligue 180 oferece orientação sobre direitos das mulheres, além de receber denúncias.$t$, TRUE,
       $t$Isso mesmo! O serviço também fornece informações e orientações sobre os direitos das mulheres e a rede de atendimento.$t$,
       $t$Na verdade, o Ligue 180 não serve apenas para registrar denúncias. Também orienta sobre direitos e serviços disponíveis.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$O Ligue 180 oferece orientação sobre direitos das mulheres, além de receber denúncias.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$O Ligue 180 oferece orientação sobre direitos das mulheres, além de receber denúncias.$t$ AND f.titulo = $t$Ministério das Mulheres. Central de Atendimento à Mulher — Ligue 180.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 49
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$A desigualdade salarial entre homens e mulheres pode ser influenciada por fatores sociais e profissionais.$t$, TRUE,
       $t$Acertou! Diferenças de oportunidades, ocupações, jornadas, responsabilidades de cuidado e discriminação podem contribuir para desigualdades de rendimento.$t$,
       $t$Na realidade, a desigualdade salarial não depende de um único fator. A divisão do trabalho e as oportunidades profissionais também influenciam os rendimentos.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$A desigualdade salarial entre homens e mulheres pode ser influenciada por fatores sociais e profissionais.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$A desigualdade salarial entre homens e mulheres pode ser influenciada por fatores sociais e profissionais.$t$ AND f.titulo = $t$IBGE. Estatísticas de gênero.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

-- 50
INSERT INTO afirmacao (tema_id, enunciado, eh_verdade, explicacao, explicacao_erro)
SELECT (SELECT id FROM tema WHERE nome = 'conhecimento e direitos'), $t$O trabalho doméstico e de cuidado não remunerado é realizado na mesma proporção por mulheres e homens.$t$, FALSE,
       $t$Isso mesmo! Pesquisas do IBGE mostram que, em média, mulheres dedicam mais tempo aos afazeres domésticos e aos cuidados não remunerados.$t$,
       $t$Na verdade, a divisão não é igual. As mulheres costumam dedicar mais horas a essas atividades, o que pode afetar seu tempo disponível para estudo, descanso e trabalho remunerado.$t$
WHERE NOT EXISTS (SELECT 1 FROM afirmacao WHERE enunciado = $t$O trabalho doméstico e de cuidado não remunerado é realizado na mesma proporção por mulheres e homens.$t$);
INSERT INTO afirmacao_fonte (afirmacao_id, fonte_id)
SELECT a.id, f.id FROM afirmacao a, fonte f
WHERE a.enunciado = $t$O trabalho doméstico e de cuidado não remunerado é realizado na mesma proporção por mulheres e homens.$t$ AND f.titulo = $t$IBGE. Pesquisa Nacional por Amostra de Domicílios Contínua — outras formas de trabalho.$t$
  AND NOT EXISTS (SELECT 1 FROM afirmacao_fonte x WHERE x.afirmacao_id = a.id AND x.fonte_id = f.id);

COMMIT;
