-- DeLua: cadastra os indicadores de Dados Sociais (fontes, indicadores e valores por ano).
-- Rode inteiro no DBeaver com Alt+X. Pode rodar de novo: o que já existe é pulado.

-- 1. fontes
INSERT INTO fonte (titulo, instituicao, url, ano) SELECT 'Retratos de Desigualdades de Gênero e Raça — Mercado de trabalho', 'Ipea', 'https://www.ipea.gov.br/portal/categorias/268-retratos-indicadores/retratos-indicadores-mercado-de-trabalho', NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Mercado de trabalho');

INSERT INTO fonte (titulo, instituicao, url, ano) SELECT 'Retratos de Desigualdades de Gênero e Raça — Trabalho doméstico e de cuidados não remunerado', 'Ipea', 'https://www.ipea.gov.br/portal/categorias/270-retratos-indicadores/retratos-indicadores-trabalho-domestico-e-de-cuidados-nao-remunerado', NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Trabalho doméstico e de cuidados não remunerado');

INSERT INTO fonte (titulo, instituicao, url, ano) SELECT '19º Anuário Brasileiro de Segurança Pública', 'Fórum Brasileiro de Segurança Pública', 'https://forumseguranca.org.br/wp-content/uploads/2025/07/anuario-2025.pdf', 2025
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = '19º Anuário Brasileiro de Segurança Pública');

INSERT INTO fonte (titulo, instituicao, url, ano) SELECT 'Relatório Anual Socioeconômico da Mulher (RASEAM) 2025', 'Ministério das Mulheres', 'https://www.gov.br/mulheres/pt-br/central-de-conteudos/noticias/2025/marco/ministerio-das-mulheres-lanca-o-relatorio-anual-socioeconomico-da-mulher-raseam-2025', 2025
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = 'Relatório Anual Socioeconômico da Mulher (RASEAM) 2025');

INSERT INTO fonte (titulo, instituicao, url, ano) SELECT 'Estatísticas de Gênero / PNAD Contínua', 'IBGE', 'https://agenciadenoticias.ibge.gov.br/media/com_mediaibge/arquivos/71016b2eb0a5feb8f7685271b1233db7.pdf', NULL
WHERE NOT EXISTS (SELECT 1 FROM fonte WHERE titulo = 'Estatísticas de Gênero / PNAD Contínua');

-- 2. indicadores (o que é medido)
INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Mercado de trabalho'), 'trabalho', 'Taxa de participação no mercado de trabalho', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Taxa de participação no mercado de trabalho');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Mercado de trabalho'), 'trabalho', 'Trabalho doméstico remunerado', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Trabalho doméstico remunerado');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Mercado de trabalho'), 'trabalho', 'Ocupação em tempo parcial', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Ocupação em tempo parcial');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Mercado de trabalho'), 'trabalho', 'Subutilização da força de trabalho', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Subutilização da força de trabalho');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Mercado de trabalho'), 'trabalho', 'Mulheres ocupadas com carteira assinada', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Mulheres ocupadas com carteira assinada');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Mercado de trabalho'), 'trabalho doméstico e cuidados', 'Fora da força de trabalho por afazeres domésticos e cuidados', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Fora da força de trabalho por afazeres domésticos e cuidados');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Trabalho doméstico e de cuidados não remunerado'), 'trabalho doméstico e cuidados', 'Horas semanais de trabalho doméstico e de cuidados', 'horas/semana'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Horas semanais de trabalho doméstico e de cuidados');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Retratos de Desigualdades de Gênero e Raça — Trabalho doméstico e de cuidados não remunerado'), 'trabalho doméstico e cuidados', 'Realização de trabalho doméstico não remunerado', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Realização de trabalho doméstico não remunerado');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = '19º Anuário Brasileiro de Segurança Pública'), 'violência', 'Vítimas de feminicídio', 'pessoas'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Vítimas de feminicídio');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = '19º Anuário Brasileiro de Segurança Pública'), 'violência', 'Mulheres negras entre as vítimas de feminicídio', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Mulheres negras entre as vítimas de feminicídio');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = '19º Anuário Brasileiro de Segurança Pública'), 'violência', 'Tentativas de feminicídio', 'registros'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Tentativas de feminicídio');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = '19º Anuário Brasileiro de Segurança Pública'), 'violência', 'Registros de stalking contra mulheres', 'registros'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Registros de stalking contra mulheres');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = '19º Anuário Brasileiro de Segurança Pública'), 'violência', 'Registros de violência psicológica contra mulheres', 'registros'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Registros de violência psicológica contra mulheres');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Relatório Anual Socioeconômico da Mulher (RASEAM) 2025'), 'política', 'Candidatas a prefeita eleitas', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Candidatas a prefeita eleitas');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Relatório Anual Socioeconômico da Mulher (RASEAM) 2025'), 'política', 'Candidatas a vereadora eleitas', '%'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Candidatas a vereadora eleitas');

INSERT INTO indicador (fonte_id, categoria, nome, unidade)
SELECT (SELECT id FROM fonte WHERE titulo = 'Estatísticas de Gênero / PNAD Contínua'), 'rendimento', 'Rendimento habitual médio mensal', 'R$'
WHERE NOT EXISTS (SELECT 1 FROM indicador WHERE nome = 'Rendimento habitual médio mensal');

-- 3. valores (um por ano e recorte)
INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Homens, Brasil', 74.3 FROM indicador ind WHERE ind.nome = 'Taxa de participação no mercado de trabalho'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Homens, Brasil');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres, Brasil', 54.0 FROM indicador ind WHERE ind.nome = 'Taxa de participação no mercado de trabalho'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres, Brasil');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres negras', 15.7 FROM indicador ind WHERE ind.nome = 'Trabalho doméstico remunerado'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres negras');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres brancas', 8.7 FROM indicador ind WHERE ind.nome = 'Trabalho doméstico remunerado'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres brancas');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres negras', 33.3 FROM indicador ind WHERE ind.nome = 'Ocupação em tempo parcial'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres negras');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres brancas', 28.0 FROM indicador ind WHERE ind.nome = 'Ocupação em tempo parcial'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres brancas');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Homens negros', 18.9 FROM indicador ind WHERE ind.nome = 'Ocupação em tempo parcial'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Homens negros');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Homens brancos', 15.5 FROM indicador ind WHERE ind.nome = 'Ocupação em tempo parcial'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Homens brancos');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres negras', 24.3 FROM indicador ind WHERE ind.nome = 'Subutilização da força de trabalho'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres negras');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Homens negros', 15.2 FROM indicador ind WHERE ind.nome = 'Subutilização da força de trabalho'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Homens negros');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres brancas', 14.8 FROM indicador ind WHERE ind.nome = 'Subutilização da força de trabalho'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres brancas');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Homens brancos', 9.6 FROM indicador ind WHERE ind.nome = 'Subutilização da força de trabalho'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Homens brancos');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres brancas', 38.2 FROM indicador ind WHERE ind.nome = 'Mulheres ocupadas com carteira assinada'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres brancas');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres negras', 33.9 FROM indicador ind WHERE ind.nome = 'Mulheres ocupadas com carteira assinada'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres negras');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres', 32.7 FROM indicador ind WHERE ind.nome = 'Fora da força de trabalho por afazeres domésticos e cuidados'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2022, 'Mulheres', 21.6 FROM indicador ind WHERE ind.nome = 'Horas semanais de trabalho doméstico e de cuidados'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2022 AND v.recorte = 'Mulheres');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2022, 'Homens', 11.8 FROM indicador ind WHERE ind.nome = 'Horas semanais de trabalho doméstico e de cuidados'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2022 AND v.recorte = 'Homens');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2022, 'Mulheres negras', 22.3 FROM indicador ind WHERE ind.nome = 'Horas semanais de trabalho doméstico e de cuidados'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2022 AND v.recorte = 'Mulheres negras');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2022, 'Mulheres brancas', 20.6 FROM indicador ind WHERE ind.nome = 'Horas semanais de trabalho doméstico e de cuidados'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2022 AND v.recorte = 'Mulheres brancas');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2022, 'Mulheres', 92.5 FROM indicador ind WHERE ind.nome = 'Realização de trabalho doméstico não remunerado'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2022 AND v.recorte = 'Mulheres');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2022, 'Homens', 81.3 FROM indicador ind WHERE ind.nome = 'Realização de trabalho doméstico não remunerado'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2022 AND v.recorte = 'Homens');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Brasil', 1492 FROM indicador ind WHERE ind.nome = 'Vítimas de feminicídio'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Brasil');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Brasil', 63.6 FROM indicador ind WHERE ind.nome = 'Mulheres negras entre as vítimas de feminicídio'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Brasil');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Brasil', 3870 FROM indicador ind WHERE ind.nome = 'Tentativas de feminicídio'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Brasil');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Brasil', 95026 FROM indicador ind WHERE ind.nome = 'Registros de stalking contra mulheres'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Brasil');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Brasil', 51866 FROM indicador ind WHERE ind.nome = 'Registros de violência psicológica contra mulheres'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Brasil');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Brasil', 30.6 FROM indicador ind WHERE ind.nome = 'Candidatas a prefeita eleitas'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Brasil');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Brasil', 6.9 FROM indicador ind WHERE ind.nome = 'Candidatas a vereadora eleitas'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Brasil');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Mulheres', 2778 FROM indicador ind WHERE ind.nome = 'Rendimento habitual médio mensal'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Mulheres');

INSERT INTO indicador_valor (indicador_id, ano, recorte, valor)
SELECT ind.id, 2024, 'Homens', 3533 FROM indicador ind WHERE ind.nome = 'Rendimento habitual médio mensal'
  AND NOT EXISTS (SELECT 1 FROM indicador_valor v WHERE v.indicador_id = ind.id AND v.ano = 2024 AND v.recorte = 'Homens');
