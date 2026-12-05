-- =====================================================================
-- 33rpm — carga da apresentação final
--
-- Os dados que o vídeo usa: 12 clientes, 69 discos com as entradas em
-- estoque, cupons, 177 compras (o gráfico de 10/11/2025 a 15/03/2026 sai
-- delas), as conversas avaliadas do assistente e o log de cada escrita.
--
-- Não foi digitado à mão: é a fotografia da base que as cargas do backend
-- montam pelos serviços, com as regras de negócio aplicadas (CargaAcervo,
-- CargaVendas e CargaAssistente, a partir de backend/src/main/resources/carga/).
-- Gerado com pg_dump --data-only --column-inserts.
--
-- Roda sobre o esquema de db/schema.sql. Apaga os dados de todas as tabelas,
-- menos treinamento_modelo, e grava os da apresentação. Com a base cheia, o
-- backend não refaz as cargas na subida.
--
--   docker compose exec -T db psql -U 33rpm -d 33rpm -v ON_ERROR_STOP=1 < db/carga-apresentacao.sql
--
-- O treino do Vertex AI não vem aqui: o registro aponta para o projeto no
-- Google Cloud. Sem ele, o chat usa o modelo base (ou o modo simulado).
-- =====================================================================

BEGIN;

TRUNCATE administrador, artista, bandeira_cartao, carrinho_item, cartao, categoria, categoria_status, cidade, cliente, cliente_categoria, cupom, disco, disco_categoria, disco_edicao, edicao, endereco, entrada_estoque, estado, formato, fornecedor, genero, gravadora, grupo_precificacao, interacao_assistente, item_pedido, log, motivo_status, notificacao, operacao_log, pagamento_cartao, pedido, pedido_cupom, status_pedido, sugestao_assistente, telefone, tipo_cupom, tipo_telefone, troca, troca_item, validacao_pagamento RESTART IDENTITY CASCADE;

--
-- PostgreSQL database dump
--


-- Dumped from database version 16.15 (Debian 16.15-1.pgdg12+2)
-- Dumped by pg_dump version 16.15 (Debian 16.15-1.pgdg12+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: administrador; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.administrador (id, codigo, nome, email, senha, is_ativo, data_cadastro) VALUES
	(1, 'ADM-000001', 'Thomas Moisés Fernandes', 'admin@33rpm.com.br', '$2a$10$OdScpI4Lh96JNpdPpE0xduE8jv5J1EsbWY5j2plrSLB8I3Rw9wXxu', true, '2026-11-30 19:10:35.779332');


--
-- Data for Name: artista; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.artista (id, nome) VALUES
	(1, 'Amy Winehouse'),
	(2, 'Arctic Monkeys'),
	(3, 'ASAP Rocky'),
	(4, 'Baby Keem'),
	(5, 'Bad Bunny'),
	(6, 'Childish Gambino'),
	(7, 'Clipse'),
	(8, 'Daft Punk'),
	(9, 'Don Toliver'),
	(10, 'Drake'),
	(11, 'Elvis Presley'),
	(12, 'Frank Ocean'),
	(13, 'Fugees'),
	(14, 'Funkadelic'),
	(15, 'Huncho Jack'),
	(16, 'J. Cole'),
	(17, 'J.I.D'),
	(18, 'Jorge Ben'),
	(19, 'Kanye West'),
	(20, 'Kendrick Lamar'),
	(21, 'Kid Cudi'),
	(22, 'Killer Mike'),
	(23, 'Lauryn Hill'),
	(24, 'Massive Attack'),
	(25, 'Metallica'),
	(26, 'Metro Boomin'),
	(27, 'Michael Jackson'),
	(28, 'Migos'),
	(29, 'Nas'),
	(30, 'Nirvana'),
	(31, 'OutKast'),
	(32, 'Pink Floyd'),
	(33, 'Playboi Carti'),
	(34, 'Prince And The Revolution'),
	(35, 'Public Enemy'),
	(36, 'Racionais MC''s'),
	(37, 'Radiohead'),
	(38, 'Rihanna'),
	(39, 'Rita Lee'),
	(40, 'Sade'),
	(41, 'Stevie Wonder'),
	(42, 'System Of A Down'),
	(43, 'SZA'),
	(44, 'Tame Impala'),
	(45, 'The Beach Boys'),
	(46, 'The Jimi Hendrix Experience'),
	(47, 'The Strokes'),
	(48, 'Travis Scott'),
	(49, 'Tyler, The Creator'),
	(50, 'Young Thug');


--
-- Data for Name: bandeira_cartao; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.bandeira_cartao (id, desc_bandeira) VALUES
	(1, 'Visa'),
	(2, 'Mastercard'),
	(3, 'Elo'),
	(4, 'American Express'),
	(5, 'Hipercard'),
	(6, 'Diners Club');


--
-- Data for Name: categoria; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.categoria (id, desc_categoria, tipo) VALUES
	(1, 'Blues', 'genero'),
	(2, 'Classical', 'genero'),
	(3, 'Electronic', 'genero'),
	(4, 'Folk, World, & Country', 'genero'),
	(5, 'Funk / Soul', 'genero'),
	(6, 'Hip Hop', 'genero'),
	(7, 'Jazz', 'genero'),
	(8, 'Latin', 'genero'),
	(9, 'Pop', 'genero'),
	(10, 'Reggae', 'genero'),
	(11, 'Rock', 'genero'),
	(12, 'Stage & Screen', 'genero'),
	(13, 'Acid Rock', 'estilo'),
	(14, 'Aguinaldo', 'estilo'),
	(15, 'Alternative Metal', 'estilo'),
	(16, 'Alternative Rock', 'estilo'),
	(17, 'Art Rock', 'estilo'),
	(18, 'Avantgarde', 'estilo'),
	(19, 'Blues Rock', 'estilo'),
	(20, 'Bomba', 'estilo'),
	(21, 'Boom Bap', 'estilo'),
	(22, 'Cloud Rap', 'estilo'),
	(23, 'Conscious', 'estilo'),
	(24, 'Contemporary R&B', 'estilo'),
	(25, 'Crunk', 'estilo'),
	(26, 'Dance-pop', 'estilo'),
	(27, 'Disco', 'estilo'),
	(28, 'Downtempo', 'estilo'),
	(29, 'Electro', 'estilo'),
	(30, 'Experimental', 'estilo'),
	(31, 'Funk', 'estilo'),
	(32, 'G-Funk', 'estilo'),
	(33, 'Gangsta', 'estilo'),
	(34, 'Groove Metal', 'estilo'),
	(35, 'Grunge', 'estilo'),
	(36, 'Hard Rock', 'estilo'),
	(37, 'Heavy Metal', 'estilo'),
	(38, 'Hip Hop', 'estilo'),
	(39, 'Hip-House', 'estilo'),
	(40, 'House', 'estilo'),
	(41, 'Indie Rock', 'estilo'),
	(42, 'Jazzy Hip-Hop', 'estilo'),
	(43, 'Latin Pop', 'estilo'),
	(44, 'Leftfield', 'estilo'),
	(45, 'Mambo', 'estilo'),
	(46, 'Minneapolis Sound', 'estilo'),
	(47, 'MPB', 'estilo'),
	(48, 'Neo Soul', 'estilo'),
	(49, 'P.Funk', 'estilo'),
	(50, 'Plena', 'estilo'),
	(51, 'Pop Rap', 'estilo'),
	(52, 'Pop Rock', 'estilo'),
	(53, 'Post-Punk', 'estilo'),
	(54, 'Prog Rock', 'estilo'),
	(55, 'Psychedelic', 'estilo'),
	(56, 'Psychedelic Rock', 'estilo'),
	(57, 'Reggae', 'estilo'),
	(58, 'Reggaeton', 'estilo'),
	(59, 'Rhythm & Blues', 'estilo'),
	(60, 'Rock & Roll', 'estilo'),
	(61, 'Salsa', 'estilo'),
	(62, 'Samba', 'estilo'),
	(63, 'Soul', 'estilo'),
	(64, 'Soundtrack', 'estilo'),
	(65, 'Speed Metal', 'estilo'),
	(66, 'Synth-pop', 'estilo'),
	(67, 'Thrash', 'estilo'),
	(68, 'Trap', 'estilo'),
	(69, 'Trip Hop', 'estilo'),
	(70, 'Vocal', 'estilo');


--
-- Data for Name: genero; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.genero (id, desc_genero) VALUES
	(1, 'Feminino'),
	(2, 'Masculino'),
	(3, 'Prefiro não informar');


--
-- Data for Name: cliente; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.cliente (id, codigo, nome, email, cpf, data_nascimento, senha, ranking, is_ativo, genero_id, data_cadastro) VALUES
	(1, 'CLI-000001', 'Ana Paula Ribeiro', 'ana.ribeiro@email.com', '12345678901', '1991-03-14', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 5, true, 1, '2026-11-30 19:10:35.630669'),
	(2, 'CLI-000002', 'Bruno Tavares', 'bruno.tavares@email.com', '98765432100', '1985-07-02', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 3, true, 2, '2026-11-30 19:10:35.630669'),
	(3, 'CLI-000003', 'Carla Nogueira', 'carla.nogueira@email.com', '45678912300', '1998-11-30', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 1, false, 1, '2026-11-30 19:10:35.630669'),
	(4, 'CLI-000004', 'Diego Ferraz', 'diego.ferraz@email.com', '74185296300', '1979-09-08', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 4, true, 2, '2026-11-30 19:10:35.630669'),
	(5, 'CLI-000005', 'Eduarda Lins', 'eduarda.lins@email.com', '15975385200', '2000-01-22', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 2, true, 3, '2026-11-30 19:10:35.630669'),
	(6, 'CLI-000006', 'Felipe Andrade', 'felipe.andrade@email.com', '36925814700', '1993-05-17', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 3, true, 2, '2026-11-30 19:10:35.630669'),
	(7, 'CLI-000007', 'Gabriela Moura', 'gabriela.moura@email.com', '25836914700', '1988-12-03', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 4, true, 1, '2026-11-30 19:10:35.630669'),
	(8, 'CLI-000008', 'Henrique Saraiva', 'henrique.saraiva@email.com', '14725836900', '1975-02-26', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 2, true, 2, '2026-11-30 19:10:35.630669'),
	(9, 'CLI-000009', 'Isabela Torres', 'isabela.torres@email.com', '96385274100', '2001-08-09', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 5, true, 1, '2026-11-30 19:10:35.630669'),
	(10, 'CLI-000010', 'João Pedro Martins', 'joao.martins@email.com', '85274196300', '1996-04-21', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 1, true, 2, '2026-11-30 19:10:35.630669'),
	(11, 'CLI-000011', 'Larissa Campos', 'larissa.campos@email.com', '74196385200', '1984-10-11', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 3, true, 1, '2026-11-30 19:10:35.630669'),
	(12, 'CLI-000012', 'Marcelo Vieira', 'marcelo.vieira@email.com', '63852741900', '1990-06-30', '$2a$10$B25D14KPD6uMMxX2TrRspOsLF1MmPywKffulpHevhS4Q3rNT8Z78W', 4, true, 3, '2026-11-30 19:10:35.630669');


--
-- Data for Name: formato; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.formato (id, nome, descricao, altura, largura, profundidade, peso) VALUES
	(1, 'LP', '12", 33⅓ RPM', 31.50, 31.50, 0.50, 250),
	(2, '2xLP', 'Duplo 12", 33⅓ RPM', 31.50, 31.50, 1.00, 480),
	(3, '3xLP', 'Triplo 12", 33⅓ RPM', 31.50, 31.50, 1.50, 700),
	(4, 'EP', '12", 45 RPM', 31.50, 31.50, 0.40, 230),
	(5, 'Single', '7", 45 RPM', 17.80, 17.80, 0.30, 110);


--
-- Data for Name: gravadora; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.gravadora (id, nome) VALUES
	(1, '300 Entertainment / YSL'),
	(2, 'American Recordings'),
	(3, 'AWGE / Interscope'),
	(4, 'Boominati Worldwide'),
	(5, 'Boominati Worldwide / Republic'),
	(6, 'Boys Don''t Cry'),
	(7, 'Cactus Jack / Atlantic'),
	(8, 'Cactus Jack / Epic'),
	(9, 'Cactus Jack / Quality Control'),
	(10, 'Capitol'),
	(11, 'Cash Money / Epic'),
	(12, 'Circa / Virgin'),
	(13, 'Columbia'),
	(14, 'Cosa Nostra'),
	(15, 'Def Jam'),
	(16, 'Def Jam Recordings'),
	(17, 'DGC / Sub Pop'),
	(18, 'Domino'),
	(19, 'Domino Recording Co.'),
	(20, 'Dream On / G.O.O.D. Music'),
	(21, 'Dreamville / Interscope'),
	(22, 'Dreamville / Roc Nation'),
	(23, 'Elektra'),
	(24, 'Epic'),
	(25, 'Fiction / Island'),
	(26, 'Glassnote'),
	(27, 'Glassnote Records'),
	(28, 'GOOD Music / Def Jam'),
	(29, 'Grand Hustle / Epic'),
	(30, 'Harvest / EMI'),
	(31, 'Island'),
	(32, 'LaFace / Arista'),
	(33, 'Loma Vista Recordings'),
	(34, 'Modular Recordings'),
	(35, 'Parlophone'),
	(36, 'pgLang / Columbia'),
	(37, 'Philips'),
	(38, 'Quality Control / Motown'),
	(39, 'RCA'),
	(40, 'RCA / Polo Grounds'),
	(41, 'RCA Victor'),
	(42, 'Rimas Entertainment'),
	(43, 'Roc Nation'),
	(44, 'Roc-A-Fella'),
	(45, 'Roc-A-Fella / Def Jam'),
	(46, 'Ruffhouse / Columbia'),
	(47, 'Som Livre'),
	(48, 'Tamla'),
	(49, 'Top Dawg / RCA'),
	(50, 'Top Dawg Entertainment / Interscope'),
	(51, 'Track Record'),
	(52, 'Virgin'),
	(53, 'Warner Bros.'),
	(54, 'Westbound'),
	(55, 'Westbury Road Entertainment');


--
-- Data for Name: grupo_precificacao; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.grupo_precificacao (id, nome, margem_lucro) VALUES
	(1, 'Lançamento', 85.00),
	(2, 'Catálogo', 60.00),
	(3, 'Importado', 110.00),
	(4, 'Clássico', 70.00),
	(5, 'Promocional', 35.00);


--
-- Data for Name: disco; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.disco (id, codigo, artista_id, gravadora_id, grupo_precificacao_id, formato_id, genero_principal_id, titulo, ano_lancamento, codigo_catalogo, codigo_barras, numero_faixas, duracao, descricao, altura, largura, profundidade, peso, capa_url, capa_miniatura_url, preco_venda, autorizacao_gerente, estoque, is_ativo, embedding, data_cadastro) VALUES
	(6, 'DSC-000006', 20, 50, 2, 2, 6, 'To Pimp A Butterfly', '2015-01-01', 'TDE-0002-LP', '7891123456811', 16, '78:51', 'Kendrick Lamar mistura jazz, funk e spoken word numa obra densa sobre raça e identidade nos Estados Unidos. A duração estendida das faixas pede o formato duplo, com gatefold que traz as letras impressas. Um dos discos mais discutidos do hip hop na década de 2010.', 31.50, 31.50, 1.00, 470, 'https://i.discogs.com/8ZD7MZypmyxuliTV-Czyy03rA9ou2E-BL2rhIFTLUlk/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTY3ODEy/ODYtMTU4NjA5MTU4/OC04ODQ5LmpwZWc.jpeg', 'https://i.discogs.com/DLLwBajeE5HO1FICW8LDkw5OVdP2_v0yDI1k9VtajXI/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTY3ODEy/ODYtMTU4NjA5MTU4/OC04ODQ5LmpwZWc.jpeg', 369.00, NULL, 10, true, NULL, '2026-11-30 19:11:00.206103'),
	(50, 'DSC-000050', 4, 36, 2, 2, 6, 'The Melodic Blue', '2021-01-01', 'MELODICBLUE-2412268', '7891123457035', 16, '53:33', 'Álbum de estreia de Baby Keem pela pgLang, com beats que trocam de direção no meio das faixas. A tiragem em vinil colorido acompanha o encarte original. As participações de Kendrick Lamar renderam ao disco um Grammy de melhor performance de rap.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/-InboBpaeCX6nzm64ZqsERwVmYudimKVEd3JySjyNRY/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIwMTgz/OTkyLTE2Mzg5Njk0/OTEtMTUwNi5qcGVn.jpeg', 'https://i.discogs.com/DoxMAay-QIgOkLBqBenaW6o8_-GBz0GF3uNDyW5SiII/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIwMTgz/OTkyLTE2Mzg5Njk0/OTEtMTUwNi5qcGVn.jpeg', 359.00, NULL, 11, true, NULL, '2026-11-30 19:11:00.206103'),
	(3, 'DSC-000003', 27, 24, 4, 1, 5, 'Thriller', '1982-01-01', 'EPIC-38112', '7891123456804', 9, '42:19', 'O disco mais vendido da história do pop, com produção de Quincy Jones e faixas que ainda tocam em pistas de dança até hoje. Esta prensagem reproduz o layout original de capa e encarte da Epic. Um item essencial para qualquer coleção que passe por Michael Jackson.', 31.50, 31.50, 0.40, 250, '/images/capas/thriller.jpg', NULL, 229.00, NULL, 19, true, NULL, '2026-11-30 19:11:00.206103'),
	(17, 'DSC-000017', 26, 5, 3, 2, 6, 'Heroes & Villains', '2022-01-01', 'BMW-22HV002', '0060254789013', 15, '53:57', 'Segundo álbum solo de Metro Boomin, com uma lista de participações que passa por Travis Scott, Future e The Weeknd. A prensagem importada em vinil duplo mantém o gatefold da edição americana. Um disco que consolidou o produtor como nome de peso fora dos créditos de estúdio.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/n21h0GO52Iw6d_vhdqXdAi3H5jlkSBf8kp4yYsaVDaU/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI1MzUx/MDIxLTE3NTQwMDEz/NjgtNTExMS5qcGVn.jpeg', 'https://i.discogs.com/hBP1fLzfjbEux-lvxHZlAwGyQYz8-fPtVCXlhQ4vlx0/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI1MzUx/MDIxLTE3NTQwMDEz/NjgtNTExMS5qcGVn.jpeg', 369.00, NULL, 6, true, NULL, '2026-11-30 19:11:00.206103'),
	(29, 'DSC-000029', 19, 45, 2, 1, 6, 'Graduation', '2007-01-01', 'DEF-0601811', '7891123456897', 13, '52:09', 'Terceiro disco de Kanye West marca a virada do rapper para produções mais eletrônicas e influenciadas por rock de estádios. O gatefold desta reedição traz as ilustrações de Takashi Murakami usadas na capa original. Um divisor de águas entre o Kanye de Late Registration e a fase mais pop dos discos seguintes.', 31.50, 31.50, 0.60, 320, 'https://i.discogs.com/ZGCZsgTZlSxAbspOky80WD6jI_tc6zoJuXfqZAEWYkI/rs:fit/g:sm/q:90/h:537/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTEwNjY2/MDEtMTYzMjU2Nzcx/Mi0xNTg2LnBuZw.jpeg', 'https://i.discogs.com/-iyDPlWlmsbQakNdM0GiYCT6oYZCmxjpKSDmSmlT0JI/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTEwNjY2/MDEtMTYzMjU2Nzcx/Mi0xNTg2LnBuZw.jpeg', 309.00, NULL, 6, true, NULL, '2026-11-30 19:11:00.206103'),
	(5, 'DSC-000005', 32, 30, 4, 1, 11, 'The Dark Side Of The Moon', '1973-01-01', 'HAR-SHVL804', '7891123456828', 10, '42:59', 'Um dos discos mais ouvidos do rock progressivo, gravado pelo Pink Floyd nos estúdios Abbey Road. A remasterização preservada nesta prensagem mantém a dinâmica original entre os efeitos sonoros e os instrumentos. Peça central para quem estuda a história do álbum conceitual.', 31.50, 31.50, 0.50, 280, 'https://i.discogs.com/mwWMy1jLJhX7BGUigOAzbMQjmN6y2a9ppdzulDAUYSU/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE4NzMw/MTMtMTQ3MTEwMDM4/MS0zMDIyLmpwZWc.jpeg', 'https://i.discogs.com/3E0sabyyOSAx9e4wHdlBP7v31SDWvPooA3nAh_rqaB8/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE4NzMw/MTMtMTQ3MTEwMDM4/MS0zMDIyLmpwZWc.jpeg', 299.00, NULL, 18, true, NULL, '2026-11-30 19:11:00.206103'),
	(13, 'DSC-000013', 45, 10, 4, 1, 11, 'Pet Sounds', '1966-01-01', 'CAP-T2458', '7891123457276', 13, '35:01', 'Disco em que Brian Wilson levou os Beach Boys do surf rock para arranjos de estúdio com cordas, sopros e até campainha de bicicleta. O LP abre com “Wouldn''t It Be Nice” e passa por “God Only Knows”, que Paul McCartney costuma citar entre suas canções favoritas. Serviu de estímulo direto para o Sgt. Pepper''s dos Beatles.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/yHDkZ0vAaV15mObTKnLtK1QZM8Hnp6EGrMUhKHS3PpE/rs:fit/g:sm/q:90/h:598/w:598/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTEzNTQ0/NzktMTM0NjM4NzAy/Ny00Nzc0LmpwZWc.jpeg', 'https://i.discogs.com/3afSa_9cDCrwkB6Al8uxLzSk0GI_4oYNDe8Drr89_tk/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTEzNTQ0/NzktMTM0NjM4NzAy/Ny00Nzc0LmpwZWc.jpeg', 289.00, NULL, 9, true, NULL, '2026-11-30 19:11:00.206103'),
	(37, 'DSC-000037', 25, 23, 4, 2, 11, 'Metallica', '1991-01-01', 'METALLICA-6651', '7891123457098', 12, '62:16', 'O disco homônimo de 1991, conhecido como Black Album, marcou a virada do Metallica para um som mais direto e de produção limpa. A remasterização em vinil duplo separa as faixas com folga de sulco, o que melhora o grave. Um dos álbuns de metal mais vendidos da história.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/0QSPrbxUSY2NPjUj47VQ4zyAbK8S8SiAnxDnil5LPoc/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM4MTk4/OC0xNjIxMDEyMzY3/LTY2OTguanBlZw.jpeg', 'https://i.discogs.com/MXUvXNMvpbu4GR5nzrHOKULq2i4NnLfkAET8vwqOM2U/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM4MTk4/OC0xNjIxMDEyMzY3/LTY2OTguanBlZw.jpeg', 329.00, NULL, 15, true, NULL, '2026-11-30 19:11:00.206103'),
	(8, 'DSC-000008', 29, 13, 4, 1, 6, 'Illmatic', '1994-01-01', 'COL-C57684', '7891123457351', 10, '39:39', 'Estreia de Nas, aos vinte anos, contando a vida no conjunto habitacional de Queensbridge sobre batidas de DJ Premier, Pete Rock, Q-Tip e Large Professor. O LP tem só dez faixas, entre elas “N.Y. State Of Mind” e “The World Is Yours”. É apontado com frequência como o melhor álbum de rap de todos os tempos.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/wrbuutLseZDQSdcRIKF9dK1k-K00qs08bHHqr-bZ0p8/rs:fit/g:sm/q:90/h:593/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM5MjYw/NC0xNjk2MDg5NjAw/LTY2MTcuanBlZw.jpeg', 'https://i.discogs.com/1GrA9UIHGuydnr9LlBMIP0lKySfmeU9-apaiVvbImmc/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM5MjYw/NC0xNjk2MDg5NjAw/LTY2MTcuanBlZw.jpeg', 289.00, NULL, 12, true, NULL, '2026-11-30 19:11:00.206103'),
	(63, 'DSC-000063', 48, 29, 3, 2, 6, 'Rodeo', '2015-01-01', 'EPIC-R15LP2', '0889854021479', 14, '65:57', 'Álbum de estreia de Travis Scott, com produção que aproxima trap e rock psicodélico, num som que o artista aprofundaria nos discos seguintes. A tiragem importada em vinil colorido segue o encarte duplo original. Participações de Kanye West, Toro y Moi e The Weeknd marcam a lista de faixas.', 31.50, 31.50, 1.00, 490, 'https://i.discogs.com/IvgsheLssaAfZNjFGiQK1k59Hzw4NYJ6F_sackrd9H0/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMyNjAz/MDI4LTE3MzQ1NTQ0/NDEtOTQ2NC5wbmc.jpeg', 'https://i.discogs.com/6ZseCJ7Lz0DQQJdGCnQmhPh75JazwyBg43bn_W5OIaE/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMyNjAz/MDI4LTE3MzQ1NTQ0/NDEtOTQ2NC5wbmc.jpeg', 379.00, NULL, 5, true, NULL, '2026-11-30 19:11:00.206103'),
	(57, 'DSC-000057', 19, 44, 3, 2, 6, 'Late Registration', '2005-01-01', 'RAF-B0004813-01', '7891123457184', 21, '69:57', 'Segundo álbum de Kanye West, produzido em parceria com Jon Brion, que levou cordas e arranjos de orquestra para os samples de soul. O vinil duplo acomoda as vinte e uma faixas, com os interlúdios e o remix de “Diamonds From Sierra Leone” com Jay-Z. “Gold Digger” passou dez semanas no topo da parada americana.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/VaGAJ7bFhiP1JY5nrQDFGGw2mmbU7OH0xm_j9msSaNM/rs:fit/g:sm/q:90/h:592/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ5NDE2/OS0xNTAxMjY5NDM1/LTMxNzIuanBlZw.jpeg', 'https://i.discogs.com/Y-UsRK0aJQvsfXUbUTcJSDXMbmK0WENvEMvML0JgiBk/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ5NDE2/OS0xNTAxMjY5NDM1/LTMxNzIuanBlZw.jpeg', 399.00, NULL, 8, true, NULL, '2026-11-30 19:11:00.206103'),
	(52, 'DSC-000052', 16, 22, 2, 2, 6, '2014 Forest Hills Drive', '2014-01-01', 'FORESTHILLS-767810', '7891123457084', 13, '64:39', 'Terceiro disco de J. Cole, gravado sem nenhuma participação e todo produzido por ele mesmo. O título vem do endereço da casa onde cresceu, em Fayetteville. A reprensagem dupla mantém o encarte com as letras impressas.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/Dnt3OZd8WjOubOKc9tYU7KUIcEICuk8m-3jIccIo5xw/rs:fit/g:sm/q:90/h:600/w:595/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTY0MDE3/ODgtMTU1OTU4ODIx/Ni0yMjExLmpwZWc.jpeg', 'https://i.discogs.com/1h_3_u7xJi59-BA0wc29j_aZv_MH9Ze--Hz7r2Ie9Y8/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTY0MDE3/ODgtMTU1OTU4ODIx/Ni0yMjExLmpwZWc.jpeg', 339.00, NULL, 12, true, NULL, '2026-11-30 19:11:00.206103'),
	(16, 'DSC-000016', 8, 13, 3, 2, 3, 'Random Access Memories', '2013-01-01', 'COL-88883716861', '7891123457221', 13, '74:30', 'Último álbum de estúdio do Daft Punk, gravado com músicos de verdade em vez de samples, em homenagem à música dos anos 1970 e 1980. A prensagem dupla reúne Nile Rodgers, Pharrell Williams, Giorgio Moroder e Julian Casablancas nas treze faixas. Venceu o Grammy de álbum do ano, e “Get Lucky” foi o hit do verão de 2013.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/IR6_z_1KUErO-OORqXG2_MJhqWxsaPxYRi-hOLLdHic/rs:fit/g:sm/q:90/h:592/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ1NzAz/NjYtMTc0OTM3MjMx/Ny0xODg1LmpwZWc.jpeg', 'https://i.discogs.com/rqE3sfigR3-tErFq1l1AV_4XYDHpjNV6PwD0EcENccM/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ1NzAz/NjYtMTc0OTM3MjMx/Ny0xODg1LmpwZWc.jpeg', 429.00, NULL, 5, true, NULL, '2026-11-30 19:11:00.206103'),
	(31, 'DSC-000031', 24, 12, 3, 2, 3, 'Mezzanine', '1998-01-01', 'CIR-WBRLP4', '7891123457368', 11, '63:29', 'Terceiro álbum do Massive Attack, mais sombrio que os anteriores, trocando o trip-hop ensolarado por guitarras e baixos pesados. O vinil duplo traz “Angel”, “Inertia Creeps” e “Teardrop”, cantada por Elizabeth Fraser, do Cocteau Twins. “Teardrop” virou a abertura da série House.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/t2cOvgvzOqKzSFab55cHspWHl5IgiVpbPtLgyzwYmxI/rs:fit/g:sm/q:90/h:596/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTY1MzAt/MTYxNTMwMzUzMi01/NDI0LmpwZWc.jpeg', 'https://i.discogs.com/5go27kBMbECg5vxeDtiCCHfy7xcYWdNU8AIOa-9IR6U/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTY1MzAt/MTYxNTMwMzUzMi01/NDI0LmpwZWc.jpeg', 389.00, NULL, 6, true, NULL, '2026-11-30 19:11:00.206103'),
	(18, 'DSC-000018', 41, 48, 4, 2, 5, 'Songs In The Key Of Life', '1976-01-01', 'TAM-T13340C2', '7891123457306', 21, '104:38', 'Álbum duplo que Stevie Wonder levou dois anos para gravar, cruzando soul, funk, jazz e música africana. Vem com o compacto extra de quatro faixas da edição original e reúne “Sir Duke”, “I Wish”, “Isn''t She Lovely” e “Pastime Paradise”, sampleada por Coolio em “Gangsta''s Paradise”. Venceu o Grammy de álbum do ano.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/YzhtLts7LkthVlFHqcaq5ZNZ59GEwslZA9KCw556CSc/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM1NTIz/My0xNDI2MTY2MTc0/LTkwODYuanBlZw.jpeg', 'https://i.discogs.com/LjKQ4PfBS-M-uA-W3zOKTlnrh0W_WgnZf7cXAtZ-aLM/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM1NTIz/My0xNDI2MTY2MTc0/LTkwODYuanBlZw.jpeg', 379.00, NULL, 8, true, NULL, '2026-11-30 19:11:00.206103'),
	(38, 'DSC-000038', 6, 27, 2, 2, 5, 'Awaken, My Love!', '2016-01-01', 'GLS-2521', '7891123456866', 11, '57:57', 'Childish Gambino troca o rap dos discos anteriores por funk e soul psicodélico, numa homenagem clara a Funkadelic. O encarte gatefold do vinil duplo traz o mesmo clima visual da capa, com Donald Glover em tons esverdeados. Um disco que surpreendeu quem esperava outro álbum de hip hop.', 31.50, 31.50, 0.90, 460, 'https://i.discogs.com/ntpLgSprFAaAUdPEcdkdjuTv1dCPVp7Hp2T5Cwqi-HU/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIxMzUw/MTg4LTE2Mzk1MDQ5/NDgtNDcwNS5qcGVn.jpeg', 'https://i.discogs.com/Nw037wPFLZWXe6PA7Nzf5-_bJaXTaevr8ZSEH0sdOIc/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIxMzUw/MTg4LTE2Mzk1MDQ5/NDgtNDcwNS5qcGVn.jpeg', 319.00, NULL, 5, true, NULL, '2026-11-30 19:11:00.206103'),
	(30, 'DSC-000030', 44, 25, 2, 2, 3, 'The Slow Rush', '2020-01-01', 'FIC-0846007', '7891123457238', 12, '56:52', 'Quarto álbum do Tame Impala, em que Kevin Parker gira em torno da passagem do tempo com camadas de sintetizador, disco e psicodelia. O vinil duplo acompanha a capa da sala tomada pela areia do deserto. Chegou cinco anos depois de Currents, com “Lost In Yesterday” e “Borderline” entre os destaques.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/Rja7_7blskVR_XOqWOHM86knN5klPWfbwursgM9bSaQ/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE0Nzgz/ODIyLTE1ODE2MjEy/MjEtODc1NC5qcGVn.jpeg', 'https://i.discogs.com/5zdf0O5FnXaawlSncjEes0KC1cAPdeej6WdeKiph22U/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE0Nzgz/ODIyLTE1ODE2MjEy/MjEtODc1NC5qcGVn.jpeg', 369.00, NULL, 12, true, NULL, '2026-11-30 19:11:00.206103'),
	(54, 'DSC-000054', 34, 53, 4, 1, 11, 'Purple Rain', '1984-01-01', 'WB-25110-1', '7891123457320', 9, '43:50', 'Trilha do filme de mesmo nome, com Prince e a banda The Revolution misturando funk, rock e pop de sintetizador. O LP tem “Let''s Go Crazy”, “When Doves Cry” e a faixa-título, gravada ao vivo num show em Minneapolis. Passou 24 semanas no topo da parada americana.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/mSIjl1G4gAdx2xw9iLG1fBmNPLz_5GNo0bLqeWyDMh4/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE5NDAy/MS0xMzM1NDAwMjg5/LmpwZWc.jpeg', 'https://i.discogs.com/5V--CGA7V4wulxts-n_rMBEsMXglMBHo6DNIFvH5NNg/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE5NDAy/MS0xMzM1NDAwMjg5/LmpwZWc.jpeg', 289.00, NULL, 11, true, NULL, '2026-11-30 19:11:00.206103'),
	(36, 'DSC-000036', 28, 38, 3, 3, 6, 'Culture II', '2018-01-01', 'CULTURE2-1328530', '7891123457105', 24, '105:02', 'Sequência de Culture com vinte e quatro faixas, o que exigiu prensagem tripla para caber sem perder qualidade de áudio. Produções de Metro Boomin, Pharrell e Kanye West se alternam ao longo do disco. Um retrato do auge comercial do trio de Atlanta.', 31.50, 31.50, 1.50, 700, 'https://i.discogs.com/IWoWNdJMGr0WkCfk1A5a0d1n2LHtLx9ZD-mw6E6KGkY/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTExNTk4/MDYxLTE1MzA3MTcx/NjYtNjU3NS5qcGVn.jpeg', 'https://i.discogs.com/IKt3ozkyQgT2F-DgZ-8RZzJlN1R4wZAPXlXsHFMAcdw/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTExNTk4/MDYxLTE1MzA3MTcx/NjYtNjU3NS5qcGVn.jpeg', 479.00, NULL, 8, true, NULL, '2026-11-30 19:11:00.206103'),
	(56, 'DSC-000056', 5, 42, 3, 2, 3, 'Un Verano Sin Ti', '2022-01-01', 'RIM-2022UVST', '6061234567892', 23, '81:14', 'Bad Bunny expande o reggaeton para o pop e para ritmos caribenhos como bomba e plena, num disco que dominou as paradas globais. A prensagem em vinil duplo importado segue o gatefold da edição internacional. Ainda sem saída de estoque nesta loja, apesar da procura constante pelo título.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/AVfnmTckGhWNpTOluDOLMqAXo-lwDuK8RK-zRw7DjUo/rs:fit/g:sm/q:90/h:528/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI0MTEy/NTIwLTE2NjE2NTUx/ODQtMTg3NC5qcGVn.jpeg', 'https://i.discogs.com/sdGdZU0Qy2xyUPxZDZnqR95MWhBROvzF4Ox2bTCURpI/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI0MTEy/NTIwLTE2NjE2NTUx/ODQtMTg3NC5qcGVn.jpeg', 399.00, NULL, 11, true, NULL, '2026-11-30 19:11:00.206103'),
	(62, 'DSC-000062', 46, 51, 4, 1, 11, 'Are You Experienced', '1967-01-01', 'TRK-612001', '7891123457283', 11, '36:57', 'Estreia de Jimi Hendrix com Noel Redding e Mitch Mitchell, gravada em Londres, com distorção e microfonia que mudaram o jeito de tocar guitarra. Esta é a sequência britânica original, com “Foxy Lady”, “Manic Depression”, “Red House” e “Fire”. Está na raiz do rock pesado do acervo, de Metallica a Nirvana.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/2-7PGO_kBzci2lp_uafKMXvnH7gbXI0F9knTOUBtay4/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTk5MzAy/OC0xNTc2MzMzMjAx/LTg1MzAuanBlZw.jpeg', 'https://i.discogs.com/PEJk9NNJr6YT1kDM-pfakByScVSHcBO2I970gAZ2gI0/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTk5MzAy/OC0xNTc2MzMzMjAx/LTg1MzAuanBlZw.jpeg', 289.00, NULL, 5, true, NULL, '2026-11-30 19:11:00.206103'),
	(65, 'DSC-000065', 1, 31, 2, 1, 5, 'Back To Black', '2006-01-01', 'ISL-1713041', '7891123457382', 11, '34:54', 'Segundo álbum de Amy Winehouse, produzido por Mark Ronson e Salaam Remi, com a sonoridade dos grupos femininos dos anos 1960 e a banda Dap-Kings. O LP traz “Rehab”, “You Know I''m No Good” e a faixa-título. Venceu o Grammy de melhor álbum vocal pop e rendeu a ela cinco estatuetas numa só noite.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/syRCX8NaLwK2SMk8X6TVU_DWc8RRqE4b-tebAQ6kVH4/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTgyNTQz/OC0xNjE3ODE0NDI2/LTU1MjUuanBlZw.jpeg', 'https://i.discogs.com/DuKy3w8RRr4n2RI9uoxxrmPu13MH2NhFcQmebg-EsZg/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTgyNTQz/OC0xNjE3ODE0NDI2/LTU1MjUuanBlZw.jpeg', 279.00, NULL, 13, true, NULL, '2026-11-30 19:11:00.206103'),
	(14, 'DSC-000014', 15, 9, 3, 1, 6, 'Huncho Jack, Jack Huncho', '2017-01-01', 'HUNCHOJACK-1545493', '7891123457077', 13, '41:27', 'Projeto conjunto de Travis Scott e Quavo, gravado no intervalo entre os discos solo dos dois. A prensagem importada em vinil colorido segue a arte original da Cactus Jack. Trap de produção densa, com os dois se revezando nos refrões.', 31.50, 31.50, 0.50, 280, 'https://i.discogs.com/6TxdxxjP2p7UI8LDTvF-HVj26dinC_8tJH8kf2YA26M/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTExMzE1/MzY3LTE1ODQxMzAy/MDUtMTc1NC5qcGVn.jpeg', 'https://i.discogs.com/f4SfLUW5C6vfoLHCTE0EVtrjB__A6GAsNuuPq3Zf_pE/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTExMzE1/MzY3LTE1ODQxMzAy/MDUtMTc1NC5qcGVn.jpeg', 379.00, NULL, 9, true, NULL, '2026-11-30 19:11:00.206103'),
	(19, 'DSC-000019', 38, 55, 3, 1, 6, 'Anti', '2016-01-01', 'WBR-2016-LP', '0602557193281', 13, '43:50', 'Rihanna abandona as fórmulas de hit single para um disco mais introspectivo, gravado ao longo de anos de sessões dispersas. A prensagem em vinil translúcido acompanha o encarte com as letras completas. Um ponto de virada na carreira da artista.', 31.50, 31.50, 0.50, 290, 'https://i.discogs.com/mg1yxMcWPITNIRcd0KTbwybqqqJ_tWDAeG5OBOAS1Cw/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTgwNDkx/NTAtMTQ1NDE2ODc0/OC0yNjI1LmpwZWc.jpeg', 'https://i.discogs.com/gqFojgF3eXHh2AZSXE5fpJrgoR6VvB7jZn8xYfPHwcE/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTgwNDkx/NTAtMTQ1NDE2ODc0/OC0yNjI1LmpwZWc.jpeg', 359.00, NULL, 5, true, NULL, '2026-11-30 19:11:00.206103'),
	(27, 'DSC-000027', 25, 23, 4, 1, 11, 'Ride The Lightning', '1984-01-01', 'ELK-60396', '7891123456835', 8, '46:58', 'Segundo disco do Metallica, ainda dentro do thrash metal mais cru da banda antes do estouro comercial. A prensagem nacional segue o encarte clássico da Elektra, sem alterações de faixa. Recomendado para quem busca o metal oitentista em sua forma mais direta.', 31.50, 31.50, 0.40, 260, 'https://i.discogs.com/h1yENH5BKaZ5b56zwsmWj0H7WjmUfRVLqT0y-ONqyfU/rs:fit/g:sm/q:90/h:600/w:598/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM3NzQ2/NC0xNzUzNTMwNjEz/LTExNzYuanBlZw.jpeg', 'https://i.discogs.com/FVh5oI_zt6hbb7uTx_Vr09ziPk6rksRUPE2rITpl8N0/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM3NzQ2/NC0xNzUzNTMwNjEz/LTExNzYuanBlZw.jpeg', 259.00, NULL, 10, true, NULL, '2026-11-30 19:11:00.206103'),
	(41, 'DSC-000041', 19, 28, 3, 2, 6, 'My Beautiful Dark Twisted Fantasy', '2010-01-01', 'GOOD-0602527', '0602527730951', 14, '68:23', 'Quinto disco de Kanye West é considerado por muita gente o ápice de sua fase de produção mais orquestral e maximalista. A prensagem importada em vinil duplo mantém o gatefold com a arte de George Condo. Participações de Rick Ross, Nicki Minaj e Bon Iver reforçam o caráter coletivo do projeto.', 31.50, 31.50, 1.00, 500, 'https://i.discogs.com/3RRJgAX-aSq0JB4tAZBpdWQezFQPiDauBE9eV0uhEAM/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI1NTkx/NTItMTczMTcxMzky/OC01OTQ0LmpwZWc.jpeg', 'https://i.discogs.com/5HSWaCap9BqOtqSxnOKWA1YmoU2vBvhHNe8CB4P5L74/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI1NTkx/NTItMTczMTcxMzky/OC01OTQ0LmpwZWc.jpeg', 429.00, NULL, 3, true, NULL, '2026-11-30 19:11:00.206103'),
	(42, 'DSC-000042', 26, 4, 3, 1, 6, 'Not All Heroes Wear Capes', '2018-01-01', 'BMW-71234', '0060254712349', 13, '44:18', 'Primeiro álbum solo de Metro Boomin reúne parceiros de longa data como 21 Savage, Travis Scott e Kodak Black sob sua produção característica. A prensagem importada segue o encarte simples da edição americana. Um retrato do trap de produtor que marcou o final dos anos 2010.', 31.50, 31.50, 0.40, 260, 'https://i.discogs.com/Jqu3KIN38JhzhDbC97NzhZ9e-tlFZ8R7v9ZD9UVe-co/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIyMjc2/NDQxLTE2NDU2MzU1/MzAtOTE4Mi5qcGVn.jpeg', 'https://i.discogs.com/9Tmv9Xs5QDQL0-P1xP_pV20jcCq9mIQccee91Wk1g0o/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIyMjc2/NDQxLTE2NDU2MzU1/MzAtOTE4Mi5qcGVn.jpeg', 359.00, NULL, 4, false, NULL, '2026-11-30 19:11:00.206103'),
	(58, 'DSC-000058', 14, 54, 3, 1, 11, 'Maggot Brain', '1971-01-01', 'WB-2007', '7891123457290', 7, '36:04', 'Terceiro álbum do Funkadelic, de George Clinton, que abre com os dez minutos de solo de Eddie Hazel na faixa-título. Clinton pediu que ele tocasse como se tivesse acabado de saber da morte da mãe. O LP mistura funk, soul e rock psicodélico em sete faixas e é a referência mais direta de Awaken, My Love!, de Childish Gambino.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/5mf7pC4PfhXikjlHAxOB7mPS7gEjqOJN8tS5--G_yyE/rs:fit/g:sm/q:90/h:600/w:591/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTc3MzU4/Ny0xMjUyNTkzNTcx/LmpwZWc.jpeg', 'https://i.discogs.com/XYslpwura5SFFMViMsPc0BMVaK0ZLEzpmRPXF0tLsSg/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTc3MzU4/Ny0xMjUyNTkzNTcx/LmpwZWc.jpeg', 319.00, NULL, 8, true, NULL, '2026-11-30 19:11:00.206103'),
	(61, 'DSC-000061', 43, 49, 2, 2, 5, 'SOS', '2022-01-01', 'SOS-2929684', '7891123457126', 23, '67:49', 'Segundo álbum de SZA passeia entre R&B, pop e até punk em vinte e três faixas, sem se prender a um formato. O vinil duplo acompanha o encarte com a foto do píer que virou capa. Ficou dez semanas no topo da parada americana.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/7hutaiit_yV70u-gZbn5qQw6lx7PzWVixKYuk8FI15U/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI1NDA0/MjgzLTE2NzA1MDY1/MjctNTcwMS5wbmc.jpeg', 'https://i.discogs.com/Q3mdNFaMWltMOeA_2GeWnUoZDM1hY72bjgnbrEB3mFE/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI1NDA0/MjgzLTE2NzA1MDY1/MjctNTcwMS5wbmc.jpeg', 369.00, NULL, 18, false, NULL, '2026-11-30 19:11:00.206103'),
	(67, 'DSC-000067', 49, 13, 3, 1, 6, 'Igor', '2019-01-01', 'COL-19075944611', '7891123457252', 12, '39:43', 'Quinto álbum de Tyler, The Creator, escrito, produzido e arranjado por ele, contando o fim de um relacionamento pelo personagem que dá nome ao disco. O LP guarda a capa rosa com o retrato de Tyler de peruca loira. Venceu o Grammy de melhor álbum de rap, e “Earfquake” virou o maior sucesso da carreira dele até então.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/B_QfE2h5RekTykFDRtlCYdtf4025mCzkXJ_jLn1MGXk/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE4OTgw/MjcyLTE2NDc4MjA4/MzYtMTk1My5qcGVn.jpeg', 'https://i.discogs.com/cF3mo_fA-0wHZFsJIoJjD18eh_oAkgir11yB7L87bC8/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE4OTgw/MjcyLTE2NDc4MjA4/MzYtMTk1My5qcGVn.jpeg', 349.00, NULL, 12, true, NULL, '2026-11-30 19:11:00.206103'),
	(69, 'DSC-000069', 6, 26, 3, 2, 3, 'Camp', '2011-01-01', 'GLS-0121-01', '7891123457412', 13, '56:35', 'Álbum de estreia de Childish Gambino, o projeto musical do ator e roteirista Donald Glover, produzido por ele com Ludwig Göransson. As letras tratam de identidade, raça e deslocamento sobre arranjos com cordas, coral e sintetizadores. O disco fecha com “That Power”, que termina numa longa história falada sobre a volta de um acampamento de verão.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/KQMPVdgB2LgKj98leHT6h4TcK7bOAF9y1JOUSq5doXI/rs:fit/g:sm/q:90/h:527/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMyNzk1/NTUtMTMyMzY4OTQx/Ny5qcGVn.jpeg', 'https://i.discogs.com/CcpKaaONIXI6HrdVI8qFGwESUw4CAMHMWIpRkqPSaDU/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMyNzk1/NTUtMTMyMzY4OTQx/Ny5qcGVn.jpeg', 359.00, NULL, 7, true, NULL, '2026-11-30 19:11:00.206103'),
	(64, 'DSC-000064', 13, 46, 4, 2, 6, 'The Score', '1996-01-01', 'RUFF-C2-67147', '7891123457177', 16, '73:33', 'Segundo e último álbum do trio de Lauryn Hill, Wyclef Jean e Pras Michel, misturando boom bap, soul e reggae dois anos antes de The Miseducation. O vinil duplo reúne “Killing Me Softly” e “Ready Or Not” e fecha com os remixes de “Fu-Gee-La”. Vendeu mais de 20 milhões de cópias e levou o Grammy de melhor álbum de rap.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/sUC-OcPFlR1nXz8VFp1eBUbrdSKSQVM7TYGPAkDgTpg/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTc5NTk1/OTUtMTQ2ODYxMTk2/OC01MjM2LmpwZWc.jpeg', 'https://i.discogs.com/2yRoPrGbTT1gc8xZGrImpYBHb9UDjY6XGUegv8yTPqE/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTc5NTk1/OTUtMTQ2ODYxMTk2/OC01MjM2LmpwZWc.jpeg', 329.00, NULL, 15, true, NULL, '2026-11-30 19:11:00.206103'),
	(47, 'DSC-000047', 3, 40, 3, 2, 6, 'At. Long. Last. A$AP', '2015-01-01', 'ALLA-841256', '7891123457014', 18, '66:09', 'Segundo álbum de A$AP Rocky, com produção psicodélica que se afasta do cloud rap do disco anterior. O vinil duplo acomoda as faixas mais longas sem cortar a dinâmica das transições. Participações de Rod Stewart, Miguel e Kanye West aparecem no encarte.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/J2Us3aoTC3TaTX9vOi8qXNgQKlqawMrfpQ1TlsSlwb4/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTcwNTM0/MTUtMTQzMjYxMTE3/Mi02NzQ4LmpwZWc.jpeg', 'https://i.discogs.com/HrJNXxtf7MEU8ETknL10U1_B5AW64kq2dIFaPfJfdGM/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTcwNTM0/MTUtMTQzMjYxMTE3/Mi02NzQ4LmpwZWc.jpeg', 419.00, NULL, 9, true, NULL, '2026-11-30 19:11:00.206103'),
	(15, 'DSC-000015', 35, 15, 3, 1, 6, 'It Takes A Nation Of Millions To Hold Us Back', '1988-01-01', 'DEF-C44303', '7891123457337', 16, '58:06', 'Segundo álbum do Public Enemy, com a produção em camadas da Bomb Squad, as letras políticas de Chuck D e o contraponto de Flavor Flav. O LP reúne “Bring The Noise”, “Don''t Believe The Hype” e “Black Steel In The Hour Of Chaos”. Abriu caminho para o rap político que chega a Kendrick Lamar e aos Racionais MC''s.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/95HQL_1OAchh6qRqFY4oJILzjEYXqGirR5dSLaulisE/rs:fit/g:sm/q:90/h:593/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTc3NTIy/OC0xNDQ4MTM1NDU3/LTIyNTAuanBlZw.jpeg', 'https://i.discogs.com/O6xsLydBYOsh6sKD2jpjdK9GjMvqdQfjUPFPtVVkeD4/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTc3NTIy/OC0xNDQ4MTM1NDU3/LTIyNTAuanBlZw.jpeg', 339.00, NULL, 6, true, NULL, '2026-11-30 19:11:00.206103'),
	(40, 'DSC-000040', 33, 3, 3, 2, 6, 'Whole Lotta Red', '2020-01-01', 'WLR-2057692', '7891123457119', 24, '63:13', 'Terceiro disco de Playboi Carti, de recepção dividida no lançamento e hoje tratado como divisor de águas do rage. A tiragem em vinil colorido importado costuma sumir rápido do mercado. Produções de F1lthy e Pi''erre Bourne sustentam o clima distorcido.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/R__ClQV_qnaV0ITzx0pwkzZfcdbC5F4E5MyTUNaf7TU/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE2NjE4/MzE3LTE2MTAyODEy/NzUtODcyMy5qcGVn.jpeg', 'https://i.discogs.com/f4wUaaM_Pl4iunqVYd0gkPhSxts7NyeFPr9Ur0sUWpg/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE2NjE4/MzE3LTE2MTAyODEy/NzUtODcyMy5qcGVn.jpeg', 429.00, NULL, 5, true, NULL, '2026-11-30 19:11:00.206103'),
	(21, 'DSC-000021', 37, 35, 4, 2, 3, 'OK Computer', '1997-01-01', 'PAR-NODATA02', '7891123457207', 12, '53:22', 'Terceiro álbum do Radiohead, gravado em boa parte numa mansão do século XVI e marcado pela ansiedade com a tecnologia e a vida moderna. A prensagem dupla divide as doze faixas em quatro lados, de “Airbag” a “The Tourist”, passando por “Paranoid Android” e “Karma Police”. Venceu o Grammy de melhor álbum alternativo e aparece em toda lista de discos essenciais.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/F_KSyKjGi2YN5SBttMhdgP2zyNdmHv7HHWvDVGj3Shg/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ5NTA3/OTgtMTM4ODYyMzYx/MS0yMzYyLmpwZWc.jpeg', 'https://i.discogs.com/It2WdSQUjZOi8xqSE9CWNsqF5F88l4I3YHRlY0uaILE/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ5NTA3/OTgtMTM4ODYyMzYx/MS0yMzYyLmpwZWc.jpeg', 339.00, NULL, 12, true, NULL, '2026-11-30 19:11:00.206103'),
	(11, 'DSC-000011', 50, 1, 2, 2, 6, 'So Much Fun', '2019-01-01', 'SOMUCHFUN-1694319', '7891123457140', 19, '62:13', 'Primeiro álbum de estúdio oficial de Young Thug depois de anos de mixtapes, com dezenove faixas de trap melódico. A reprensagem dupla segue a sequência original. Participações de Future, Lil Uzi Vert e Gunna marcam o disco.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/ZukeVRkVF3kAuetFwCfb_Nvu44eM3H8nvwE-UFCV848/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE0MDQ1/MzIxLTE1OTg1MzUy/NTQtOTM3My5qcGVn.jpeg', 'https://i.discogs.com/lTon4xoRuLAn8eh22D7XTpzmqNp7pA9_w-sVx_8Q2bs/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE0MDQ1/MzIxLTE1OTg1MzUy/NTQtOTM3My5qcGVn.jpeg', 319.00, NULL, 9, true, NULL, '2026-11-30 19:11:00.206103'),
	(34, 'DSC-000034', 12, 6, 3, 2, 6, 'Blonde', '2016-01-01', 'BLONDE-1046042', '7891123457070', 17, '60:08', 'Segundo álbum de Frank Ocean troca a estrutura de canção do Channel Orange por faixas mais abertas e experimentais. As reprensagens são raras e costumam esgotar rápido, o que mantém o preço alto no mercado. Um disco central do R&B da década de 2010.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/VurGdqd_vsJCl1tB9JHDfKhu5pQmKbCWSkNYnuHCFZk/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTg5MzI1/MTQtMTc3MTczMzA2/NS01NjY2LmpwZWc.jpeg', 'https://i.discogs.com/3D2NOILQzQdwR9VXWglnU2bj-sxoTi1sbT4uSltxy3E/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTg5MzI1/MTQtMTc3MTczMzA2/NS01NjY2LmpwZWc.jpeg', 459.00, NULL, 8, true, NULL, '2026-11-30 19:11:00.206103'),
	(23, 'DSC-000023', 3, 40, 3, 2, 3, 'Long.Live.A$AP', '2013-01-01', 'LLASAP-511822', '7891123457028', 16, '62:00', 'Estreia de A$AP Rocky em major, com o cloud rap arrastado que definiu o som de Harlem no início dos anos 2010. A prensagem dupla importada segue a sequência original de faixas. Produções de Clams Casino e Hit-Boy sustentam o clima do disco.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/SAf4ukaCCH6TZaY5REB-g9m1F5Bc9HaVvsBiVwAIxgc/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQyMjY1/NDktMTM1OTA3OTk2/OC00ODM5LmpwZWc.jpeg', 'https://i.discogs.com/cxqAtkS0zBId7DuZzfgoGnNDUreDt0mW9m2wI10y-9Y/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQyMjY1/NDktMTM1OTA3OTk2/OC00ODM5LmpwZWc.jpeg', 389.00, NULL, 6, true, NULL, '2026-11-30 19:11:00.206103'),
	(25, 'DSC-000025', 2, 19, 2, 1, 11, 'AM', '2013-01-01', 'DOM-WIGLP314', '7891123456842', 12, '40:56', 'Quinto álbum do Arctic Monkeys aposta em riffs mais lentos e um clima noturno que se afastou do indie rock dos primeiros discos da banda. A cor do vinil varia entre as tiragens, mas a faixa e a masterização seguem o mesmo padrão. Um disco que ajudou a definir o som da banda na década seguinte.', 31.50, 31.50, 0.60, 300, 'https://i.discogs.com/-5VP_faWPuZm-_4156UfRx0a_Wh8c5YKFS-GYgmeN_Y/rs:fit/g:sm/q:90/h:566/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ4ODM1/MDUtMTYxNjkyNTU1/OC0xMTY2LmpwZWc.jpeg', 'https://i.discogs.com/-WYv-8-UoeSHAAC0qq5vPWDE2uoH1arFPatzP_voph8/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ4ODM1/MDUtMTYxNjkyNTU1/OC0xMTY2LmpwZWc.jpeg', 279.00, NULL, 15, true, NULL, '2026-11-30 19:11:00.206103'),
	(59, 'DSC-000059', 12, 16, 3, 2, 6, 'Channel Orange', '2012-01-01', 'DEF-0602537', '0602537123457', 19, '62:29', 'Álbum de estreia de Frank Ocean fora do coletivo Odd Future, com um R&B mais introspectivo e cheio de interlúdios narrativos. A prensagem importada em vinil duplo colorido segue o layout original de faixas. Um disco que ajudou a redefinir o R&B contemporâneo dos anos 2010.', 31.50, 31.50, 1.00, 470, 'https://i.discogs.com/T194rRO-vNdN71vM_XUorDW2B3kNN5X4EwFDweUtDlc/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM3MzEx/ODUtMTc0NTQ0NzIy/Ni05NTIzLmpwZWc.jpeg', 'https://i.discogs.com/Cl6ABRkrFJZ1t3yrCajvV72UnfIN_1ah2iHe7CazdNc/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM3MzEx/ODUtMTc0NTQ0NzIy/Ni05NTIzLmpwZWc.jpeg', 419.00, NULL, 6, true, NULL, '2026-11-30 19:11:00.206103'),
	(46, 'DSC-000046', 47, 39, 2, 1, 11, 'Is This It', '2001-01-01', 'RCA-68045', '7891123457375', 11, '36:24', 'Estreia dos Strokes, gravada em Nova York com som cru e guitarras entrelaçadas que reacenderam o rock de garagem no começo dos anos 2000. O LP reúne “Last Nite”, “Someday” e “Hard To Explain” em pouco mais de meia hora. Anos depois, Alex Turner abriria um disco do Arctic Monkeys cantando que só queria ser um dos Strokes.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/UMLNSgraQ68YSUb0-5DF1P19vUxPZ36TWNL9ALRlG1Q/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTEzMTAz/NzQtMTQ1Njk0MTMz/My0zMDY2LmpwZWc.jpeg', 'https://i.discogs.com/VSV15HRjwsqwYE-V3NgyROYAGqsF7w6JeNje3iTHnUg/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTEzMTAz/NzQtMTQ1Njk0MTMz/My0zMDY2LmpwZWc.jpeg', 269.00, NULL, 13, true, NULL, '2026-11-30 19:11:00.206103'),
	(68, 'DSC-000068', 31, 32, 4, 2, 6, 'Stankonia', '2000-01-01', '73008-26072-1', '7891123457405', 24, '72:37', 'Quarto álbum do OutKast, gravado no estúdio que André 3000 e Big Boi compraram em Atlanta e rebatizaram de Stankonia. O rap sulista da dupla se mistura a funk, rock, gospel e drum and bass, de “B.O.B.” a “So Fresh, So Clean”. “Ms. Jackson” chegou ao primeiro lugar da Billboard, e o disco venceu o Grammy de melhor álbum de rap.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/MayUfg5mqH5VU3_nA_BDErCUissIYH-mK7_ONPbxqFU/rs:fit/g:sm/q:90/h:600/w:597/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIyNTE4/MS0xNjU2MzY4NDE3/LTI3MjMuanBlZw.jpeg', 'https://i.discogs.com/H2bUY4mwkSHPDGNhfDWoSjXU4PTsPpiBc9xavmQWmXA/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIyNTE4/MS0xNjU2MzY4NDE3/LTI3MjMuanBlZw.jpeg', 369.00, NULL, 9, true, NULL, '2026-11-30 19:11:00.206103'),
	(12, 'DSC-000012', 36, 14, 4, 2, 6, 'Nada Como Um Dia Após O Outro Dia', '2002-01-01', 'NADACOMO-430850', '7891123457021', 21, '110:33', 'Álbum duplo dos Racionais MC''s gravado depois de Sobrevivendo No Inferno, dividido entre um lado mais melódico e outro de rap cru. A reprensagem nacional recupera o encarte com as letras completas. Documento essencial do rap brasileiro dos anos 2000.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/nNBMBF1wezph85GUW4l_G6moxChjU5h0R1b83SDkx1Y/rs:fit/g:sm/q:90/h:586/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE3OTAy/Mi0xNTg4MjIyMTk0/LTk3NTIuanBlZw.jpeg', 'https://i.discogs.com/FpYpDZOtx5yITMQwK6gI6M1pSXpgg089SK_YS8XZxfo/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE3OTAy/Mi0xNTg4MjIyMTk0/LTk3NTIuanBlZw.jpeg', 379.00, NULL, 16, true, NULL, '2026-11-30 19:11:00.206103'),
	(32, 'DSC-000032', 17, 21, 1, 2, 6, 'God Does Like Ugly', '2025-01-01', 'UGLY-3933725', '7891123457091', 15, '57:18', 'Novo álbum de JID, ainda no giro alto das primeiras semanas de lançamento. A prensagem dupla acompanha encarte com as letras e arte de capa em gatefold. Um dos títulos mais procurados do catálogo recente da loja.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/QNul47NwSkc3MsvCTuu0bf7pifIIuDQgPRqdJapPihQ/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM0NzYy/MjM1LTE3NTQ2MDYz/NzItNTYwMi5qcGVn.jpeg', 'https://i.discogs.com/zcfaOFvFQkaT7t_9PxirYfnuelE-ijZhnYh8fE-b-Mw/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM0NzYy/MjM1LTE3NTQ2MDYz/NzItNTYwMi5qcGVn.jpeg', 389.00, NULL, 16, true, NULL, '2026-11-30 19:11:00.206103'),
	(53, 'DSC-000053', 30, 17, 4, 1, 11, 'Nevermind', '1991-01-01', 'NEVERMIND-13814', '7891123457112', 12, '42:11', 'Segundo álbum do Nirvana levou o grunge de Seattle para o mainstream e desalojou Michael Jackson do topo da parada americana. A remasterização mantém a mixagem de Andy Wallace que definiu o som do disco. Uma porta de entrada obrigatória para o rock dos anos 1990.', 31.50, 31.50, 0.50, 280, 'https://i.discogs.com/os3Gm61mroiZvEw2bIGtNDf0RXydEx8PRmIk-YYwBSU/rs:fit/g:sm/q:90/h:600/w:594/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE4MTMw/MDYtMTQzNjgxNDc2/Mi05NjgxLmpwZWc.jpeg', 'https://i.discogs.com/TcLhjpdmx3MmaXiqlQZbPOskOdPkxDcfwtS8TIp9tvo/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE4MTMw/MDYtMTQzNjgxNDc2/Mi05NjgxLmpwZWc.jpeg', 289.00, NULL, 17, true, NULL, '2026-11-30 19:11:00.206103'),
	(24, 'DSC-000024', 9, 7, 1, 1, 6, 'Octane', '2026-01-01', 'ATL-2026114', '7891123456880', 18, '52:10', 'Novo álbum de Don Toliver, ainda no giro alto de vendas típico das primeiras semanas de lançamento. A prensagem simples em vinil acompanha um encarte numerado, próprio das primeiras tiragens. Um disco recente que já figura entre os mais buscados da loja.', 31.50, 31.50, 0.50, 300, 'https://i.discogs.com/Uws6X_YtdeyigTLt0zdApEfE2gdJxuBDVgMyHvsNcu8/rs:fit/g:sm/q:90/h:592/w:592/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM2NTI1/MDY0LTE3NzEyNzM3/MjMtNzg0OS5wbmc.jpeg', 'https://i.discogs.com/OayNp9uSDx5JKXlKQIXBP7RfP98sQNCrzGPX_QBwnl0/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM2NTI1/MDY0LTE3NzEyNzM3/MjMtNzg0OS5wbmc.jpeg', 329.00, NULL, 22, true, NULL, '2026-11-30 19:11:00.206103'),
	(1, 'DSC-000001', 48, 8, 2, 2, 6, 'Astroworld', '2018-01-01', 'EPIC-19075871371', '7891123456781', 17, '59:21', 'Álbum conceitual de Travis Scott inspirado no parque de diversões Six Flags AstroWorld, fechado em Houston. A prensagem em vinil duplo preserva a variação de clima entre as faixas, do trap mais pesado aos interlúdios psicodélicos. Participações de Drake, Frank Ocean e The Weeknd completam o encarte.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/EJzFyUkI9IXsUCOxtvuwffxqZvIjplGNQFG7rIwOWAQ/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMzNTY0/NDgwLTE3NDM0MTk4/NjctNjcxNC5wbmc.jpeg', 'https://i.discogs.com/hETV3Hi2vTBIbECTGTa5YFWbSPxCUz8SSnz6mL6HUhY/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMzNTY0/NDgwLTE3NDM0MTk4/NjctNjcxNC5wbmc.jpeg', 389.00, NULL, 15, true, NULL, '2026-11-30 19:11:00.206103'),
	(35, 'DSC-000035', 48, 8, 2, 2, 3, 'Utopia', '2023-01-01', 'UTOPIA-3184197', '7891123457133', 19, '73:27', 'Quarto disco de Travis Scott, construído com produção industrial e participações que vão de Beyoncé a Playboi Carti. A prensagem dupla mantém a arte de capa em gatefold. Um dos lançamentos de maior procura desde Astroworld.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/hywp7Zxb-tOP9ievyyBpeV_5NHIGRhwgnKRzU7HCyyg/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI3ODA4/MzE3LTE2OTA1NjM4/NTUtMTI2OC5qcGVn.jpeg', 'https://i.discogs.com/QkQfOLN-nGJfGjmCjcdgp07QYhtozLJ-IOuFGURqhD0/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI3ODA4/MzE3LTE2OTA1NjM4/NTUtMTI2OC5qcGVn.jpeg', 409.00, NULL, 17, true, NULL, '2026-11-30 19:11:00.206103'),
	(4, 'DSC-000004', 23, 46, 4, 2, 6, 'The Miseducation Of Lauryn Hill', '1998-01-01', 'RUFF-C2-69035', '7891123457153', 16, '77:39', 'Único álbum solo de Lauryn Hill, gravado depois da saída dos Fugees, cruzando hip hop, soul e reggae num só disco. Os interlúdios de sala de aula amarram as faixas e ganham fôlego na prensagem dupla, que espalha as dezesseis músicas por quatro lados. Marco do neo soul dos anos 1990 e vencedor de cinco Grammys.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/bTjtNom72YkK2FXCB3dQ9yPEMwlIP2Sp-H4cj832QlY/rs:fit/g:sm/q:90/h:597/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE5MTUw/NTIyLTE2MjM3NzE1/NjgtMTI5Ni5qcGVn.jpeg', 'https://i.discogs.com/hPenBr9Tv2SNAXAOxwLwDMWjjPTcnI6VnWwP9HnEGwU/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE5MTUw/NTIyLTE2MjM3NzE1/NjgtMTI5Ni5qcGVn.jpeg', 359.00, NULL, 7, true, NULL, '2026-11-30 19:11:00.206103'),
	(55, 'DSC-000055', 10, 11, 3, 1, 6, 'What A Time To Be Alive', '2015-01-01', 'WATTBA-923402', '7891123457063', 11, '40:30', 'Mixtape colaborativa de Drake e Future gravada em menos de uma semana em Atlanta, com Metro Boomin na produção da maior parte das faixas. A prensagem importada mantém o encarte simples da edição original. Um retrato do trap que dominou 2015.', 31.50, 31.50, 0.50, 280, 'https://i.discogs.com/ivJ9MOCeGLvq1-yPRml59ICHFNy-v_Ki0RPP4OOOKj0/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTc1MDI1/MTMtMTQ1ODM3OTEx/My02NzI3LmpwZWc.jpeg', 'https://i.discogs.com/NHVSZthOAWvmskvUHhPC5T4hLrzrkR3TzzQPNSnUfR0/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTc1MDI1/MTMtMTQ1ODM3OTEx/My02NzI3LmpwZWc.jpeg', 369.00, NULL, 8, true, NULL, '2026-11-30 19:11:00.206103'),
	(20, 'DSC-000020', 7, 43, 1, 1, 6, 'Let God Sort Em Out', '2025-01-01', 'ROC-810182962078', '7891123457191', 12, '37:33', 'Volta do Clipse depois de dezesseis anos sem álbum da dupla, com Pusha T e Malice sobre produção inteira de Pharrell Williams. O LP concentra as faixas num disco só, com participações de Kendrick Lamar, Tyler, The Creator e Nas. Foi apontado como um dos grandes discos de rap de 2025.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/HOCslwb8Kq7ffVRwl2jcZEff8hHZjFEoAZgmsQoJuuk/rs:fit/g:sm/q:90/h:585/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM0NTEw/NTU1LTE3NTI0NDky/NjUtOTg5OS5qcGVn.jpeg', 'https://i.discogs.com/9GxZL1ngY6OKhKvGfUSHwJ6Q3xXKr1kxyvvIp-cbEUw/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM0NTEw/NTU1LTE3NTI0NDky/NjUtOTg5OS5qcGVn.jpeg', 299.00, NULL, 15, true, NULL, '2026-11-30 19:11:00.206103'),
	(10, 'DSC-000010', 20, 50, 3, 2, 6, 'Good Kid, M.A.A.D City (Deluxe Edition)', '2012-01-01', 'TDE-0001-LP-DX', '0602537891234', 15, '78:53', 'Edição estendida do álbum de estreia de Kendrick Lamar pela major, com faixas bônus que não constam na versão padrão. A prensagem importada em vinil duplo já não é mais fabricada, o que a torna uma das poucas formas físicas de acessar essas faixas extras. Um documento da chegada de Kendrick ao mainstream.', 31.50, 31.50, 1.00, 500, 'https://i.discogs.com/m8eUFdh6Dmu3VIwfNJUNI8Eht0dZfJyB9ycEYgatQdY/rs:fit/g:sm/q:90/h:588/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM5NzU5/NTMtMTU3MDQwNDc5/NS01Njk0LmpwZWc.jpeg', 'https://i.discogs.com/bWN4wGLGobx-8DJ3C5D-_actD7W-kuVQyWE1uqVkz1Q/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM5NzU5/NTMtMTU3MDQwNDc5/NS01Njk0LmpwZWc.jpeg', 419.00, NULL, 10, true, NULL, '2026-11-30 19:11:00.206103'),
	(2, 'DSC-000002', 44, 34, 2, 1, 3, 'Currents', '2015-01-01', 'MODVL105', '7891123456798', 13, '51:04', 'Terceiro disco do Tame Impala marca a virada de Kevin Parker para produções mais eletrônicas, sem abandonar as raízes psicodélicas da banda. A sequência de faixas foi pensada para ouvir do início ao fim, e o vinil em 180g reforça essa proposta de audição contínua. Uma referência do indie rock dos anos 2010.', 31.50, 31.50, 0.60, 320, 'https://i.discogs.com/0m9adSJO-pWPRlWpwczRCUJfTokcREPbsmZMprEs1-o/rs:fit/g:sm/q:90/h:592/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTcyNTIx/MTEtMTY5NzM4MTkw/MS0yMjg3LmpwZWc.jpeg', 'https://i.discogs.com/IPQHVvwWF0XrYmhXnrfFJpKcb-1hJxdUBH7w7igdryw/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTcyNTIx/MTEtMTY5NzM4MTkw/MS0yMjg3LmpwZWc.jpeg', 349.00, NULL, 8, true, NULL, '2026-11-30 19:11:00.206103'),
	(33, 'DSC-000033', 2, 18, 2, 1, 11, 'Favourite Worst Nightmare', '2007-01-01', 'DOM-WIGLP188', '7891123457245', 12, '37:34', 'Segundo álbum do Arctic Monkeys, gravado um ano depois da estreia e mais rápido e barulhento que ela. O LP reúne “Brianstorm”, “Fluorescent Adolescent” e “505”, que ganhou uma segunda vida nas redes anos depois. Foi indicado ao Mercury Prize e levou o Brit Award de melhor álbum britânico.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/399afSYJF0qSjkXSTQ-xwdKEV0v6gUNITk2LZz336Y0/rs:fit/g:sm/q:90/h:513/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTk1NjEz/NC0xMTc3ODQ5MzEw/LmpwZWc.jpeg', 'https://i.discogs.com/utvFBspdVrQxUtqNhh24GEc8YvZ98rKtKShvokPVaDs/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTk1NjEz/NC0xMTc3ODQ5MzEw/LmpwZWc.jpeg', 269.00, NULL, 10, true, NULL, '2026-11-30 19:11:00.206103'),
	(22, 'DSC-000022', 19, 44, 3, 2, 6, 'The College Dropout', '2004-01-01', 'RAF-B0002030-01', '7891123457160', 15, '70:58', 'Estreia de Kanye West como rapper, depois de anos produzindo para a Roc-A-Fella, com samples de soul acelerados e letras sobre fé, família e a faculdade largada no meio. A prensagem dupla distribui as quinze faixas por quatro lados. Traz “Jesus Walks” e “Through The Wire”, gravada com a mandíbula ainda presa por fios depois de um acidente de carro.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/bbYRxCngKfYkzKx5TUuYKGod4DpYv535H363fx8qaKE/rs:fit/g:sm/q:90/h:584/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIzMzQ0/NS0xNDg5ODEwNDA0/LTk3MDEuanBlZw.jpeg', 'https://i.discogs.com/zkVrbwNN72h1RPhgSwSbaACjgCcdd5WTLj5OksgYrAM/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTIzMzQ0/NS0xNDg5ODEwNDA0/LTk3MDEuanBlZw.jpeg', 389.00, NULL, 9, true, NULL, '2026-11-30 19:11:00.206103'),
	(39, 'DSC-000039', 8, 52, 3, 2, 3, 'Discovery', '2001-01-01', 'VIR-V2940', '7891123457214', 14, '60:38', 'Segundo álbum do Daft Punk, que troca o house cru da estreia por disco, funk e soft rock dos anos 1970 filtrados pela dupla francesa. O vinil duplo traz “One More Time”, “Digital Love” e “Harder, Better, Faster, Stronger”, sampleada depois por Kanye West em “Stronger”. O disco também virou o filme de animação Interstella 5555, com Leiji Matsumoto.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/RsXfd7bN5NgcB-kUPIRoYdZ6uOjN_yybd1-qospDq-c/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI4Nzkt/MTc4ODc5NTYwNS0y/OTc4LmpwZWc.jpeg', 'https://i.discogs.com/3Gs9bPb5T646LLQn9sctMmU-As0xbcx8VMCblKfgjvk/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI4Nzkt/MTc4ODc5NTYwNS0y/OTc4LmpwZWc.jpeg', 409.00, NULL, 10, true, NULL, '2026-11-30 19:11:00.206103'),
	(28, 'DSC-000028', 20, 50, 2, 1, 6, 'Damn', '2017-01-01', 'TDE-0006-LP', '7891123456873', 14, '54:54', 'Kendrick Lamar alterna faixas de contemplação religiosa com produções mais diretas para rádio, num disco que rendeu o Pulitzer de música. A capa reversível desta prensagem permite trocar entre o título em preto e em vermelho. Um marco do hip hop consciente da década.', 31.50, 31.50, 0.50, 290, 'https://i.discogs.com/n9BtVuF-dJtmghgg5MhBtN_nME-Wqb4SboSfeBxnWVE/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTEwMTMz/NTM4LTE0OTIyMDQ5/NjMtMzE5Ni5qcGVn.jpeg', 'https://i.discogs.com/5gflVLxiFzEVd6bMZhfLHTmg7li-O4PgDpaFubQJO3M/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTEwMTMz/NTM4LTE0OTIyMDQ5/NjMtMzE5Ni5qcGVn.jpeg', 339.00, NULL, 12, true, NULL, '2026-11-30 19:11:00.206103'),
	(7, 'DSC-000007', 21, 20, 3, 2, 3, 'Man On The Moon: The End Of Day', '2009-01-01', 'UMO-0013350', '7891123457399', 15, '58:32', 'Estreia de Kid Cudi, lançada pela G.O.O.D. Music de Kanye West e organizada em atos, como uma história sobre solidão e sonhos. O vinil duplo traz “Day ''n'' Nite”, “Pursuit Of Happiness” e “Make Her Say”. Abriu caminho para o rap melódico e psicodélico de Travis Scott e Don Toliver.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/TNPzMHgcBSuJjQOBDu8CNsg9M9E_1K0WBzUs7JCGRCs/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE2NTk1/NzY2LTE2NDA0Mzk3/MTctNzExMy5qcGVn.jpeg', 'https://i.discogs.com/naisdxs37aR46so8TtjY_kjFQhr8Y_gvbFLiO6GxRfA/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTE2NTk1/NzY2LTE2NDA0Mzk3/MTctNzExMy5qcGVn.jpeg', 389.00, NULL, 8, true, NULL, '2026-11-30 19:11:00.206103'),
	(43, 'DSC-000043', 11, 41, 4, 1, 11, 'Blue Hawaii', '1961-01-01', 'BLUEHAWAII-107391', '7891123457056', 14, '31:49', 'Trilha do filme homônimo, foi o disco mais vendido de Elvis Presley em vida e ficou vinte semanas no topo da parada americana. A remasterização preserva o timbre dos arranjos havaianos originais. Inclui Can''t Help Falling In Love na sequência original.', 31.50, 31.50, 0.50, 280, 'https://i.discogs.com/8GYH6IKk2oSttCmPfDZ_HDUJqA3aP1Mg0JtxokqXh80/rs:fit/g:sm/q:90/h:459/w:471/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTExNTYw/MjE0LTE1MTg1MDY5/NjUtODU5NC5qcGVn.jpeg', 'https://i.discogs.com/AqZ_PJn5vcujj6scGFsBcQWrxiPDKO1DmjDBHCcfrdw/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTExNTYw/MjE0LTE1MTg1MDY5/NjUtODU5NC5qcGVn.jpeg', 219.00, NULL, 11, true, NULL, '2026-11-30 19:11:00.206103'),
	(45, 'DSC-000045', 22, 33, 2, 1, 6, 'Michael', '2023-01-01', 'LOMA-23018', '7891123456927', 14, '53:33', 'Disco de Killer Mike depois do sucesso do Run The Jewels, com produção que dialoga com gospel e soul do sul dos Estados Unidos. A reedição em 180g mantém o encarte original com participações de André 3000 e Future. Um retorno ao trabalho solo que rendeu ao rapper o Grammy de melhor álbum de rap.', 31.50, 31.50, 0.50, 290, 'https://i.discogs.com/HjSnYQqDpXzsptDgtitRJVoqP-xUm8dWmSeEMMWIq34/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI3NDAz/MTk0LTE2ODY5NDc2/NDAtODE2MC5qcGVn.jpeg', 'https://i.discogs.com/zjahQjt4t8ET8bTlfRqICRVDay9kJVs5ivJ4zFTWG2w/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI3NDAz/MTk0LTE2ODY5NDc2/NDAtODE2MC5qcGVn.jpeg', 319.00, NULL, 10, true, NULL, '2026-11-30 19:11:00.206103'),
	(60, 'DSC-000060', 9, 7, 1, 2, 6, 'Hardstone Psycho', '2024-01-01', 'HARDSTONE-3524320', '7891123457042', 19, '61:40', 'Quarto disco de Don Toliver puxa para o rock e o psicodélico sem largar o trap melódico da Cactus Jack. O vinil duplo traz a arte de capa em gatefold. Um dos títulos de maior giro do catálogo recente da loja.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/AktnK-wqhtgp875cgkhe1vMggV9xbdkpBjrRKvLyypE/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMxMDQw/MDgwLTE3MjU1Njg3/MTYtNzMzOC5qcGVn.jpeg', 'https://i.discogs.com/CHC76DN39sN2ymYfgS9FYAEwEgRS7cDF4KDiMEzoJkw/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMxMDQw/MDgwLTE3MjU1Njg3/MTYtNzMzOC5qcGVn.jpeg', 399.00, NULL, 20, true, NULL, '2026-11-30 19:11:00.206103'),
	(66, 'DSC-000066', 9, 7, 2, 2, 6, 'Love Sick', '2023-01-01', 'LOVESICK-3002207', '7891123457049', 16, '52:42', 'Terceiro álbum de Don Toliver, construído em torno de faixas de R&B melódico com produção espaçosa. A edição deluxe acrescenta faixas que não constam na versão padrão. Participações de Future, Justin Bieber e GloRilla completam o disco.', 31.50, 31.50, 1.00, 480, 'https://i.discogs.com/OdYegKSuCCEHHgLWdAA782n_6qwtXgzmtMrWRB-SIOw/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI2MjA3/NDk4LTE2NzcyNzQx/MTYtOTgzMi5qcGVn.jpeg', 'https://i.discogs.com/dMTw9Jogt2H83bfuk7pT1sxlK4PELFgzBfGlCCFlI84/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI2MjA3/NDk4LTE2NzcyNzQx/MTYtOTgzMi5qcGVn.jpeg', 349.00, NULL, 9, true, NULL, '2026-11-30 19:11:00.206103'),
	(9, 'DSC-000009', 5, 42, 1, 1, 3, 'Debí Tirar Más Fotos', '2025-01-01', 'RIM-2025DTMF', '7891123456910', 17, '52:16', 'Bad Bunny retorna às raízes porto-riquenhas com um disco que passeia por salsa, plena e reggaeton clássico. A prensagem de lançamento traz um encarte com fotos do processo de gravação. Um dos títulos mais procurados do catálogo latino da loja.', 31.50, 31.50, 0.50, 300, 'https://i.discogs.com/sKdg2-UawQ7QzMOqg7VXpJktykbjEloglXcmb-4jk1E/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMyODE3/NDAyLTE3MzY2MjA3/NTctMzY3Ni5qcGVn.jpeg', 'https://i.discogs.com/mpQTRqxCnw4qFeOC3iXuHzkRPXPrAkw9Ebd1lVzqnGY/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTMyODE3/NDAyLTE3MzY2MjA3/NTctMzY3Ni5qcGVn.jpeg', 389.00, NULL, 11, true, NULL, '2026-11-30 19:11:00.206103'),
	(48, 'DSC-000048', 40, 24, 4, 1, 7, 'Diamond Life', '1984-01-01', 'EPC-26044', '7891123457344', 9, '44:25', 'Estreia da banda de Sade Adu, que juntou soul, jazz e sophisti-pop numa Londres tomada pelo synth-pop. O LP traz “Smooth Operator” e “Your Love Is King”. Levou o Brit Award de melhor álbum britânico, e Sade ganhou o Grammy de artista revelação.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/-lQEjzCDqCQ_jNOEFpBZeSoQY-JFf03oNq17M1gpYcU/rs:fit/g:sm/q:90/h:580/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM0NjA5/NTctMTMzMTI2NzI4/NS5qcGVn.jpeg', 'https://i.discogs.com/iFRgpjsC1vNmCcUic6LcAkqbocOPxf5N-UonjkDNLVU/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTM0NjA5/NTctMTMzMTI2NzI4/NS5qcGVn.jpeg', 249.00, NULL, 7, true, NULL, '2026-11-30 19:11:00.206103'),
	(49, 'DSC-000049', 48, 29, 3, 1, 6, 'Birds In The Trap Sing McKnight', '2016-01-01', 'EPIC-B12016LP', '0886985031382', 14, '48:32', 'Segundo álbum de estúdio de Travis Scott, com produção que mistura trap e texturas psicodélicas mais experimentais que o disco de estreia. A cor do vinil varia entre as tiragens importadas, mas a faixa segue o encarte original. Participações de Kendrick Lamar e André 3000 completam o disco.', 31.50, 31.50, 0.50, 280, 'https://i.discogs.com/awwmHLs5RtRYcnFH5FcIe9WN4MPgpoegnJEBXWdBR0E/rs:fit/g:sm/q:90/h:600/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTg5ODky/OTgtMTU0OTA1MzE4/NS0yNzE0LmpwZWc.jpeg', 'https://i.discogs.com/78nVRc30OdpufthaN_Gl9IBRMZw4Fk-Tx3UwF_WJpJA/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTg5ODky/OTgtMTU0OTA1MzE4/NS0yNzE0LmpwZWc.jpeg', 369.00, NULL, 12, true, NULL, '2026-11-30 19:11:00.206103'),
	(51, 'DSC-000051', 42, 2, 2, 1, 11, 'Mezmerize', '2005-01-01', 'AMR-0602547', '7891123456859', 11, '35:39', 'Quarto disco do System Of A Down, gravado junto com o Hypnotize numa mesma sessão de estúdio. A prensagem reedição de 2017 manteve o encarte original com as letras de Serj Tankian e Daron Malakian. Um retrato do metal alternativo do início dos anos 2000.', 31.50, 31.50, 0.40, 250, 'https://i.discogs.com/SCUBA6-lWnMyCqA-rOn83ZXjJDKi3p7mq1krUIgKfcQ/rs:fit/g:sm/q:90/h:543/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ1ODcw/Ny0xMjQ2NzU4OTk2/LmpwZWc.jpeg', 'https://i.discogs.com/EKi93r8KpGf7V8XWjc-t8TEmrT5JgBlgN4qM0pROAg8/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTQ1ODcw/Ny0xMjQ2NzU4OTk2/LmpwZWc.jpeg', 239.00, NULL, 12, true, NULL, '2026-11-30 19:11:00.206103'),
	(26, 'DSC-000026', 18, 37, 4, 1, 7, 'África Brasil', '1976-01-01', 'PHI-6349187', '7891123457313', 11, '41:35', 'Disco em que Jorge Ben troca o violão pela guitarra elétrica e mergulha no samba-funk, com percussão pesada e metais. O LP traz “Ponta De Lança Africano (Umbabarauma)”, “Taj Mahal” e “Xica Da Silva”. “Umbabarauma” ganhou o mundo quando David Byrne a incluiu numa coletânea de música brasileira.', 31.50, 31.50, 0.50, 250, 'https://i.discogs.com/0U5iXX13lho82ZjU2rnrH4z64LR5AzaFzgzSLpTcH1Q/rs:fit/g:sm/q:90/h:596/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTcyNjk0/NC0xNTUzNjMyODAw/LTg1MzYuanBlZw.jpeg', 'https://i.discogs.com/nr1hFKOwpTRWLLTcFUJxYT3vAZ62Wn3WDWlNej-JSPg/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTcyNjk0/NC0xNTUzNjMyODAw/LTg1MzYuanBlZw.jpeg', 269.00, NULL, 7, true, NULL, '2026-11-30 19:11:00.206103'),
	(44, 'DSC-000044', 39, 47, 4, 1, 11, 'Rita Lee', '1979-01-01', 'RITALEE-573645', '7891123457007', 8, '33:00', 'Álbum de 1979 que traz Mania De Você, Doce Vampiro e Chega Mais, com Rita Lee circulando entre rock and roll, disco e pop numa mesma sequência de faixas. A reprensagem nacional mantém a arte original da Som Livre. Um dos discos mais tocados da carreira dela.', 31.50, 31.50, 0.50, 280, 'https://i.discogs.com/IAcjfhzKvW-QvHhbVjJlDrO4l9vhOb8RyAHx1UMguBk/rs:fit/g:sm/q:90/h:596/w:588/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI1NTk2/MzgtMTM5MjQ4MDE1/Mi04OTQ1LmpwZWc.jpeg', 'https://i.discogs.com/HmujJ1aHKx9wUigkpZwm6O8RWn_-xtA0RMRJgoyvE-I/rs:fit/g:sm/q:40/h:150/w:150/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTI1NTk2/MzgtMTM5MjQ4MDE1/Mi04OTQ1LmpwZWc.jpeg', 249.00, NULL, 12, true, NULL, '2026-11-30 19:11:00.206103');


--
-- Data for Name: carrinho_item; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: cartao; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.cartao (id, cliente_id, bandeira_cartao_id, numero, nome_impresso, codigo_seguranca, is_preferencial, data_cadastro) VALUES
	(1, 9, 1, '4916338506082832', 'ISABELA S TORRES', '903', false, '2026-11-30 19:10:35.684634'),
	(2, 6, 1, '4024007156782391', 'FELIPE ANDRADE', '412', true, '2026-11-30 19:10:35.684634'),
	(3, 1, 1, '4539781234561002', 'ANA P RIBEIRO', '123', true, '2026-11-30 19:10:35.684634'),
	(4, 7, 2, '5274576394259961', 'GABRIELA MOURA', '538', true, '2026-11-30 19:10:35.684634'),
	(5, 4, 2, '5555444433332222', 'DIEGO FERRAZ', '456', true, '2026-11-30 19:10:35.684634'),
	(6, 9, 3, '6363680000457021', 'ISABELA TORRES', '274', true, '2026-11-30 19:10:35.684634'),
	(7, 4, 3, '6362970000457013', 'D FERRAZ', '789', false, '2026-11-30 19:10:35.684634'),
	(8, 10, 4, '371449635398431', 'JOAO P MARTINS', '7392', true, '2026-11-30 19:10:35.684634'),
	(9, 12, 5, '6062826786276634', 'MARCELO VIEIRA', '615', true, '2026-11-30 19:10:35.684634'),
	(10, 5, 5, '6062825624233788', 'EDUARDA LINS', '321', true, '2026-11-30 19:10:35.684634');


--
-- Data for Name: categoria_status; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.categoria_status (id, desc_categoria, tipo) VALUES
	(1, 'FORA DE MERCADO', 'inativacao'),
	(2, 'FORA DE LINHA', 'inativacao'),
	(3, 'BAIXA DEMANDA', 'inativacao'),
	(4, 'AVARIA / QUALIDADE', 'inativacao'),
	(5, 'PENDÊNCIA COM FORNECEDOR', 'inativacao'),
	(6, 'OUTRO', 'inativacao'),
	(7, 'REPOSIÇÃO DE ESTOQUE', 'ativacao'),
	(8, 'NOVA PRENSAGEM', 'ativacao'),
	(9, 'DEMANDA DE CLIENTES', 'ativacao'),
	(10, 'REVISÃO DE CATÁLOGO', 'ativacao'),
	(11, 'OUTRO', 'ativacao');


--
-- Data for Name: estado; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.estado (id, desc_estado) VALUES
	(1, 'AC'),
	(2, 'AL'),
	(3, 'AM'),
	(4, 'AP'),
	(5, 'BA'),
	(6, 'CE'),
	(7, 'DF'),
	(8, 'ES'),
	(9, 'GO'),
	(10, 'MA'),
	(11, 'MG'),
	(12, 'MS'),
	(13, 'MT'),
	(14, 'PA'),
	(15, 'PB'),
	(16, 'PE'),
	(17, 'PI'),
	(18, 'PR'),
	(19, 'RJ'),
	(20, 'RN'),
	(21, 'RO'),
	(22, 'RR'),
	(23, 'RS'),
	(24, 'SC'),
	(25, 'SE'),
	(26, 'SP'),
	(27, 'TO');


--
-- Data for Name: cidade; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.cidade (id, desc_cidade, estado_id) VALUES
	(1, 'Manaus', 3),
	(2, 'Salvador', 5),
	(3, 'Fortaleza', 6),
	(4, 'Brasília', 7),
	(5, 'Goiânia', 9),
	(6, 'Belo Horizonte', 11),
	(7, 'Recife', 16),
	(8, 'Curitiba', 18),
	(9, 'Rio de Janeiro', 19),
	(10, 'Porto Alegre', 23),
	(11, 'Florianópolis', 24),
	(12, 'São Paulo', 26);


--
-- Data for Name: cliente_categoria; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.cliente_categoria (cliente_id, categoria_id) VALUES
	(1, 3),
	(1, 56),
	(1, 66),
	(2, 11),
	(2, 56),
	(2, 16),
	(4, 11),
	(4, 67),
	(4, 68),
	(5, 6),
	(5, 48),
	(5, 24),
	(6, 8),
	(6, 58),
	(6, 5),
	(9, 6),
	(9, 23),
	(9, 42),
	(11, 68),
	(11, 3),
	(12, 5),
	(12, 63),
	(12, 23);


--
-- Data for Name: endereco; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.endereco (id, cliente_id, cidade_id, nome, tipo, tipo_residencia, tipo_logradouro, logradouro, numero, bairro, cep, pais, observacoes, data_cadastro) VALUES
	(1, 10, 1, 'Casa', 'ambos', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Brasil', NULL, '2026-11-30 19:10:35.675364'),
	(2, 6, 2, 'Apartamento', 'ambos', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Brasil', NULL, '2026-11-30 19:10:35.675364'),
	(3, 11, 3, 'Apartamento', 'ambos', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Brasil', 'Bloco B', '2026-11-30 19:10:35.675364'),
	(4, 8, 4, 'Escritório', 'entrega', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasil', 'Recebe em horário comercial', '2026-11-30 19:10:35.675364'),
	(5, 8, 4, 'Casa', 'cobranca', 'Casa', 'Quadra', 'SHIN QI 5 Conjunto 8', '12', 'Lago Norte', '71505080', 'Brasil', NULL, '2026-11-30 19:10:35.675364'),
	(6, 12, 5, 'Casa', 'ambos', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Brasil', NULL, '2026-11-30 19:10:35.675364'),
	(7, 3, 6, 'Casa da praia', 'ambos', 'Casa', 'Rua', 'dos Ipês', '45', 'Savassi', '30130010', 'Brasil', NULL, '2026-11-30 19:10:35.675364'),
	(8, 7, 7, 'Apartamento', 'ambos', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Brasil', 'Deixar na portaria', '2026-11-30 19:10:35.675364'),
	(9, 4, 8, 'Escritório', 'entrega', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Brasil', 'Recebe em horário comercial', '2026-11-30 19:10:35.675364'),
	(10, 4, 8, 'Casa', 'cobranca', 'Condomínio', 'Rua', 'das Araucárias', '300', 'Batel', '80420090', 'Brasil', NULL, '2026-11-30 19:10:35.675364'),
	(11, 2, 9, 'Apartamento', 'ambos', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Brasil', 'Portaria 24h', '2026-11-30 19:10:35.675364'),
	(12, 5, 10, 'Apartamento', 'ambos', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Brasil', NULL, '2026-11-30 19:10:35.675364'),
	(13, 9, 11, 'Casa', 'ambos', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Brasil', NULL, '2026-11-30 19:10:35.675364'),
	(14, 1, 12, 'Casa', 'ambos', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'Brasil', NULL, '2026-11-30 19:10:35.675364');


--
-- Data for Name: status_pedido; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.status_pedido (id, descricao) VALUES
	(1, 'EM PROCESSAMENTO'),
	(2, 'APROVADA'),
	(3, 'REPROVADA'),
	(4, 'EM TRANSPORTE'),
	(5, 'ENTREGUE'),
	(6, 'EM TROCA'),
	(7, 'TROCA AUTORIZADA'),
	(8, 'TROCADO'),
	(9, 'TROCA RECUSADA');


--
-- Data for Name: pedido; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.pedido (id, cliente_id, endereco_id, data, subtotal, frete, total, troco, status_pedido_id, entrega_nome, entrega_tipo_residencia, entrega_tipo_logradouro, entrega_logradouro, entrega_numero, entrega_bairro, entrega_cep, entrega_cidade, entrega_uf, entrega_pais, entrega_observacoes) VALUES
	(1, 10, 1, '2024-01-01 12:00:00', 369.00, 53.00, 422.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(2, 11, 3, '2024-01-18 12:00:00', 768.00, 43.00, 811.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(3, 4, 9, '2024-01-21 12:00:00', 399.00, 33.00, 432.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(4, 8, 4, '2024-02-20 12:00:00', 399.00, 38.00, 437.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(5, 2, 11, '2024-02-20 12:00:00', 269.00, 28.00, 297.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(6, 6, 2, '2024-02-25 12:00:00', 389.00, 43.00, 432.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(7, 7, 8, '2024-03-11 12:00:00', 658.00, 43.00, 701.00, 0.00, 3, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(8, 12, 6, '2024-03-18 12:00:00', 379.00, 38.00, 417.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(9, 9, 13, '2024-03-25 12:00:00', 399.00, 33.00, 432.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(10, 1, 14, '2024-03-26 12:00:00', 359.00, 28.00, 387.00, 0.00, 3, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(11, 5, 12, '2024-04-21 12:00:00', 1177.00, 41.00, 1218.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(12, 12, 6, '2024-04-25 12:00:00', 279.00, 38.00, 317.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(13, 4, 9, '2024-04-28 12:00:00', 1247.00, 41.00, 1288.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(14, 6, 2, '2024-05-08 12:00:00', 269.00, 43.00, 312.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(15, 1, 14, '2024-05-08 12:00:00', 778.00, 28.00, 806.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(16, 5, 12, '2024-05-24 12:00:00', 568.00, 33.00, 601.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(17, 11, 3, '2024-05-24 12:00:00', 329.00, 43.00, 372.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(18, 10, 1, '2024-05-27 12:00:00', 419.00, 53.00, 472.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(19, 2, 11, '2024-06-09 12:00:00', 429.00, 28.00, 457.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(20, 8, 4, '2024-06-11 12:00:00', 379.00, 38.00, 417.00, 0.00, 3, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(21, 7, 8, '2024-06-18 12:00:00', 329.00, 43.00, 372.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(22, 9, 13, '2024-06-20 12:00:00', 738.00, 33.00, 771.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(23, 4, 9, '2024-07-15 12:00:00', 299.00, 33.00, 332.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(24, 11, 3, '2024-07-28 12:00:00', 289.00, 43.00, 332.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(25, 1, 14, '2024-08-04 12:00:00', 349.00, 28.00, 377.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(26, 6, 2, '2024-08-05 12:00:00', 289.00, 43.00, 332.00, 0.00, 3, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(27, 8, 4, '2024-08-10 12:00:00', 389.00, 38.00, 427.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(28, 10, 1, '2024-08-18 12:00:00', 289.00, 53.00, 342.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(29, 12, 6, '2024-09-15 12:00:00', 329.00, 38.00, 367.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(30, 9, 13, '2024-09-16 12:00:00', 319.00, 33.00, 352.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(31, 7, 8, '2024-10-09 12:00:00', 538.00, 43.00, 581.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(32, 2, 11, '2024-10-12 12:00:00', 389.00, 28.00, 417.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(33, 5, 12, '2024-10-13 12:00:00', 369.00, 33.00, 402.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(34, 6, 2, '2024-10-24 12:00:00', 389.00, 43.00, 432.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(35, 5, 12, '2024-11-03 12:00:00', 738.00, 33.00, 771.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(36, 2, 11, '2024-11-07 12:00:00', 269.00, 28.00, 297.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(37, 12, 6, '2024-11-07 12:00:00', 349.00, 38.00, 387.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(38, 10, 1, '2024-11-15 12:00:00', 229.00, 53.00, 282.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(39, 4, 9, '2024-11-17 12:00:00', 808.00, 33.00, 841.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(40, 11, 3, '2024-11-19 12:00:00', 329.00, 43.00, 372.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(41, 8, 4, '2024-12-05 12:00:00', 818.00, 38.00, 856.00, 0.00, 3, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(42, 1, 14, '2024-12-18 12:00:00', 229.00, 28.00, 257.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(43, 9, 13, '2024-12-22 12:00:00', 279.00, 33.00, 312.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(44, 7, 8, '2024-12-26 12:00:00', 389.00, 43.00, 432.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(45, 5, 12, '2024-12-26 12:00:00', 279.00, 33.00, 312.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(46, 6, 2, '2024-12-27 12:00:00', 329.00, 43.00, 372.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(47, 4, 9, '2025-01-02 12:00:00', 947.00, 33.00, 980.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(48, 2, 11, '2025-01-09 12:00:00', 618.00, 28.00, 646.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(49, 9, 13, '2025-01-16 12:00:00', 269.00, 33.00, 302.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(50, 1, 14, '2025-01-17 12:00:00', 289.00, 28.00, 317.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(51, 8, 4, '2025-01-27 12:00:00', 299.00, 38.00, 337.00, 0.00, 3, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(52, 10, 1, '2025-02-08 12:00:00', 409.00, 53.00, 462.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(53, 7, 8, '2025-02-12 12:00:00', 858.00, 43.00, 901.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(54, 11, 3, '2025-02-13 12:00:00', 389.00, 43.00, 432.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(55, 12, 6, '2025-02-27 12:00:00', 249.00, 38.00, 287.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(56, 12, 6, '2025-03-01 12:00:00', 339.00, 38.00, 377.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(57, 8, 4, '2025-03-06 12:00:00', 399.00, 38.00, 437.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(58, 9, 13, '2025-03-11 12:00:00', 239.00, 33.00, 272.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(59, 5, 12, '2025-04-06 12:00:00', 369.00, 33.00, 402.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(60, 4, 9, '2025-04-13 12:00:00', 309.00, 33.00, 342.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(61, 7, 8, '2025-04-20 12:00:00', 319.00, 43.00, 362.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(62, 11, 3, '2025-04-28 12:00:00', 409.00, 43.00, 452.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(63, 1, 14, '2025-05-06 12:00:00', 379.00, 28.00, 407.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(64, 10, 1, '2025-05-14 12:00:00', 349.00, 53.00, 402.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(65, 2, 11, '2025-05-19 12:00:00', 399.00, 28.00, 427.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(66, 6, 2, '2025-05-20 12:00:00', 648.00, 43.00, 691.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(67, 8, 4, '2025-05-25 12:00:00', 289.00, 38.00, 327.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(68, 2, 11, '2025-05-27 12:00:00', 219.00, 28.00, 247.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(69, 5, 12, '2025-06-07 12:00:00', 339.00, 33.00, 372.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(70, 9, 13, '2025-06-21 12:00:00', 319.00, 33.00, 352.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(71, 11, 3, '2025-06-21 12:00:00', 718.00, 43.00, 761.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(72, 10, 1, '2025-07-03 12:00:00', 229.00, 53.00, 282.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(73, 1, 14, '2025-07-11 12:00:00', 399.00, 28.00, 427.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(74, 12, 6, '2025-07-24 12:00:00', 389.00, 38.00, 427.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(75, 6, 2, '2025-08-03 12:00:00', 728.00, 43.00, 771.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(76, 4, 9, '2025-08-04 12:00:00', 419.00, 33.00, 452.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(77, 7, 8, '2025-08-18 12:00:00', 319.00, 43.00, 362.00, 0.00, 3, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(78, 11, 3, '2025-08-19 12:00:00', 389.00, 43.00, 432.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(79, 5, 12, '2025-08-19 12:00:00', 389.00, 33.00, 422.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(80, 4, 9, '2025-09-01 12:00:00', 229.00, 33.00, 262.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(81, 8, 4, '2025-09-09 12:00:00', 289.00, 38.00, 327.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(82, 7, 8, '2025-09-15 12:00:00', 359.00, 43.00, 402.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(83, 12, 6, '2025-09-22 12:00:00', 329.00, 38.00, 367.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(84, 6, 2, '2025-09-25 12:00:00', 459.00, 43.00, 502.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(85, 9, 13, '2025-10-10 12:00:00', 379.00, 33.00, 412.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(86, 10, 1, '2025-10-21 12:00:00', 349.00, 53.00, 402.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(87, 2, 11, '2025-10-27 12:00:00', 219.00, 28.00, 247.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(88, 1, 14, '2025-10-28 12:00:00', 389.00, 28.00, 417.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(89, 12, 6, '2025-11-07 12:00:00', 588.00, 38.00, 626.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(90, 11, 3, '2025-11-08 12:00:00', 379.00, 43.00, 422.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(91, 1, 14, '2025-11-10 12:00:00', 558.00, 28.00, 586.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(92, 8, 4, '2025-11-12 12:00:00', 1137.00, 46.00, 1183.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(93, 2, 11, '2025-11-21 12:00:00', 578.00, 28.00, 606.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(94, 6, 2, '2025-11-22 12:00:00', 279.00, 43.00, 322.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(95, 10, 1, '2025-11-25 12:00:00', 299.00, 53.00, 352.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(96, 9, 13, '2025-12-04 12:00:00', 658.00, 33.00, 691.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(97, 5, 12, '2025-12-12 12:00:00', 269.00, 33.00, 302.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(98, 4, 9, '2025-12-15 12:00:00', 389.00, 33.00, 422.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(99, 7, 8, '2025-12-22 12:00:00', 269.00, 43.00, 312.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(100, 1, 14, '2025-12-22 12:00:00', 369.00, 28.00, 397.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL);
INSERT INTO public.pedido (id, cliente_id, endereco_id, data, subtotal, frete, total, troco, status_pedido_id, entrega_nome, entrega_tipo_residencia, entrega_tipo_logradouro, entrega_logradouro, entrega_numero, entrega_bairro, entrega_cep, entrega_cidade, entrega_uf, entrega_pais, entrega_observacoes) VALUES
	(101, 9, 13, '2025-12-27 12:00:00', 419.00, 33.00, 452.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(102, 5, 12, '2026-01-07 12:00:00', 369.00, 33.00, 402.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(103, 6, 2, '2026-01-25 12:00:00', 578.00, 43.00, 621.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(104, 10, 1, '2026-01-28 12:00:00', 618.00, 53.00, 671.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(105, 7, 8, '2026-01-28 12:00:00', 299.00, 43.00, 342.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(106, 8, 4, '2026-02-03 12:00:00', 369.00, 38.00, 407.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(107, 11, 3, '2026-02-06 12:00:00', 389.00, 43.00, 432.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(108, 2, 11, '2026-02-16 12:00:00', 379.00, 28.00, 407.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(109, 12, 6, '2026-02-24 12:00:00', 229.00, 38.00, 267.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(110, 4, 9, '2026-03-03 12:00:00', 289.00, 33.00, 322.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(111, 4, 9, '2026-03-08 12:00:00', 518.00, 33.00, 551.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(112, 8, 4, '2026-03-15 12:00:00', 339.00, 38.00, 377.00, 0.00, 3, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(113, 12, 6, '2026-03-23 12:00:00', 249.00, 38.00, 287.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(114, 9, 13, '2026-04-05 12:00:00', 758.00, 33.00, 791.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(115, 10, 1, '2026-04-18 12:00:00', 299.00, 53.00, 352.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(116, 5, 12, '2026-04-21 12:00:00', 299.00, 33.00, 332.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(117, 7, 8, '2026-04-25 12:00:00', 229.00, 43.00, 272.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(118, 11, 3, '2026-04-25 12:00:00', 329.00, 43.00, 372.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(119, 2, 11, '2026-04-27 12:00:00', 578.00, 28.00, 606.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(120, 1, 14, '2026-05-02 12:00:00', 578.00, 28.00, 606.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(121, 6, 2, '2026-05-02 12:00:00', 329.00, 43.00, 372.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(122, 8, 4, '2026-05-14 12:00:00', 349.00, 38.00, 387.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(123, 2, 11, '2026-05-15 12:00:00', 289.00, 28.00, 317.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(124, 6, 2, '2026-05-22 12:00:00', 389.00, 43.00, 432.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(125, 1, 14, '2026-05-28 12:00:00', 409.00, 28.00, 437.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(126, 5, 12, '2026-06-01 12:00:00', 718.00, 33.00, 751.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(127, 10, 1, '2026-06-07 12:00:00', 369.00, 53.00, 422.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(128, 7, 8, '2026-06-13 12:00:00', 299.00, 43.00, 342.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(129, 9, 13, '2026-06-13 12:00:00', 389.00, 33.00, 422.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(130, 11, 3, '2026-06-15 12:00:00', 429.00, 43.00, 472.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(131, 4, 9, '2026-06-20 12:00:00', 289.00, 33.00, 322.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(132, 12, 6, '2026-07-01 12:00:00', 818.00, 38.00, 856.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(133, 7, 8, '2026-07-01 12:00:00', 349.00, 43.00, 392.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(134, 4, 9, '2026-07-06 12:00:00', 289.00, 33.00, 322.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(135, 9, 13, '2026-07-13 12:00:00', 827.00, 33.00, 860.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(136, 6, 2, '2026-07-17 12:00:00', 618.00, 43.00, 661.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(137, 2, 11, '2026-07-25 12:00:00', 538.00, 28.00, 566.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(138, 5, 12, '2026-08-08 12:00:00', 389.00, 33.00, 422.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(139, 12, 6, '2026-08-09 12:00:00', 798.00, 38.00, 836.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(140, 10, 1, '2026-08-14 12:00:00', 578.00, 53.00, 631.00, 0.00, 3, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(141, 11, 3, '2026-08-20 12:00:00', 718.00, 43.00, 761.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(142, 1, 14, '2026-08-20 12:00:00', 289.00, 28.00, 317.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(143, 8, 4, '2026-09-03 12:00:00', 369.00, 38.00, 407.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(144, 9, 13, '2026-09-07 12:00:00', 339.00, 33.00, 372.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(145, 1, 14, '2026-09-23 12:00:00', 389.00, 28.00, 417.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(146, 8, 4, '2026-09-28 12:00:00', 608.00, 38.00, 646.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(147, 12, 6, '2026-09-28 12:00:00', 638.00, 38.00, 676.00, 0.00, 5, 'Casa', 'Condomínio', 'Rua', 'T-55', '230', 'Setor Bueno', '74215170', 'Goiânia', 'GO', 'Brasil', NULL),
	(148, 11, 3, '2026-09-28 12:00:00', 269.00, 43.00, 312.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(149, 2, 11, '2026-10-06 12:00:00', 748.00, 28.00, 776.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(150, 10, 1, '2026-10-13 12:00:00', 289.00, 53.00, 342.00, 0.00, 3, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(151, 6, 2, '2026-10-20 12:00:00', 778.00, 43.00, 821.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(152, 7, 8, '2026-10-21 12:00:00', 249.00, 43.00, 292.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Boa Viagem', '3200', 'Boa Viagem', '51021000', 'Recife', 'PE', 'Brasil', 'Deixar na portaria'),
	(153, 5, 12, '2026-10-24 12:00:00', 329.00, 33.00, 362.00, 0.00, 3, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(154, 4, 9, '2026-10-24 12:00:00', 249.00, 33.00, 282.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(155, 10, 1, '2026-11-04 12:00:00', 608.00, 53.00, 661.00, 0.00, 5, 'Casa', 'Casa', 'Avenida', 'Djalma Batista', '1661', 'Chapada', '69050010', 'Manaus', 'AM', 'Brasil', NULL),
	(156, 2, 11, '2026-11-05 12:00:00', 518.00, 28.00, 546.00, 0.00, 4, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(157, 8, 4, '2026-11-05 12:00:00', 618.00, 38.00, 656.00, 0.00, 4, 'Escritório', 'Comercial', 'Avenida', 'W3 Sul', '510', 'Asa Sul', '70365900', 'Brasília', 'DF', 'Brasil', 'Recebe em horário comercial'),
	(158, 1, 14, '2026-11-05 12:00:00', 359.00, 28.00, 387.00, 0.00, 2, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(159, 6, 2, '2026-11-07 12:00:00', 229.00, 43.00, 272.00, 0.00, 2, 'Apartamento', 'Apartamento', 'Avenida', 'Oceânica', '880', 'Ondina', '40170010', 'Salvador', 'BA', 'Brasil', NULL),
	(160, 11, 3, '2026-11-09 12:00:00', 369.00, 43.00, 412.00, 0.00, 2, 'Apartamento', 'Apartamento', 'Avenida', 'Beira Mar', '2500', 'Meireles', '60165121', 'Fortaleza', 'CE', 'Brasil', 'Bloco B'),
	(161, 9, 13, '2026-11-12 12:00:00', 309.00, 33.00, 342.00, 0.00, 4, 'Casa', 'Casa', 'Rua', 'Lauro Linhares', '1010', 'Trindade', '88036002', 'Florianópolis', 'SC', 'Brasil', NULL),
	(162, 1, 14, '2026-05-15 12:00:00', 299.00, 28.00, 327.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(163, 2, 11, '2026-07-15 12:00:00', 578.00, 28.00, 606.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(164, 4, 9, '2026-09-15 12:00:00', 329.00, 33.00, 362.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(165, 1, 14, '2026-06-15 12:00:00', 668.00, 28.00, 696.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(166, 2, 11, '2026-08-15 12:00:00', 399.00, 28.00, 427.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(167, 5, 12, '2026-10-15 12:00:00', 339.00, 33.00, 372.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(168, 4, 9, '2026-07-15 12:00:00', 429.00, 33.00, 462.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(169, 5, 12, '2026-09-15 12:00:00', 389.00, 33.00, 422.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(170, 1, 14, '2026-08-15 12:00:00', 379.00, 28.00, 407.00, 0.00, 5, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(171, 2, 11, '2026-10-15 12:00:00', 319.00, 28.00, 347.00, 0.00, 5, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(172, 4, 9, '2026-06-15 12:00:00', 658.00, 33.00, 691.00, 0.00, 5, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(173, 1, 14, '2026-09-15 12:00:00', 479.00, 28.00, 507.00, 0.00, 4, 'Casa', 'Casa', 'Rua', 'das Palmeiras', '120', 'Pinheiros', '05422030', 'São Paulo', 'SP', 'Brasil', NULL),
	(174, 4, 9, '2026-10-15 12:00:00', 399.00, 33.00, 432.00, 0.00, 4, 'Escritório', 'Comercial', 'Avenida', 'Sete de Setembro', '1500', 'Centro', '80060070', 'Curitiba', 'PR', 'Brasil', 'Recebe em horário comercial'),
	(175, 2, 11, '2026-08-15 12:00:00', 289.00, 28.00, 317.00, 0.00, 2, 'Apartamento', 'Apartamento', 'Avenida', 'Atlântica', '2000', 'Copacabana', '22071900', 'Rio de Janeiro', 'RJ', 'Brasil', 'Portaria 24h'),
	(176, 5, 12, '2026-07-15 12:00:00', 279.00, 33.00, 312.00, 0.00, 2, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL),
	(177, 5, 12, '2026-09-15 12:00:00', 269.00, 33.00, 302.00, 0.00, 3, 'Apartamento', 'Apartamento', 'Rua', 'Padre Chagas', '88', 'Moinhos de Vento', '90570080', 'Porto Alegre', 'RS', 'Brasil', NULL);


--
-- Data for Name: tipo_cupom; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.tipo_cupom (id, desc_tipo) VALUES
	(1, 'TROCA'),
	(2, 'PROMOCIONAL');


--
-- Data for Name: troca; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: cupom; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.cupom (id, cliente_id, tipo_cupom_id, codigo, valor, is_utilizado, pedido_origem_id, troca_origem_id, data_cadastro) VALUES
	(1, 4, 1, 'TROCA-DF-080', 80.00, false, NULL, NULL, '2026-11-30 19:10:35.961103'),
	(2, 2, 1, 'TROCA-BT-120', 120.00, false, NULL, NULL, '2026-11-30 19:10:35.961103'),
	(3, 1, 1, 'TROCA-AP-300', 300.00, false, NULL, NULL, '2026-11-30 19:10:35.961103'),
	(4, 1, 1, 'TROCA-AP-045', 45.00, false, NULL, NULL, '2026-11-30 19:10:35.961103'),
	(5, 5, 2, 'PROMO-EL-20', 20.00, false, NULL, NULL, '2026-11-30 19:10:35.961103'),
	(6, 4, 2, 'PROMO-DF-25', 25.00, false, NULL, NULL, '2026-11-30 19:10:35.961103'),
	(7, 2, 2, 'PROMO-BT-30', 30.00, false, NULL, NULL, '2026-11-30 19:10:35.961103'),
	(8, 2, 2, 'PROMO-BT-280', 280.00, false, NULL, NULL, '2026-11-30 19:10:35.961103'),
	(9, 1, 2, 'PROMO-AP-20', 20.00, false, NULL, NULL, '2026-11-30 19:10:35.961103'),
	(10, 1, 2, 'PROMO-AP-50', 50.00, false, NULL, NULL, '2026-11-30 19:10:35.961103');


--
-- Data for Name: disco_categoria; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.disco_categoria (disco_id, categoria_id) VALUES
	(1, 51),
	(1, 55),
	(1, 68),
	(1, 6),
	(2, 41),
	(2, 11),
	(2, 3),
	(2, 56),
	(3, 5),
	(3, 9),
	(3, 27),
	(3, 63),
	(3, 24),
	(4, 6),
	(4, 24),
	(4, 23),
	(4, 5),
	(5, 11),
	(5, 54),
	(5, 56),
	(6, 42),
	(6, 6),
	(6, 5),
	(6, 32),
	(6, 7),
	(6, 48),
	(6, 23),
	(7, 63),
	(7, 3),
	(7, 40),
	(7, 6),
	(7, 5),
	(7, 51),
	(8, 23),
	(8, 21),
	(8, 42),
	(8, 6),
	(9, 8),
	(9, 61),
	(9, 20),
	(9, 50),
	(9, 68),
	(9, 38),
	(9, 43),
	(9, 6),
	(9, 58),
	(9, 9),
	(9, 3),
	(9, 40),
	(9, 14),
	(10, 23),
	(10, 6),
	(11, 6),
	(11, 68),
	(11, 51),
	(12, 5),
	(12, 33),
	(12, 6),
	(12, 23),
	(12, 8),
	(13, 9),
	(13, 52),
	(13, 70),
	(13, 11),
	(13, 56),
	(14, 6),
	(14, 68),
	(15, 6),
	(15, 23),
	(16, 9),
	(16, 66),
	(16, 3),
	(16, 5),
	(16, 27),
	(16, 31),
	(17, 6),
	(17, 68),
	(18, 27),
	(18, 63),
	(18, 5),
	(19, 6),
	(19, 63),
	(19, 9),
	(19, 24),
	(20, 6),
	(21, 3),
	(21, 16),
	(21, 11),
	(22, 23),
	(22, 24),
	(22, 51),
	(22, 6),
	(23, 51),
	(23, 22),
	(23, 3),
	(23, 6),
	(23, 30),
	(23, 68),
	(23, 29),
	(24, 68);
INSERT INTO public.disco_categoria (disco_id, categoria_id) VALUES
	(24, 6),
	(25, 11),
	(25, 16),
	(25, 41),
	(26, 5),
	(26, 62),
	(26, 8),
	(26, 47),
	(26, 7),
	(26, 31),
	(27, 67),
	(27, 11),
	(27, 65),
	(28, 42),
	(28, 68),
	(28, 23),
	(28, 24),
	(28, 6),
	(28, 21),
	(28, 5),
	(29, 5),
	(29, 51),
	(29, 6),
	(29, 24),
	(30, 9),
	(30, 16),
	(30, 3),
	(30, 56),
	(30, 26),
	(30, 11),
	(31, 44),
	(31, 3),
	(31, 69),
	(31, 28),
	(32, 6),
	(33, 16),
	(33, 11),
	(33, 41),
	(34, 9),
	(34, 55),
	(34, 6),
	(34, 24),
	(34, 5),
	(34, 48),
	(35, 3),
	(35, 22),
	(35, 51),
	(35, 68),
	(35, 30),
	(35, 55),
	(35, 6),
	(36, 6),
	(36, 68),
	(37, 34),
	(37, 36),
	(37, 11),
	(37, 37),
	(37, 67),
	(38, 31),
	(38, 48),
	(38, 24),
	(38, 55),
	(38, 5),
	(39, 40),
	(39, 27),
	(39, 29),
	(39, 3),
	(40, 6),
	(40, 68),
	(41, 24),
	(41, 6),
	(41, 51),
	(42, 68),
	(42, 6),
	(43, 12),
	(43, 60),
	(43, 64),
	(43, 11),
	(44, 9),
	(44, 11),
	(44, 27),
	(44, 8),
	(44, 52),
	(44, 60),
	(44, 5),
	(44, 17),
	(45, 6),
	(46, 41),
	(46, 16),
	(46, 11),
	(46, 53),
	(47, 6),
	(47, 22),
	(47, 55),
	(47, 68),
	(48, 7),
	(48, 5),
	(48, 63),
	(49, 6),
	(49, 68);
INSERT INTO public.disco_categoria (disco_id, categoria_id) VALUES
	(50, 51),
	(50, 6),
	(50, 68),
	(51, 15),
	(51, 18),
	(51, 11),
	(52, 6),
	(52, 23),
	(53, 35),
	(53, 11),
	(53, 16),
	(54, 5),
	(54, 11),
	(54, 31),
	(54, 52),
	(54, 46),
	(54, 9),
	(55, 6),
	(55, 68),
	(55, 51),
	(56, 6),
	(56, 43),
	(56, 66),
	(56, 10),
	(56, 40),
	(56, 57),
	(56, 45),
	(56, 3),
	(56, 58),
	(56, 68),
	(56, 8),
	(56, 9),
	(57, 24),
	(57, 6),
	(57, 51),
	(57, 23),
	(58, 11),
	(58, 49),
	(58, 5),
	(58, 56),
	(59, 24),
	(59, 6),
	(59, 63),
	(59, 9),
	(59, 48),
	(59, 5),
	(60, 11),
	(60, 5),
	(60, 9),
	(60, 24),
	(60, 51),
	(60, 6),
	(60, 68),
	(61, 5),
	(61, 24),
	(62, 11),
	(62, 56),
	(62, 19),
	(62, 1),
	(62, 13),
	(63, 68),
	(63, 6),
	(64, 21),
	(64, 23),
	(64, 6),
	(64, 48),
	(65, 59),
	(65, 63),
	(65, 5),
	(66, 68),
	(66, 24),
	(66, 6),
	(67, 24),
	(67, 48),
	(67, 6),
	(67, 5),
	(68, 25),
	(68, 6),
	(68, 49),
	(68, 51),
	(68, 23),
	(68, 33),
	(68, 5),
	(69, 38),
	(69, 9),
	(69, 6),
	(69, 51),
	(69, 3),
	(69, 29),
	(69, 24),
	(69, 5),
	(69, 39);


--
-- Data for Name: edicao; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.edicao (id, nome, descricao) VALUES
	(1, 'Primeira Prensagem', 'Lote original, prensado no ano em que o álbum saiu. É o que colecionador caça, e o que custa caro.'),
	(2, 'Reprensagem', 'Fabricado anos depois do lançamento original. Vem lacrado e custa bem menos — é o que mais sai em loja.'),
	(3, 'Remasterizado', 'A gravação original passou por retoque de áudio em estúdio, com tecnologia atual, antes de ir para o disco.'),
	(4, 'Splatter', 'Disco tingido em vez do preto clássico. No splatter o efeito imita tinta espirrada sobre o vinil.'),
	(5, 'Picture Disc', 'Imagem impressa direto na superfície tocável. Costuma soar um pouco pior que o vinil preto comum.');


--
-- Data for Name: disco_edicao; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.disco_edicao (disco_id, edicao_id) VALUES
	(1, 1),
	(2, 2),
	(3, 5),
	(3, 2),
	(4, 2),
	(5, 3),
	(5, 2),
	(6, 1),
	(7, 2),
	(8, 2),
	(9, 1),
	(10, 1),
	(11, 2),
	(12, 2),
	(13, 2),
	(14, 1),
	(14, 4),
	(15, 2),
	(16, 2),
	(17, 1),
	(18, 2),
	(19, 1),
	(19, 4),
	(20, 1),
	(21, 2),
	(22, 2),
	(23, 2),
	(24, 1),
	(25, 4),
	(25, 2),
	(26, 2),
	(27, 1),
	(28, 1),
	(29, 2),
	(30, 1),
	(31, 2),
	(32, 1),
	(33, 2),
	(34, 2),
	(35, 1),
	(36, 1),
	(37, 3),
	(37, 2),
	(38, 1),
	(39, 2),
	(40, 1),
	(40, 4),
	(41, 2),
	(42, 1),
	(43, 3),
	(43, 2),
	(44, 2),
	(45, 1),
	(46, 2),
	(47, 1),
	(48, 2),
	(49, 4),
	(49, 1),
	(50, 4),
	(50, 1),
	(51, 2),
	(51, 3),
	(52, 2),
	(53, 2),
	(53, 3),
	(54, 2),
	(55, 1),
	(56, 1),
	(57, 2),
	(58, 2),
	(59, 4),
	(59, 2),
	(60, 1),
	(61, 1),
	(62, 2),
	(63, 4),
	(63, 2),
	(64, 2),
	(65, 2),
	(66, 1),
	(67, 1),
	(68, 2),
	(69, 2);


--
-- Data for Name: fornecedor; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.fornecedor (id, nome) VALUES
	(1, 'Universal Music Brasil'),
	(2, 'Sony Music Entertainment'),
	(3, 'Warner Music Brasil'),
	(4, 'Polysom Indústria Fonográfica'),
	(5, 'Tratore Distribuidora'),
	(6, 'Import LP Distribuidora');


--
-- Data for Name: entrada_estoque; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.entrada_estoque (id, disco_id, fornecedor_id, quantidade, valor_custo, data_entrada, data_cadastro) VALUES
	(1, 1, 2, 10, 213.95, '2025-11-10', '2026-11-30 19:11:00.206103'),
	(2, 1, 2, 9, 243.13, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(3, 2, 1, 7, 185.41, '2025-05-20', '2026-11-30 19:11:00.206103'),
	(4, 2, 1, 6, 218.13, '2026-07-02', '2026-11-30 19:11:00.206103'),
	(5, 3, 4, 8, 107.77, '2024-09-05', '2026-11-30 19:11:00.206103'),
	(6, 3, 2, 8, 121.24, '2025-06-18', '2026-11-30 19:11:00.206103'),
	(7, 3, 2, 10, 134.71, '2026-05-10', '2026-11-30 19:11:00.206103'),
	(8, 4, 1, 11, 211.18, '2026-01-15', '2026-11-30 19:11:00.206103'),
	(9, 5, 4, 6, 144.22, '2024-07-22', '2026-11-30 19:11:00.206103'),
	(10, 5, 3, 7, 161.81, '2025-09-11', '2026-11-30 19:11:00.206103'),
	(11, 5, 3, 8, 175.88, '2026-06-05', '2026-11-30 19:11:00.206103'),
	(12, 6, 1, 6, 207.57, '2025-08-14', '2026-11-30 19:11:00.206103'),
	(13, 6, 1, 7, 230.63, '2026-06-30', '2026-11-30 19:11:00.206103'),
	(14, 7, 6, 9, 185.24, '2026-09-02', '2026-11-30 19:11:00.206103'),
	(15, 8, 2, 16, 170.00, '2026-08-26', '2026-11-30 19:11:00.206103'),
	(16, 9, 6, 7, 178.73, '2025-02-14', '2026-11-30 19:11:00.206103'),
	(17, 9, 5, 6, 195.55, '2025-10-30', '2026-11-30 19:11:00.206103'),
	(18, 9, 5, 8, 210.27, '2026-06-12', '2026-11-30 19:11:00.206103'),
	(19, 10, 6, 6, 175.58, '2024-06-25', '2026-11-30 19:11:00.206103'),
	(20, 10, 6, 6, 199.52, '2025-04-17', '2026-11-30 19:11:00.206103'),
	(21, 11, 1, 12, 199.38, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(22, 12, 1, 19, 222.94, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(23, 13, 1, 14, 170.00, '2026-08-05', '2026-11-30 19:11:00.206103'),
	(24, 14, 1, 9, 180.48, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(25, 15, 6, 9, 161.43, '2026-08-19', '2026-11-30 19:11:00.206103'),
	(26, 16, 2, 8, 204.29, '2026-07-15', '2026-11-30 19:11:00.206103'),
	(27, 17, 6, 8, 175.71, '2026-01-27', '2026-11-30 19:11:00.206103'),
	(28, 18, 1, 11, 222.94, '2026-08-12', '2026-11-30 19:11:00.206103'),
	(29, 19, 6, 5, 170.95, '2026-02-20', '2026-11-30 19:11:00.206103'),
	(30, 20, 6, 20, 161.62, '2026-07-22', '2026-11-30 19:11:00.206103'),
	(31, 21, 3, 13, 199.41, '2026-07-15', '2026-11-30 19:11:00.206103'),
	(32, 22, 1, 12, 185.24, '2026-07-08', '2026-11-30 19:11:00.206103'),
	(33, 23, 1, 9, 185.24, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(34, 24, 3, 10, 151.16, '2026-02-10', '2026-11-30 19:11:00.206103'),
	(35, 24, 3, 8, 167.17, '2026-05-22', '2026-11-30 19:11:00.206103'),
	(36, 24, 3, 10, 177.84, '2026-08-01', '2026-11-30 19:11:00.206103'),
	(37, 25, 5, 9, 153.45, '2025-04-02', '2026-11-30 19:11:00.206103'),
	(38, 25, 5, 9, 174.38, '2026-07-20', '2026-11-30 19:11:00.206103'),
	(39, 26, 4, 12, 158.24, '2026-08-12', '2026-11-30 19:11:00.206103'),
	(40, 27, 4, 5, 129.50, '2024-10-30', '2026-11-30 19:11:00.206103'),
	(41, 27, 3, 5, 152.35, '2026-03-18', '2026-11-30 19:11:00.206103'),
	(42, 28, 1, 6, 182.22, '2025-07-09', '2026-11-30 19:11:00.206103'),
	(43, 28, 1, 8, 211.88, '2026-06-25', '2026-11-30 19:11:00.206103'),
	(44, 29, 1, 5, 173.82, '2025-03-11', '2026-11-30 19:11:00.206103'),
	(45, 29, 1, 5, 193.13, '2026-04-28', '2026-11-30 19:11:00.206103'),
	(46, 30, 1, 14, 230.62, '2026-07-22', '2026-11-30 19:11:00.206103'),
	(47, 31, 1, 8, 185.24, '2026-08-26', '2026-11-30 19:11:00.206103'),
	(48, 32, 1, 22, 210.27, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(49, 33, 5, 17, 168.12, '2026-07-22', '2026-11-30 19:11:00.206103'),
	(50, 34, 1, 9, 218.57, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(51, 35, 1, 20, 255.62, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(52, 36, 1, 9, 228.10, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(53, 37, 1, 21, 193.53, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(54, 38, 2, 6, 199.38, '2025-12-01', '2026-11-30 19:11:00.206103'),
	(55, 39, 6, 11, 194.76, '2026-07-15', '2026-11-30 19:11:00.206103'),
	(56, 40, 1, 9, 204.29, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(57, 41, 5, 3, 204.29, '2026-02-25', '2026-11-30 19:11:00.206103'),
	(58, 42, 6, 4, 170.95, '2026-01-15', '2026-11-30 19:11:00.206103'),
	(59, 43, 1, 15, 128.82, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(60, 44, 1, 16, 146.47, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(61, 45, 5, 6, 173.46, '2024-12-03', '2026-11-30 19:11:00.206103'),
	(62, 45, 5, 6, 199.38, '2026-02-08', '2026-11-30 19:11:00.206103'),
	(63, 46, 2, 15, 168.12, '2026-08-26', '2026-11-30 19:11:00.206103'),
	(64, 47, 1, 10, 199.52, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(65, 48, 2, 13, 146.47, '2026-08-19', '2026-11-30 19:11:00.206103'),
	(66, 49, 6, 9, 154.62, '2025-01-20', '2026-11-30 19:11:00.206103'),
	(67, 49, 2, 9, 175.71, '2025-11-05', '2026-11-30 19:11:00.206103'),
	(68, 50, 1, 13, 224.38, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(69, 51, 2, 8, 134.44, '2024-06-10', '2026-11-30 19:11:00.206103'),
	(70, 51, 2, 6, 149.38, '2025-02-14', '2026-11-30 19:11:00.206103'),
	(71, 52, 1, 17, 211.88, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(72, 53, 1, 24, 170.00, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(73, 54, 3, 15, 170.00, '2026-08-19', '2026-11-30 19:11:00.206103'),
	(74, 55, 1, 9, 175.71, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(75, 56, 6, 10, 171.00, '2024-11-08', '2026-11-30 19:11:00.206103'),
	(76, 56, 6, 10, 190.00, '2025-08-19', '2026-11-30 19:11:00.206103'),
	(77, 57, 1, 9, 190.00, '2026-07-08', '2026-11-30 19:11:00.206103'),
	(78, 58, 6, 8, 151.90, '2026-08-12', '2026-11-30 19:11:00.206103'),
	(79, 59, 6, 5, 179.57, '2025-05-06', '2026-11-30 19:11:00.206103'),
	(80, 59, 6, 5, 199.52, '2026-03-21', '2026-11-30 19:11:00.206103'),
	(81, 60, 1, 25, 215.68, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(82, 61, 1, 18, 230.62, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(83, 62, 2, 10, 170.00, '2026-08-05', '2026-11-30 19:11:00.206103'),
	(84, 63, 6, 7, 180.48, '2026-01-09', '2026-11-30 19:11:00.206103'),
	(85, 64, 2, 16, 193.53, '2026-07-08', '2026-11-30 19:11:00.206103'),
	(86, 65, 1, 19, 174.38, '2026-09-02', '2026-11-30 19:11:00.206103'),
	(87, 66, 1, 11, 218.12, '2026-06-15', '2026-11-30 19:11:00.206103'),
	(88, 67, 6, 12, 166.19, '2026-07-29', '2026-11-30 19:11:00.206103'),
	(89, 68, 2, 6, 217.06, '2026-09-10', '2026-11-30 19:11:00.206103'),
	(90, 68, 2, 4, 212.40, '2026-09-24', '2026-11-30 19:11:00.206103'),
	(91, 69, 6, 7, 170.95, '2026-09-17', '2026-11-30 19:11:00.206103');


--
-- Data for Name: interacao_assistente; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.interacao_assistente (id, cliente_id, pergunta, resposta, contexto_cliente, modelo, is_util, data_avaliacao, data_cadastro) VALUES
	(43, 1, 'Me recomenda uns discos', 'Ana, acho que você vai curtir Random Access Memories (Daft Punk), Un Verano Sin Ti (Bad Bunny) e Long.Live.A$AP (ASAP Rocky).', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1', NULL, NULL, '2026-11-30 22:45:56.421209'),
	(1, 1, 'Me recomenda uns discos?', 'Pelo que você já levou, separei dois discos que combinam com você e uma descoberta fora do que você costuma ouvir.', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-01 19:00:00', '2026-10-01 19:00:00'),
	(2, 1, 'Tem mais alguma coisa de Travis Scott?', 'Tem sim: estes dois de Travis Scott ainda não estão na sua coleção.', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-02 19:00:00', '2026-10-02 19:00:00'),
	(44, 2, 'Me recomenda uns discos', 'Bruno, acho que você vai curtir estes:', 'PERFIL DO CLIENTE
Nome: Bruno
Gêneros e estilos preferidos: Rock, Alternative Rock, Psychedelic Rock
Compras, da mais recente para a mais antiga:
- 2026-11 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-11 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-10 | Awaken, My Love! | Childish Gambino | Funk / Soul, Contemporary R&B, Funk, Neo Soul, Psychedelic
- 2026-10 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2026-10 | Love Sick | Don Toliver | Hip Hop, Contemporary R&B, Trap
- 2026-08 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-08 | Late Registration | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2026-07 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2026-07 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-05 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-04 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2026-02 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-11 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2025-10 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-01 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-01 | Octane | Don Toliver | Hip Hop, Trap
- 2024-11 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-10 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1', NULL, NULL, '2026-11-30 22:45:58.778844'),
	(3, 1, 'De que ano é o disco The Miseducation Of Lauryn Hill?', 'The Miseducation Of Lauryn Hill, de Lauryn Hill, saiu em 1998.', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-03 19:00:00', '2026-10-03 19:00:00'),
	(4, 1, 'Quero algo pra ouvir num dia de chuva.', 'Pra dia de chuva, vale um som mais calmo e introspectivo. Separei estes:', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-04 19:00:00', '2026-10-04 19:00:00'),
	(45, 1, 'qual melhor disco voador comprar para meu amigo de marte', 'qual um disco lançamento que me recomenda', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1', NULL, NULL, '2026-11-30 22:49:40.407987'),
	(5, 2, 'O que eu deveria ouvir agora?', 'Olhando o seu histórico, estes dois são a sua cara, e o terceiro é uma descoberta pra variar.', 'PERFIL DO CLIENTE
Nome: Bruno
Gêneros e estilos preferidos: Rock, Psychedelic Rock, Alternative Rock
Compras, da mais recente para a mais antiga:
- 2026-11 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-11 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-10 | Awaken, My Love! | Childish Gambino | Funk / Soul, Contemporary R&B, Funk, Neo Soul, Psychedelic
- 2026-10 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2026-10 | Love Sick | Don Toliver | Hip Hop, Contemporary R&B, Trap
- 2026-08 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-08 | Late Registration | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2026-07 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2026-07 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-05 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-04 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2026-02 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-11 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2025-10 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-01 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-01 | Octane | Don Toliver | Hip Hop, Trap
- 2024-11 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-10 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-05 19:00:00', '2026-10-05 19:00:00'),
	(46, 1, 'qual melhor disco de freio', 'Desculpe, Ana, só ajudo com discos de vinil.', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1', NULL, NULL, '2026-11-30 22:50:04.36109'),
	(6, 2, 'Tem mais alguma coisa de Childish Gambino?', 'Tem sim: falta este de Childish Gambino na sua coleção.', 'PERFIL DO CLIENTE
Nome: Bruno
Gêneros e estilos preferidos: Rock, Psychedelic Rock, Alternative Rock
Compras, da mais recente para a mais antiga:
- 2026-11 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-11 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-10 | Awaken, My Love! | Childish Gambino | Funk / Soul, Contemporary R&B, Funk, Neo Soul, Psychedelic
- 2026-10 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2026-10 | Love Sick | Don Toliver | Hip Hop, Contemporary R&B, Trap
- 2026-08 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-08 | Late Registration | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2026-07 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2026-07 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-05 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-04 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2026-02 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-11 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2025-10 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-01 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-01 | Octane | Don Toliver | Hip Hop, Trap
- 2024-11 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-10 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-06 19:00:00', '2026-10-06 19:00:00'),
	(47, 1, 'qual melhor disco para eu comprar quando o freio do meu carro nao funciona', 'Desculpe, Ana, só ajudo com discos de vinil.', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1', NULL, NULL, '2026-11-30 22:50:31.075913'),
	(7, 2, 'Quantas faixas tem o disco Illmatic?', 'Illmatic, de Nas, tem 10 faixas.', 'PERFIL DO CLIENTE
Nome: Bruno
Gêneros e estilos preferidos: Rock, Psychedelic Rock, Alternative Rock
Compras, da mais recente para a mais antiga:
- 2026-11 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-11 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-10 | Awaken, My Love! | Childish Gambino | Funk / Soul, Contemporary R&B, Funk, Neo Soul, Psychedelic
- 2026-10 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2026-10 | Love Sick | Don Toliver | Hip Hop, Contemporary R&B, Trap
- 2026-08 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-08 | Late Registration | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2026-07 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2026-07 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-05 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-04 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2026-02 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-11 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2025-10 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-01 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-01 | Octane | Don Toliver | Hip Hop, Trap
- 2024-11 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-10 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-07 19:00:00', '2026-10-07 19:00:00'),
	(48, 1, 'qual melhor disco de hip hop americano', 'Estes são os mais vendidos de Hip Hop:', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1', NULL, NULL, '2026-11-30 22:50:51.170995'),
	(49, 1, 'qual disco de pizza para realizar uma noite de pizza ouvindo baby keem', 'Desculpe, Ana, só ajudo com discos de vinil.', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1', NULL, NULL, '2026-11-30 22:51:28.950982'),
	(8, 2, 'Quero algo calmo pra ouvir estudando.', 'Esse aqui tem bastante energia e vai te deixar ligado nos estudos!', 'PERFIL DO CLIENTE
Nome: Bruno
Gêneros e estilos preferidos: Rock, Psychedelic Rock, Alternative Rock
Compras, da mais recente para a mais antiga:
- 2026-11 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-11 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-10 | Awaken, My Love! | Childish Gambino | Funk / Soul, Contemporary R&B, Funk, Neo Soul, Psychedelic
- 2026-10 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2026-10 | Love Sick | Don Toliver | Hip Hop, Contemporary R&B, Trap
- 2026-08 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-08 | Late Registration | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2026-07 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2026-07 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-05 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-04 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2026-02 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-11 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2025-10 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-05 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-01 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-01 | Octane | Don Toliver | Hip Hop, Trap
- 2024-11 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-10 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', false, '2026-10-08 19:00:00', '2026-10-08 19:00:00'),
	(50, 1, 'qual melhor disco voador comprar para meu amigo de marte', 'Desculpe, Ana, só ajudo com discos de vinil.', 'PERFIL DO CLIENTE
Nome: Ana
Gêneros e estilos preferidos: Electronic, Psychedelic Rock, Synth-pop
Compras, da mais recente para a mais antiga:
- 2026-11 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2026-09 | Man On The Moon: The End Of Day | Kid Cudi | Electronic, Funk / Soul, Hip Hop, House, Pop Rap, Soul
- 2026-09 | Culture II | Migos | Hip Hop, Trap
- 2026-08 | Pet Sounds | The Beach Boys | Pop, Rock, Pop Rock, Psychedelic Rock, Vocal
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2026-06 | Rodeo | Travis Scott | Hip Hop, Trap
- 2026-05 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2026-05 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2026-05 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2025-12 | Stankonia | OutKast | Funk / Soul, Hip Hop, Conscious, Crunk, Gangsta, P.Funk, Pop Rap
- 2025-11 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2025-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2025-07 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rodeo | Travis Scott | Hip Hop, Trap
- 2025-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-12 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2024-05 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1', NULL, NULL, '2026-11-30 22:51:37.420535'),
	(9, 4, 'Quero renovar a coleção. O que você sugere?', 'Separei dois discos pensando no seu gosto e incluí uma descoberta que clientes parecidos com você costumam levar.', 'PERFIL DO CLIENTE
Nome: Diego
Gêneros e estilos preferidos: Rock, Thrash, Trap
Compras, da mais recente para a mais antiga:
- 2026-10 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-10 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2026-09 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-07 | Random Access Memories | Daft Punk | Electronic, Funk / Soul, Pop, Disco, Funk, Synth-pop
- 2026-07 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-06 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-06 | The Slow Rush | Tame Impala | Electronic, Pop, Rock, Alternative Rock, Dance-pop, Psychedelic Rock
- 2026-06 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2026-03 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-03 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2026-03 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2025-12 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-09 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2025-08 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2025-04 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2025-01 | It Takes A Nation Of Millions To Hold Us Back | Public Enemy | Hip Hop, Conscious
- 2025-01 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-11 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap
- 2024-11 | At. Long. Last. A$AP | ASAP Rocky | Hip Hop, Cloud Rap, Psychedelic, Trap
- 2024-07 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock', 'Carga de demonstração', true, '2026-10-09 19:00:00', '2026-10-09 19:00:00'),
	(10, 4, 'Tem mais alguma coisa de Metallica?', 'Tem sim: falta este de Metallica na sua coleção.', 'PERFIL DO CLIENTE
Nome: Diego
Gêneros e estilos preferidos: Rock, Thrash, Trap
Compras, da mais recente para a mais antiga:
- 2026-10 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-10 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2026-09 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-07 | Random Access Memories | Daft Punk | Electronic, Funk / Soul, Pop, Disco, Funk, Synth-pop
- 2026-07 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-06 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-06 | The Slow Rush | Tame Impala | Electronic, Pop, Rock, Alternative Rock, Dance-pop, Psychedelic Rock
- 2026-06 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2026-03 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-03 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2026-03 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2025-12 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-09 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2025-08 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2025-04 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2025-01 | It Takes A Nation Of Millions To Hold Us Back | Public Enemy | Hip Hop, Conscious
- 2025-01 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-11 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap
- 2024-11 | At. Long. Last. A$AP | ASAP Rocky | Hip Hop, Cloud Rap, Psychedelic, Trap
- 2024-07 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock', 'Carga de demonstração', true, '2026-10-10 19:00:00', '2026-10-10 19:00:00'),
	(11, 4, 'Que tipo de som é o disco The College Dropout?', 'É Hip Hop, com Pop Rap, Conscious, Contemporary R&B.', 'PERFIL DO CLIENTE
Nome: Diego
Gêneros e estilos preferidos: Rock, Thrash, Trap
Compras, da mais recente para a mais antiga:
- 2026-10 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-10 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2026-09 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-07 | Random Access Memories | Daft Punk | Electronic, Funk / Soul, Pop, Disco, Funk, Synth-pop
- 2026-07 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-06 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2026-06 | The Slow Rush | Tame Impala | Electronic, Pop, Rock, Alternative Rock, Dance-pop, Psychedelic Rock
- 2026-06 | Purple Rain | Prince And The Revolution | Funk / Soul, Pop, Rock, Funk, Minneapolis Sound, Pop Rock
- 2026-03 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-03 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2026-03 | Are You Experienced | The Jimi Hendrix Experience | Blues, Rock, Acid Rock, Blues Rock, Psychedelic Rock
- 2025-12 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-09 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2025-08 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2025-04 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2025-01 | It Takes A Nation Of Millions To Hold Us Back | Public Enemy | Hip Hop, Conscious
- 2025-01 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-11 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap
- 2024-11 | At. Long. Last. A$AP | ASAP Rocky | Hip Hop, Cloud Rap, Psychedelic, Trap
- 2024-07 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock', 'Carga de demonstração', true, '2026-10-11 19:00:00', '2026-10-11 19:00:00'),
	(12, 5, 'Tô sem ideia do próximo disco. Me ajuda?', 'Pelo que você já levou, separei dois discos que combinam com você e uma descoberta fora do que você costuma ouvir.', 'PERFIL DO CLIENTE
Nome: Eduarda
Gêneros e estilos preferidos: Hip Hop, Neo Soul, Contemporary R&B
Compras, da mais recente para a mais antiga:
- 2026-10 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2026-09 | Mezzanine | Massive Attack | Electronic, Downtempo, Leftfield, Trip Hop
- 2026-08 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-07 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2026-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2026-04 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-01 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2025-12 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | OK Computer | Radiohead | Electronic, Rock, Alternative Rock
- 2025-04 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-12 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-11 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2024-11 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2024-10 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-05 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-05 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2024-04 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-04 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap', 'Carga de demonstração', true, '2026-10-12 19:00:00', '2026-10-12 19:00:00'),
	(13, 5, 'Tem mais alguma coisa de Kendrick Lamar?', 'Tem sim: estes dois de Kendrick Lamar ainda não estão na sua coleção.', 'PERFIL DO CLIENTE
Nome: Eduarda
Gêneros e estilos preferidos: Hip Hop, Neo Soul, Contemporary R&B
Compras, da mais recente para a mais antiga:
- 2026-10 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2026-09 | Mezzanine | Massive Attack | Electronic, Downtempo, Leftfield, Trip Hop
- 2026-08 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-07 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2026-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2026-04 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-01 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2025-12 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | OK Computer | Radiohead | Electronic, Rock, Alternative Rock
- 2025-04 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-12 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-11 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2024-11 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2024-10 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-05 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-05 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2024-04 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-04 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap', 'Carga de demonstração', true, '2026-10-13 19:00:00', '2026-10-13 19:00:00'),
	(27, 8, 'Quero algo pra ouvir num dia de chuva.', 'Pra dia de chuva, vale um som mais calmo e introspectivo. Separei estes:', 'PERFIL DO CLIENTE
Nome: Henrique
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-11 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2026-11 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-09 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-09 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2026-09 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2026-05 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2026-02 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2025-11 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2025-11 | Let God Sort Em Out | Clipse | Hip Hop
- 2025-09 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2025-05 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2025-03 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2024-08 | God Does Like Ugly | J.I.D | Hip Hop
- 2024-02 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap', 'Carga de demonstração', true, '2026-10-27 19:00:00', '2026-10-27 19:00:00'),
	(14, 5, 'Quem gravou o disco Blonde?', 'Blonde é de Frank Ocean, lançado em 2016.', 'PERFIL DO CLIENTE
Nome: Eduarda
Gêneros e estilos preferidos: Hip Hop, Neo Soul, Contemporary R&B
Compras, da mais recente para a mais antiga:
- 2026-10 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2026-09 | Mezzanine | Massive Attack | Electronic, Downtempo, Leftfield, Trip Hop
- 2026-08 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-07 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2026-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2026-04 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-01 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2025-12 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | OK Computer | Radiohead | Electronic, Rock, Alternative Rock
- 2025-04 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-12 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-11 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2024-11 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2024-10 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-05 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-05 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2024-04 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-04 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap', 'Carga de demonstração', true, '2026-10-14 19:00:00', '2026-10-14 19:00:00'),
	(15, 5, 'Quero algo pra ouvir num dia de chuva.', 'Pra dia de chuva, vale um som mais calmo e introspectivo. Separei estes:', 'PERFIL DO CLIENTE
Nome: Eduarda
Gêneros e estilos preferidos: Hip Hop, Neo Soul, Contemporary R&B
Compras, da mais recente para a mais antiga:
- 2026-10 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2026-09 | Mezzanine | Massive Attack | Electronic, Downtempo, Leftfield, Trip Hop
- 2026-08 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-07 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2026-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2026-04 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-01 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2025-12 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | OK Computer | Radiohead | Electronic, Rock, Alternative Rock
- 2025-04 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-12 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-11 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2024-11 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2024-10 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-05 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-05 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2024-04 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-04 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap', 'Carga de demonstração', true, '2026-10-15 19:00:00', '2026-10-15 19:00:00'),
	(16, 5, 'Me indica um disco que eu ainda não tenha.', 'Acho que você vai gostar deste:', 'PERFIL DO CLIENTE
Nome: Eduarda
Gêneros e estilos preferidos: Hip Hop, Neo Soul, Contemporary R&B
Compras, da mais recente para a mais antiga:
- 2026-10 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2026-09 | Mezzanine | Massive Attack | Electronic, Downtempo, Leftfield, Trip Hop
- 2026-08 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-07 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2026-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2026-04 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-01 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2025-12 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | OK Computer | Radiohead | Electronic, Rock, Alternative Rock
- 2025-04 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-12 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-11 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2024-11 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2024-10 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2024-05 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-05 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2024-04 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-04 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap', 'Carga de demonstração', false, '2026-10-16 19:00:00', '2026-10-16 19:00:00'),
	(17, 6, 'Me surpreende com umas recomendações.', 'Olhando o seu histórico, estes dois são a sua cara, e o terceiro é uma descoberta pra variar.', 'PERFIL DO CLIENTE
Nome: Felipe
Gêneros e estilos preferidos: Latin, Reggaeton, Funk / Soul
Compras, da mais recente para a mais antiga:
- 2026-11 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2026-10 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-07 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2026-07 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2026-05 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap
- 2026-05 | Octane | Don Toliver | Hip Hop, Trap
- 2026-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2025-11 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2025-09 | Blonde | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Psychedelic
- 2025-08 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-08 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2025-05 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2024-12 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2024-05 | Is This It | The Strokes | Rock, Alternative Rock, Indie Rock, Post-Punk
- 2024-02 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-17 19:00:00', '2026-10-17 19:00:00'),
	(18, 6, 'Tem mais alguma coisa de Travis Scott?', 'Tem sim: estes três de Travis Scott ainda não estão na sua coleção.', 'PERFIL DO CLIENTE
Nome: Felipe
Gêneros e estilos preferidos: Latin, Reggaeton, Funk / Soul
Compras, da mais recente para a mais antiga:
- 2026-11 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2026-10 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-07 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2026-07 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2026-05 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap
- 2026-05 | Octane | Don Toliver | Hip Hop, Trap
- 2026-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2025-11 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2025-09 | Blonde | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Psychedelic
- 2025-08 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-08 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2025-05 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2024-12 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2024-05 | Is This It | The Strokes | Rock, Alternative Rock, Indie Rock, Post-Punk
- 2024-02 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-18 19:00:00', '2026-10-18 19:00:00'),
	(19, 6, 'De que ano é o disco Awaken, My Love!?', 'Awaken, My Love!, de Childish Gambino, saiu em 2016.', 'PERFIL DO CLIENTE
Nome: Felipe
Gêneros e estilos preferidos: Latin, Reggaeton, Funk / Soul
Compras, da mais recente para a mais antiga:
- 2026-11 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2026-10 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-07 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2026-07 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2026-05 | Astroworld | Travis Scott | Hip Hop, Pop Rap, Psychedelic, Trap
- 2026-05 | Octane | Don Toliver | Hip Hop, Trap
- 2026-01 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2025-11 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2025-09 | Blonde | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Psychedelic
- 2025-08 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-08 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2025-05 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2025-05 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2024-12 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-10 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2024-05 | Is This It | The Strokes | Rock, Alternative Rock, Indie Rock, Post-Punk
- 2024-02 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap', 'Carga de demonstração', true, '2026-10-19 19:00:00', '2026-10-19 19:00:00'),
	(20, 7, 'Que discos combinam comigo?', 'Separei dois discos pensando no seu gosto e incluí uma descoberta que clientes parecidos com você costumam levar.', 'PERFIL DO CLIENTE
Nome: Gabriela
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-10 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-07 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2026-06 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-04 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2026-01 | Let God Sort Em Out | Clipse | Hip Hop
- 2025-12 | Is This It | The Strokes | Rock, Alternative Rock, Indie Rock, Post-Punk
- 2025-09 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2025-04 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2025-02 | Whole Lotta Red | Playboi Carti | Hip Hop, Trap
- 2024-12 | Mezzanine | Massive Attack | Electronic, Downtempo, Leftfield, Trip Hop
- 2024-10 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-06 | The Score | Fugees | Hip Hop, Boom Bap, Conscious, Neo Soul', 'Carga de demonstração', true, '2026-10-20 19:00:00', '2026-10-20 19:00:00'),
	(21, 7, 'Tem mais alguma coisa de Tame Impala?', 'Tem sim: falta este de Tame Impala na sua coleção.', 'PERFIL DO CLIENTE
Nome: Gabriela
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-10 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-07 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2026-06 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-04 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2026-01 | Let God Sort Em Out | Clipse | Hip Hop
- 2025-12 | Is This It | The Strokes | Rock, Alternative Rock, Indie Rock, Post-Punk
- 2025-09 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2025-04 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2025-02 | Whole Lotta Red | Playboi Carti | Hip Hop, Trap
- 2024-12 | Mezzanine | Massive Attack | Electronic, Downtempo, Leftfield, Trip Hop
- 2024-10 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-06 | The Score | Fugees | Hip Hop, Boom Bap, Conscious, Neo Soul', 'Carga de demonstração', true, '2026-10-21 19:00:00', '2026-10-21 19:00:00'),
	(22, 7, 'Quantas faixas tem o disco Mezmerize?', 'Mezmerize, de System Of A Down, tem 11 faixas.', 'PERFIL DO CLIENTE
Nome: Gabriela
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-10 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-07 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2026-06 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-04 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2026-01 | Let God Sort Em Out | Clipse | Hip Hop
- 2025-12 | Is This It | The Strokes | Rock, Alternative Rock, Indie Rock, Post-Punk
- 2025-09 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2025-04 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2025-02 | Whole Lotta Red | Playboi Carti | Hip Hop, Trap
- 2024-12 | Mezzanine | Massive Attack | Electronic, Downtempo, Leftfield, Trip Hop
- 2024-10 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-06 | The Score | Fugees | Hip Hop, Boom Bap, Conscious, Neo Soul', 'Carga de demonstração', true, '2026-10-22 19:00:00', '2026-10-22 19:00:00'),
	(23, 7, 'Quero algo calmo pra ouvir estudando.', 'Esse aqui tem bastante energia e vai te deixar ligado nos estudos!', 'PERFIL DO CLIENTE
Nome: Gabriela
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-10 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-07 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2026-06 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-04 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2026-01 | Let God Sort Em Out | Clipse | Hip Hop
- 2025-12 | Is This It | The Strokes | Rock, Alternative Rock, Indie Rock, Post-Punk
- 2025-09 | The Melodic Blue | Baby Keem | Hip Hop, Pop Rap, Trap
- 2025-04 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2025-02 | Whole Lotta Red | Playboi Carti | Hip Hop, Trap
- 2024-12 | Mezzanine | Massive Attack | Electronic, Downtempo, Leftfield, Trip Hop
- 2024-10 | Favourite Worst Nightmare | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-06 | The Score | Fugees | Hip Hop, Boom Bap, Conscious, Neo Soul', 'Carga de demonstração', false, '2026-10-23 19:00:00', '2026-10-23 19:00:00'),
	(24, 8, 'Me recomenda uns discos?', 'Pelo que você já levou, separei dois discos que combinam com você e uma descoberta fora do que você costuma ouvir.', 'PERFIL DO CLIENTE
Nome: Henrique
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-11 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2026-11 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-09 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-09 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2026-09 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2026-05 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2026-02 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2025-11 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2025-11 | Let God Sort Em Out | Clipse | Hip Hop
- 2025-09 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2025-05 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2025-03 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2024-08 | God Does Like Ugly | J.I.D | Hip Hop
- 2024-02 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap', 'Carga de demonstração', true, '2026-10-24 19:00:00', '2026-10-24 19:00:00'),
	(25, 8, 'Tem mais alguma coisa de Kendrick Lamar?', 'Tem sim: estes dois de Kendrick Lamar ainda não estão na sua coleção.', 'PERFIL DO CLIENTE
Nome: Henrique
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-11 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2026-11 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-09 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-09 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2026-09 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2026-05 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2026-02 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2025-11 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2025-11 | Let God Sort Em Out | Clipse | Hip Hop
- 2025-09 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2025-05 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2025-03 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2024-08 | God Does Like Ugly | J.I.D | Hip Hop
- 2024-02 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap', 'Carga de demonstração', true, '2026-10-25 19:00:00', '2026-10-25 19:00:00'),
	(33, 10, 'Tem mais alguma coisa de Travis Scott?', 'Tem sim: estes dois de Travis Scott ainda não estão na sua coleção.', 'PERFIL DO CLIENTE
Nome: João
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-11 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2026-11 | Mezmerize | System Of A Down | Rock, Alternative Metal, Avantgarde
- 2026-06 | What A Time To Be Alive | Drake | Hip Hop, Pop Rap, Trap
- 2026-04 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-01 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2025-11 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2025-10 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2025-07 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2025-05 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2025-02 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2024-11 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2024-05 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2024-01 | Heroes & Villains | Metro Boomin | Hip Hop, Trap', 'Carga de demonstração', true, '2026-11-02 19:00:00', '2026-11-02 19:00:00'),
	(26, 8, 'Que tipo de som é o disco Are You Experienced?', 'É Rock, com Psychedelic Rock, Blues Rock, Acid Rock.', 'PERFIL DO CLIENTE
Nome: Henrique
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-11 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2026-11 | Rita Lee | Rita Lee | Funk / Soul, Latin, Pop, Rock, Art Rock, Disco, Pop Rock, Rock & Roll
- 2026-09 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-09 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2026-09 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2026-05 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2026-02 | To Pimp A Butterfly | Kendrick Lamar | Funk / Soul, Hip Hop, Jazz, Conscious, G-Funk, Jazzy Hip-Hop, Neo Soul
- 2025-11 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2025-11 | Let God Sort Em Out | Clipse | Hip Hop
- 2025-09 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2025-05 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2025-03 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2024-08 | God Does Like Ugly | J.I.D | Hip Hop
- 2024-02 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap', 'Carga de demonstração', true, '2026-10-26 19:00:00', '2026-10-26 19:00:00'),
	(28, 9, 'O que eu deveria ouvir agora?', 'Olhando o seu histórico, estes dois são a sua cara, e o terceiro é uma descoberta pra variar.', 'PERFIL DO CLIENTE
Nome: Isabela
Gêneros e estilos preferidos: Hip Hop, Conscious, Jazzy Hip-Hop
Compras, da mais recente para a mais antiga:
- 2026-11 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2026-09 | Damn | Kendrick Lamar | Funk / Soul, Hip Hop, Boom Bap, Conscious, Contemporary R&B, Jazzy Hip-Hop, Trap
- 2026-07 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-07 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-06 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-04 | The Slow Rush | Tame Impala | Electronic, Pop, Rock, Alternative Rock, Dance-pop, Psychedelic Rock
- 2026-04 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-12 | Good Kid, M.A.A.D City (Deluxe Edition) | Kendrick Lamar | Hip Hop, Conscious
- 2025-12 | Octane | Don Toliver | Hip Hop, Trap
- 2025-10 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-06 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2025-03 | Mezmerize | System Of A Down | Rock, Alternative Metal, Avantgarde
- 2025-01 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2024-12 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-09 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2024-06 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-06 | It Takes A Nation Of Millions To Hold Us Back | Public Enemy | Hip Hop, Conscious
- 2024-03 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap', 'Carga de demonstração', true, '2026-10-28 19:00:00', '2026-10-28 19:00:00'),
	(29, 9, 'Tem mais alguma coisa de Kanye West?', 'Tem sim: estes três de Kanye West ainda não estão na sua coleção.', 'PERFIL DO CLIENTE
Nome: Isabela
Gêneros e estilos preferidos: Hip Hop, Conscious, Jazzy Hip-Hop
Compras, da mais recente para a mais antiga:
- 2026-11 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2026-09 | Damn | Kendrick Lamar | Funk / Soul, Hip Hop, Boom Bap, Conscious, Contemporary R&B, Jazzy Hip-Hop, Trap
- 2026-07 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-07 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-06 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-04 | The Slow Rush | Tame Impala | Electronic, Pop, Rock, Alternative Rock, Dance-pop, Psychedelic Rock
- 2026-04 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-12 | Good Kid, M.A.A.D City (Deluxe Edition) | Kendrick Lamar | Hip Hop, Conscious
- 2025-12 | Octane | Don Toliver | Hip Hop, Trap
- 2025-10 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-06 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2025-03 | Mezmerize | System Of A Down | Rock, Alternative Metal, Avantgarde
- 2025-01 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2024-12 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-09 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2024-06 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-06 | It Takes A Nation Of Millions To Hold Us Back | Public Enemy | Hip Hop, Conscious
- 2024-03 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap', 'Carga de demonstração', true, '2026-10-29 19:00:00', '2026-10-29 19:00:00'),
	(30, 9, 'Quem gravou o disco Man On The Moon: The End Of Day?', 'Man On The Moon: The End Of Day é de Kid Cudi, lançado em 2009.', 'PERFIL DO CLIENTE
Nome: Isabela
Gêneros e estilos preferidos: Hip Hop, Conscious, Jazzy Hip-Hop
Compras, da mais recente para a mais antiga:
- 2026-11 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2026-09 | Damn | Kendrick Lamar | Funk / Soul, Hip Hop, Boom Bap, Conscious, Contemporary R&B, Jazzy Hip-Hop, Trap
- 2026-07 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-07 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-06 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-04 | The Slow Rush | Tame Impala | Electronic, Pop, Rock, Alternative Rock, Dance-pop, Psychedelic Rock
- 2026-04 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-12 | Good Kid, M.A.A.D City (Deluxe Edition) | Kendrick Lamar | Hip Hop, Conscious
- 2025-12 | Octane | Don Toliver | Hip Hop, Trap
- 2025-10 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-06 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2025-03 | Mezmerize | System Of A Down | Rock, Alternative Metal, Avantgarde
- 2025-01 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2024-12 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-09 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2024-06 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-06 | It Takes A Nation Of Millions To Hold Us Back | Public Enemy | Hip Hop, Conscious
- 2024-03 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap', 'Carga de demonstração', true, '2026-10-30 19:00:00', '2026-10-30 19:00:00'),
	(31, 9, 'Me indica um disco que eu ainda não tenha.', 'Acho que você vai gostar deste:', 'PERFIL DO CLIENTE
Nome: Isabela
Gêneros e estilos preferidos: Hip Hop, Conscious, Jazzy Hip-Hop
Compras, da mais recente para a mais antiga:
- 2026-11 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2026-09 | Damn | Kendrick Lamar | Funk / Soul, Hip Hop, Boom Bap, Conscious, Contemporary R&B, Jazzy Hip-Hop, Trap
- 2026-07 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-07 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-06 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2026-04 | The Slow Rush | Tame Impala | Electronic, Pop, Rock, Alternative Rock, Dance-pop, Psychedelic Rock
- 2026-04 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-12 | Good Kid, M.A.A.D City (Deluxe Edition) | Kendrick Lamar | Hip Hop, Conscious
- 2025-12 | Octane | Don Toliver | Hip Hop, Trap
- 2025-10 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-06 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2025-03 | Mezmerize | System Of A Down | Rock, Alternative Metal, Avantgarde
- 2025-01 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2024-12 | AM | Arctic Monkeys | Rock, Alternative Rock, Indie Rock
- 2024-09 | So Much Fun | Young Thug | Hip Hop, Pop Rap, Trap
- 2024-06 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-06 | It Takes A Nation Of Millions To Hold Us Back | Public Enemy | Hip Hop, Conscious
- 2024-03 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap', 'Carga de demonstração', false, '2026-10-31 19:00:00', '2026-10-31 19:00:00'),
	(32, 10, 'Quero renovar a coleção. O que você sugere?', 'Separei dois discos pensando no seu gosto e incluí uma descoberta que clientes parecidos com você costumam levar.', 'PERFIL DO CLIENTE
Nome: João
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-11 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2026-11 | Mezmerize | System Of A Down | Rock, Alternative Metal, Avantgarde
- 2026-06 | What A Time To Be Alive | Drake | Hip Hop, Pop Rap, Trap
- 2026-04 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-01 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2025-11 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2025-10 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2025-07 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2025-05 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2025-02 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2024-11 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2024-05 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2024-01 | Heroes & Villains | Metro Boomin | Hip Hop, Trap', 'Carga de demonstração', true, '2026-11-01 19:00:00', '2026-11-01 19:00:00'),
	(34, 10, 'De que ano é o disco Pet Sounds?', 'Pet Sounds, de The Beach Boys, saiu em 1966.', 'PERFIL DO CLIENTE
Nome: João
Gêneros e estilos preferidos: não informou
Compras, da mais recente para a mais antiga:
- 2026-11 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2026-11 | Mezmerize | System Of A Down | Rock, Alternative Metal, Avantgarde
- 2026-06 | What A Time To Be Alive | Drake | Hip Hop, Pop Rap, Trap
- 2026-04 | Let God Sort Em Out | Clipse | Hip Hop
- 2026-01 | Graduation | Kanye West | Funk / Soul, Hip Hop, Contemporary R&B, Pop Rap
- 2025-11 | The Dark Side Of The Moon | Pink Floyd | Rock, Prog Rock, Psychedelic Rock
- 2025-10 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2025-07 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2025-05 | Currents | Tame Impala | Electronic, Rock, Indie Rock, Psychedelic Rock
- 2025-02 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2024-11 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2024-08 | Illmatic | Nas | Hip Hop, Boom Bap, Conscious, Jazzy Hip-Hop
- 2024-05 | Channel Orange | Frank Ocean | Funk / Soul, Hip Hop, Pop, Contemporary R&B, Neo Soul, Soul
- 2024-01 | Heroes & Villains | Metro Boomin | Hip Hop, Trap', 'Carga de demonstração', true, '2026-11-03 19:00:00', '2026-11-03 19:00:00'),
	(35, 11, 'Tô sem ideia do próximo disco. Me ajuda?', 'Pelo que você já levou, separei dois discos que combinam com você e uma descoberta fora do que você costuma ouvir.', 'PERFIL DO CLIENTE
Nome: Larissa
Gêneros e estilos preferidos: Trap, Electronic
Compras, da mais recente para a mais antiga:
- 2026-11 | Heroes & Villains | Metro Boomin | Hip Hop, Trap
- 2026-09 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-08 | Damn | Kendrick Lamar | Funk / Soul, Hip Hop, Boom Bap, Conscious, Contemporary R&B, Jazzy Hip-Hop, Trap
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Random Access Memories | Daft Punk | Electronic, Funk / Soul, Pop, Disco, Funk, Synth-pop
- 2026-04 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-02 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2025-11 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2025-04 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2025-02 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2024-11 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-07 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-05 | Octane | Don Toliver | Hip Hop, Trap
- 2024-01 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-01 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap', 'Carga de demonstração', true, '2026-11-04 19:00:00', '2026-11-04 19:00:00'),
	(36, 11, 'Tem mais alguma coisa de Kendrick Lamar?', 'Tem sim: estes dois de Kendrick Lamar ainda não estão na sua coleção.', 'PERFIL DO CLIENTE
Nome: Larissa
Gêneros e estilos preferidos: Trap, Electronic
Compras, da mais recente para a mais antiga:
- 2026-11 | Heroes & Villains | Metro Boomin | Hip Hop, Trap
- 2026-09 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-08 | Damn | Kendrick Lamar | Funk / Soul, Hip Hop, Boom Bap, Conscious, Contemporary R&B, Jazzy Hip-Hop, Trap
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Random Access Memories | Daft Punk | Electronic, Funk / Soul, Pop, Disco, Funk, Synth-pop
- 2026-04 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-02 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2025-11 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2025-04 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2025-02 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2024-11 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-07 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-05 | Octane | Don Toliver | Hip Hop, Trap
- 2024-01 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-01 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap', 'Carga de demonstração', true, '2026-11-05 19:00:00', '2026-11-05 19:00:00'),
	(37, 11, 'Quantas faixas tem o disco God Does Like Ugly?', 'God Does Like Ugly, de J.I.D, tem 15 faixas.', 'PERFIL DO CLIENTE
Nome: Larissa
Gêneros e estilos preferidos: Trap, Electronic
Compras, da mais recente para a mais antiga:
- 2026-11 | Heroes & Villains | Metro Boomin | Hip Hop, Trap
- 2026-09 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-08 | Damn | Kendrick Lamar | Funk / Soul, Hip Hop, Boom Bap, Conscious, Contemporary R&B, Jazzy Hip-Hop, Trap
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Random Access Memories | Daft Punk | Electronic, Funk / Soul, Pop, Disco, Funk, Synth-pop
- 2026-04 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-02 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2025-11 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2025-04 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2025-02 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2024-11 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-07 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-05 | Octane | Don Toliver | Hip Hop, Trap
- 2024-01 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-01 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap', 'Carga de demonstração', true, '2026-11-06 19:00:00', '2026-11-06 19:00:00'),
	(38, 11, 'Quero algo pra ouvir num dia de chuva.', 'Pra dia de chuva, vale um som mais calmo e introspectivo. Separei estes:', 'PERFIL DO CLIENTE
Nome: Larissa
Gêneros e estilos preferidos: Trap, Electronic
Compras, da mais recente para a mais antiga:
- 2026-11 | Heroes & Villains | Metro Boomin | Hip Hop, Trap
- 2026-09 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-08 | Damn | Kendrick Lamar | Funk / Soul, Hip Hop, Boom Bap, Conscious, Contemporary R&B, Jazzy Hip-Hop, Trap
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Random Access Memories | Daft Punk | Electronic, Funk / Soul, Pop, Disco, Funk, Synth-pop
- 2026-04 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-02 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2025-11 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2025-04 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2025-02 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2024-11 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-07 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-05 | Octane | Don Toliver | Hip Hop, Trap
- 2024-01 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-01 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap', 'Carga de demonstração', true, '2026-11-07 19:00:00', '2026-11-07 19:00:00'),
	(39, 11, 'Quero algo calmo pra ouvir estudando.', 'Esse aqui tem bastante energia e vai te deixar ligado nos estudos!', 'PERFIL DO CLIENTE
Nome: Larissa
Gêneros e estilos preferidos: Trap, Electronic
Compras, da mais recente para a mais antiga:
- 2026-11 | Heroes & Villains | Metro Boomin | Hip Hop, Trap
- 2026-09 | África Brasil | Jorge Ben | Funk / Soul, Jazz, Latin, Funk, MPB, Samba
- 2026-08 | Damn | Kendrick Lamar | Funk / Soul, Hip Hop, Boom Bap, Conscious, Contemporary R&B, Jazzy Hip-Hop, Trap
- 2026-08 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul
- 2026-06 | Random Access Memories | Daft Punk | Electronic, Funk / Soul, Pop, Disco, Funk, Synth-pop
- 2026-04 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2026-02 | Debí Tirar Más Fotos | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Aguinaldo, Bomba, Hip Hop, House, Latin Pop, Plena, Reggaeton, Salsa, Trap
- 2025-11 | Nada Como Um Dia Após O Outro Dia | Racionais MC''s | Funk / Soul, Hip Hop, Latin, Conscious, Gangsta
- 2025-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2025-06 | The Miseducation Of Lauryn Hill | Lauryn Hill | Funk / Soul, Hip Hop, Conscious, Contemporary R&B
- 2025-04 | Utopia | Travis Scott | Electronic, Hip Hop, Cloud Rap, Experimental, Pop Rap, Psychedelic, Trap
- 2025-02 | Long.Live.A$AP | ASAP Rocky | Electronic, Hip Hop, Cloud Rap, Electro, Experimental, Pop Rap, Trap
- 2024-11 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-07 | Nevermind | Nirvana | Rock, Alternative Rock, Grunge
- 2024-05 | Octane | Don Toliver | Hip Hop, Trap
- 2024-01 | Un Verano Sin Ti | Bad Bunny | Electronic, Hip Hop, Latin, Pop, Reggae, House, Latin Pop, Mambo, Reggae, Reggaeton, Synth-pop, Trap
- 2024-01 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap', 'Carga de demonstração', false, '2026-11-08 19:00:00', '2026-11-08 19:00:00'),
	(40, 12, 'Me surpreende com umas recomendações.', 'Olhando o seu histórico, estes dois são a sua cara, e o terceiro é uma descoberta pra variar.', 'PERFIL DO CLIENTE
Nome: Marcelo
Gêneros e estilos preferidos: Funk / Soul, Soul, Conscious
Compras, da mais recente para a mais antiga:
- 2026-09 | Michael | Killer Mike | Hip Hop
- 2026-08 | Discovery | Daft Punk | Electronic, Disco, Electro, House
- 2026-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2026-07 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2026-07 | Good Kid, M.A.A.D City (Deluxe Edition) | Kendrick Lamar | Hip Hop, Conscious
- 2026-03 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-02 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2025-11 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2025-11 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-09 | Octane | Don Toliver | Hip Hop, Trap
- 2025-07 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-03 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2025-02 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2024-11 | Love Sick | Don Toliver | Hip Hop, Contemporary R&B, Trap
- 2024-09 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-04 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-03 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul', 'Carga de demonstração', NULL, NULL, '2026-11-09 19:00:00'),
	(41, 12, 'Tem mais alguma coisa de Daft Punk?', 'Tem sim: falta este de Daft Punk na sua coleção.', 'PERFIL DO CLIENTE
Nome: Marcelo
Gêneros e estilos preferidos: Funk / Soul, Soul, Conscious
Compras, da mais recente para a mais antiga:
- 2026-09 | Michael | Killer Mike | Hip Hop
- 2026-08 | Discovery | Daft Punk | Electronic, Disco, Electro, House
- 2026-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2026-07 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2026-07 | Good Kid, M.A.A.D City (Deluxe Edition) | Kendrick Lamar | Hip Hop, Conscious
- 2026-03 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-02 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2025-11 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2025-11 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-09 | Octane | Don Toliver | Hip Hop, Trap
- 2025-07 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-03 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2025-02 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2024-11 | Love Sick | Don Toliver | Hip Hop, Contemporary R&B, Trap
- 2024-09 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-04 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-03 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul', 'Carga de demonstração', NULL, NULL, '2026-11-10 19:00:00'),
	(42, 12, 'Que tipo de som é o disco Favourite Worst Nightmare?', 'É Rock, com Alternative Rock, Indie Rock.', 'PERFIL DO CLIENTE
Nome: Marcelo
Gêneros e estilos preferidos: Funk / Soul, Soul, Conscious
Compras, da mais recente para a mais antiga:
- 2026-09 | Michael | Killer Mike | Hip Hop
- 2026-08 | Discovery | Daft Punk | Electronic, Disco, Electro, House
- 2026-08 | The College Dropout | Kanye West | Hip Hop, Conscious, Contemporary R&B, Pop Rap
- 2026-07 | Hardstone Psycho | Don Toliver | Funk / Soul, Hip Hop, Pop, Rock, Contemporary R&B, Pop Rap, Trap
- 2026-07 | Good Kid, M.A.A.D City (Deluxe Edition) | Kendrick Lamar | Hip Hop, Conscious
- 2026-03 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2026-02 | Thriller | Michael Jackson | Funk / Soul, Pop, Contemporary R&B, Disco, Soul
- 2025-11 | Birds In The Trap Sing McKnight | Travis Scott | Hip Hop, Trap
- 2025-11 | Blue Hawaii | Elvis Presley | Rock, Stage & Screen, Rock & Roll, Soundtrack
- 2025-09 | Octane | Don Toliver | Hip Hop, Trap
- 2025-07 | God Does Like Ugly | J.I.D | Hip Hop
- 2025-03 | 2014 Forest Hills Drive | J. Cole | Hip Hop, Conscious
- 2025-02 | Diamond Life | Sade | Funk / Soul, Jazz, Soul
- 2024-11 | Love Sick | Don Toliver | Hip Hop, Contemporary R&B, Trap
- 2024-09 | Metallica | Metallica | Rock, Groove Metal, Hard Rock, Heavy Metal, Thrash
- 2024-04 | Back To Black | Amy Winehouse | Funk / Soul, Rhythm & Blues, Soul
- 2024-03 | Songs In The Key Of Life | Stevie Wonder | Funk / Soul, Disco, Soul', 'Carga de demonstração', NULL, NULL, '2026-11-11 19:00:00');


--
-- Data for Name: item_pedido; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.item_pedido (id, pedido_id, disco_id, preco_unitario, quantidade) VALUES
	(1, 1, 17, 369.00, 1),
	(2, 2, 56, 399.00, 1),
	(3, 2, 49, 369.00, 1),
	(4, 3, 56, 399.00, 1),
	(5, 4, 56, 399.00, 1),
	(6, 5, 26, 269.00, 1),
	(7, 6, 9, 389.00, 1),
	(8, 7, 24, 329.00, 2),
	(9, 8, 18, 379.00, 1),
	(10, 9, 60, 399.00, 1),
	(11, 10, 69, 359.00, 1),
	(12, 11, 1, 389.00, 2),
	(13, 11, 56, 399.00, 1),
	(14, 12, 65, 279.00, 1),
	(15, 13, 32, 389.00, 1),
	(16, 13, 40, 429.00, 2),
	(17, 14, 46, 269.00, 1),
	(18, 15, 9, 389.00, 2),
	(19, 16, 65, 279.00, 1),
	(20, 16, 8, 289.00, 1),
	(21, 17, 24, 329.00, 1),
	(22, 18, 59, 419.00, 1),
	(23, 19, 16, 429.00, 1),
	(24, 20, 14, 379.00, 1),
	(25, 21, 64, 329.00, 1),
	(26, 22, 15, 339.00, 1),
	(27, 22, 56, 399.00, 1),
	(28, 23, 5, 299.00, 1),
	(29, 24, 53, 289.00, 1),
	(30, 25, 2, 349.00, 1),
	(31, 26, 53, 289.00, 1),
	(32, 27, 32, 389.00, 1),
	(33, 28, 8, 289.00, 1),
	(34, 29, 37, 329.00, 1),
	(35, 30, 11, 319.00, 1),
	(36, 31, 33, 269.00, 2),
	(37, 32, 9, 389.00, 1),
	(38, 33, 49, 369.00, 1),
	(39, 34, 23, 389.00, 1),
	(40, 35, 52, 339.00, 1),
	(41, 35, 60, 399.00, 1),
	(42, 36, 33, 269.00, 1),
	(43, 37, 66, 349.00, 1),
	(44, 38, 3, 229.00, 1),
	(45, 39, 1, 389.00, 1),
	(46, 39, 47, 419.00, 1),
	(47, 40, 37, 329.00, 1),
	(48, 41, 39, 409.00, 2),
	(49, 42, 3, 229.00, 1),
	(50, 43, 25, 279.00, 1),
	(51, 44, 31, 389.00, 1),
	(52, 45, 65, 279.00, 1),
	(53, 46, 37, 329.00, 1),
	(54, 47, 33, 269.00, 1),
	(55, 47, 15, 339.00, 2),
	(56, 48, 24, 329.00, 1),
	(57, 48, 54, 289.00, 1),
	(58, 49, 26, 269.00, 1),
	(59, 50, 53, 289.00, 1),
	(60, 51, 5, 299.00, 1),
	(61, 52, 35, 409.00, 1),
	(62, 53, 40, 429.00, 2),
	(63, 54, 23, 389.00, 1),
	(64, 55, 48, 249.00, 1),
	(65, 56, 52, 339.00, 1),
	(66, 57, 60, 399.00, 1),
	(67, 58, 51, 239.00, 1),
	(68, 59, 49, 369.00, 1),
	(69, 60, 29, 309.00, 1),
	(70, 61, 11, 319.00, 1),
	(71, 62, 35, 409.00, 1),
	(72, 63, 63, 379.00, 1),
	(73, 64, 2, 349.00, 1),
	(74, 65, 56, 399.00, 1),
	(75, 66, 56, 399.00, 1),
	(76, 66, 44, 249.00, 1),
	(77, 67, 8, 289.00, 1),
	(78, 68, 43, 219.00, 1),
	(79, 69, 21, 339.00, 1),
	(80, 70, 11, 319.00, 1),
	(81, 71, 4, 359.00, 2),
	(82, 72, 3, 229.00, 1),
	(83, 73, 56, 399.00, 1),
	(84, 74, 32, 389.00, 1),
	(85, 75, 32, 389.00, 1),
	(86, 75, 52, 339.00, 1),
	(87, 76, 59, 419.00, 1),
	(88, 77, 45, 319.00, 1),
	(89, 78, 22, 389.00, 1),
	(90, 79, 22, 389.00, 1),
	(91, 80, 3, 229.00, 1),
	(92, 81, 53, 289.00, 1),
	(93, 82, 50, 359.00, 1),
	(94, 83, 24, 329.00, 1),
	(95, 84, 34, 459.00, 1),
	(96, 85, 12, 379.00, 1),
	(97, 86, 2, 349.00, 1),
	(98, 87, 43, 219.00, 1),
	(99, 88, 23, 389.00, 1),
	(100, 89, 49, 369.00, 1);
INSERT INTO public.item_pedido (id, pedido_id, disco_id, preco_unitario, quantidade) VALUES
	(101, 89, 43, 219.00, 1),
	(102, 90, 12, 379.00, 1),
	(103, 91, 25, 279.00, 2),
	(104, 92, 20, 299.00, 1),
	(105, 92, 59, 419.00, 2),
	(106, 93, 13, 289.00, 2),
	(107, 94, 65, 279.00, 1),
	(108, 95, 5, 299.00, 1),
	(109, 96, 24, 329.00, 2),
	(110, 97, 26, 269.00, 1),
	(111, 98, 32, 389.00, 1),
	(112, 99, 46, 269.00, 1),
	(113, 100, 68, 369.00, 1),
	(114, 101, 10, 419.00, 1),
	(115, 102, 6, 369.00, 1),
	(116, 103, 53, 289.00, 2),
	(117, 104, 29, 309.00, 2),
	(118, 105, 20, 299.00, 1),
	(119, 106, 6, 369.00, 1),
	(120, 107, 9, 389.00, 1),
	(121, 108, 12, 379.00, 1),
	(122, 109, 3, 229.00, 1),
	(123, 110, 62, 289.00, 1),
	(124, 111, 44, 249.00, 1),
	(125, 111, 33, 269.00, 1),
	(126, 112, 15, 339.00, 1),
	(127, 113, 48, 249.00, 1),
	(128, 114, 32, 389.00, 1),
	(129, 114, 30, 369.00, 1),
	(130, 115, 20, 299.00, 1),
	(131, 116, 20, 299.00, 1),
	(132, 117, 3, 229.00, 1),
	(133, 118, 37, 329.00, 1),
	(134, 119, 53, 289.00, 2),
	(135, 120, 54, 289.00, 2),
	(136, 121, 24, 329.00, 1),
	(137, 122, 2, 349.00, 1),
	(138, 123, 62, 289.00, 1),
	(139, 124, 1, 389.00, 1),
	(140, 125, 35, 409.00, 1),
	(141, 126, 4, 359.00, 2),
	(142, 127, 55, 369.00, 1),
	(143, 128, 20, 299.00, 1),
	(144, 129, 9, 389.00, 1),
	(145, 130, 16, 429.00, 1),
	(146, 131, 62, 289.00, 1),
	(147, 132, 60, 399.00, 1),
	(148, 132, 10, 419.00, 1),
	(149, 133, 2, 349.00, 1),
	(150, 134, 62, 289.00, 1),
	(151, 135, 37, 329.00, 1),
	(152, 135, 48, 249.00, 2),
	(153, 136, 52, 339.00, 1),
	(154, 136, 65, 279.00, 1),
	(155, 137, 33, 269.00, 2),
	(156, 138, 9, 389.00, 1),
	(157, 139, 39, 409.00, 1),
	(158, 139, 22, 389.00, 1),
	(159, 140, 53, 289.00, 2),
	(160, 141, 18, 379.00, 1),
	(161, 141, 28, 339.00, 1),
	(162, 142, 13, 289.00, 1),
	(163, 143, 49, 369.00, 1),
	(164, 144, 28, 339.00, 1),
	(165, 145, 7, 389.00, 1),
	(166, 146, 43, 219.00, 1),
	(167, 146, 9, 389.00, 1),
	(168, 147, 45, 319.00, 2),
	(169, 148, 26, 269.00, 1),
	(170, 149, 66, 349.00, 1),
	(171, 149, 60, 399.00, 1),
	(172, 150, 54, 289.00, 1),
	(173, 151, 9, 389.00, 2),
	(174, 152, 48, 249.00, 1),
	(175, 153, 37, 329.00, 1),
	(176, 154, 48, 249.00, 1),
	(177, 155, 51, 239.00, 1),
	(178, 155, 49, 369.00, 1),
	(179, 156, 26, 269.00, 1),
	(180, 156, 44, 249.00, 1),
	(181, 157, 44, 249.00, 1),
	(182, 157, 6, 369.00, 1),
	(183, 158, 50, 359.00, 1),
	(184, 159, 3, 229.00, 1),
	(185, 160, 17, 369.00, 1),
	(186, 161, 29, 309.00, 1),
	(187, 162, 5, 299.00, 1),
	(188, 163, 13, 289.00, 2),
	(189, 164, 37, 329.00, 1),
	(190, 165, 8, 289.00, 1),
	(191, 165, 63, 379.00, 1),
	(192, 166, 57, 399.00, 1),
	(193, 167, 52, 339.00, 1),
	(194, 168, 16, 429.00, 1),
	(195, 169, 31, 389.00, 1),
	(196, 170, 18, 379.00, 1),
	(197, 171, 38, 319.00, 1),
	(198, 172, 54, 289.00, 1),
	(199, 172, 30, 369.00, 1),
	(200, 173, 36, 479.00, 1);
INSERT INTO public.item_pedido (id, pedido_id, disco_id, preco_unitario, quantidade) VALUES
	(201, 174, 56, 399.00, 1),
	(202, 175, 62, 289.00, 1),
	(203, 176, 65, 279.00, 1),
	(204, 177, 33, 269.00, 1);


--
-- Data for Name: operacao_log; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.operacao_log (id, descricao) VALUES
	(1, 'INSERIR'),
	(2, 'ALTERAR'),
	(3, 'EXCLUIR');


--
-- Data for Name: log; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(1, 1, 'Disco', 1, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000001", "titulo": "Astroworld", "artista": "Travis Scott", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(2, 1, 'EntradaEstoque', 1, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000001", "discoId": 1, "fornecedor": "Sony Music Entertainment", "quantidade": 10, "valorCusto": 213.95, "dataEntrada": "2025-11-10"}'),
	(3, 2, 'Disco', 1, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000001", "titulo": "Astroworld", "estoque": 10, "precoVenda": 342.32}'),
	(4, 1, 'EntradaEstoque', 2, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000001", "discoId": 1, "fornecedor": "Sony Music Entertainment", "quantidade": 9, "valorCusto": 243.13, "dataEntrada": "2026-06-15"}'),
	(5, 2, 'Disco', 1, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000001", "titulo": "Astroworld", "estoque": 19, "precoVenda": 389.01}'),
	(6, 2, 'Disco', 1, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000001", "titulo": "Astroworld", "artista": "Travis Scott", "estoque": 19, "isAtivo": true, "precoVenda": 389.00}'),
	(7, 1, 'Disco', 2, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000002", "titulo": "Currents", "artista": "Tame Impala", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(8, 1, 'EntradaEstoque', 3, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000002", "discoId": 2, "fornecedor": "Universal Music Brasil", "quantidade": 7, "valorCusto": 185.41, "dataEntrada": "2025-05-20"}'),
	(9, 2, 'Disco', 2, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000002", "titulo": "Currents", "estoque": 7, "precoVenda": 296.66}'),
	(10, 1, 'EntradaEstoque', 4, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000002", "discoId": 2, "fornecedor": "Universal Music Brasil", "quantidade": 6, "valorCusto": 218.13, "dataEntrada": "2026-07-02"}'),
	(11, 2, 'Disco', 2, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000002", "titulo": "Currents", "estoque": 13, "precoVenda": 349.01}'),
	(12, 2, 'Disco', 2, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000002", "titulo": "Currents", "artista": "Tame Impala", "estoque": 13, "isAtivo": true, "precoVenda": 349.00}'),
	(13, 1, 'Disco', 3, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000003", "titulo": "Thriller", "artista": "Michael Jackson", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(14, 1, 'EntradaEstoque', 5, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000003", "discoId": 3, "fornecedor": "Polysom Indústria Fonográfica", "quantidade": 8, "valorCusto": 107.77, "dataEntrada": "2024-09-05"}'),
	(15, 2, 'Disco', 3, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000003", "titulo": "Thriller", "estoque": 8, "precoVenda": 183.21}'),
	(16, 1, 'EntradaEstoque', 6, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000003", "discoId": 3, "fornecedor": "Sony Music Entertainment", "quantidade": 8, "valorCusto": 121.24, "dataEntrada": "2025-06-18"}'),
	(17, 2, 'Disco', 3, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000003", "titulo": "Thriller", "estoque": 16, "precoVenda": 206.11}'),
	(18, 1, 'EntradaEstoque', 7, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000003", "discoId": 3, "fornecedor": "Sony Music Entertainment", "quantidade": 10, "valorCusto": 134.71, "dataEntrada": "2026-05-10"}'),
	(19, 2, 'Disco', 3, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000003", "titulo": "Thriller", "estoque": 26, "precoVenda": 229.01}'),
	(20, 2, 'Disco', 3, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000003", "titulo": "Thriller", "artista": "Michael Jackson", "estoque": 26, "isAtivo": true, "precoVenda": 229.00}'),
	(21, 1, 'Disco', 4, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000004", "titulo": "The Miseducation Of Lauryn Hill", "artista": "Lauryn Hill", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(22, 1, 'EntradaEstoque', 8, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000004", "discoId": 4, "fornecedor": "Universal Music Brasil", "quantidade": 11, "valorCusto": 211.18, "dataEntrada": "2026-01-15"}'),
	(23, 2, 'Disco', 4, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000004", "titulo": "The Miseducation Of Lauryn Hill", "estoque": 11, "precoVenda": 359.01}'),
	(24, 2, 'Disco', 4, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000004", "titulo": "The Miseducation Of Lauryn Hill", "artista": "Lauryn Hill", "estoque": 11, "isAtivo": true, "precoVenda": 359.00}'),
	(25, 1, 'Disco', 5, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000005", "titulo": "The Dark Side Of The Moon", "artista": "Pink Floyd", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(26, 1, 'EntradaEstoque', 9, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000005", "discoId": 5, "fornecedor": "Polysom Indústria Fonográfica", "quantidade": 6, "valorCusto": 144.22, "dataEntrada": "2024-07-22"}'),
	(27, 2, 'Disco', 5, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000005", "titulo": "The Dark Side Of The Moon", "estoque": 6, "precoVenda": 245.17}'),
	(28, 1, 'EntradaEstoque', 10, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000005", "discoId": 5, "fornecedor": "Warner Music Brasil", "quantidade": 7, "valorCusto": 161.81, "dataEntrada": "2025-09-11"}'),
	(29, 2, 'Disco', 5, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000005", "titulo": "The Dark Side Of The Moon", "estoque": 13, "precoVenda": 275.08}'),
	(30, 1, 'EntradaEstoque', 11, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000005", "discoId": 5, "fornecedor": "Warner Music Brasil", "quantidade": 8, "valorCusto": 175.88, "dataEntrada": "2026-06-05"}'),
	(31, 2, 'Disco', 5, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000005", "titulo": "The Dark Side Of The Moon", "estoque": 21, "precoVenda": 299.00}'),
	(32, 1, 'Disco', 6, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000006", "titulo": "To Pimp A Butterfly", "artista": "Kendrick Lamar", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(33, 1, 'EntradaEstoque', 12, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000006", "discoId": 6, "fornecedor": "Universal Music Brasil", "quantidade": 6, "valorCusto": 207.57, "dataEntrada": "2025-08-14"}'),
	(34, 2, 'Disco', 6, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000006", "titulo": "To Pimp A Butterfly", "estoque": 6, "precoVenda": 332.11}'),
	(35, 1, 'EntradaEstoque', 13, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000006", "discoId": 6, "fornecedor": "Universal Music Brasil", "quantidade": 7, "valorCusto": 230.63, "dataEntrada": "2026-06-30"}'),
	(36, 2, 'Disco', 6, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000006", "titulo": "To Pimp A Butterfly", "estoque": 13, "precoVenda": 369.01}'),
	(37, 2, 'Disco', 6, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000006", "titulo": "To Pimp A Butterfly", "artista": "Kendrick Lamar", "estoque": 13, "isAtivo": true, "precoVenda": 369.00}'),
	(38, 1, 'Disco', 7, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000007", "titulo": "Man On The Moon: The End Of Day", "artista": "Kid Cudi", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(39, 1, 'EntradaEstoque', 14, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000007", "discoId": 7, "fornecedor": "Import LP Distribuidora", "quantidade": 9, "valorCusto": 185.24, "dataEntrada": "2026-09-02"}'),
	(40, 2, 'Disco', 7, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000007", "titulo": "Man On The Moon: The End Of Day", "estoque": 9, "precoVenda": 389.00}'),
	(41, 1, 'Disco', 8, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000008", "titulo": "Illmatic", "artista": "Nas", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(42, 1, 'EntradaEstoque', 15, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000008", "discoId": 8, "fornecedor": "Sony Music Entertainment", "quantidade": 16, "valorCusto": 170.00, "dataEntrada": "2026-08-26"}'),
	(43, 2, 'Disco', 8, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000008", "titulo": "Illmatic", "estoque": 16, "precoVenda": 289.00}'),
	(44, 1, 'Disco', 9, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000009", "titulo": "Debí Tirar Más Fotos", "artista": "Bad Bunny", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(45, 1, 'EntradaEstoque', 16, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000009", "discoId": 9, "fornecedor": "Import LP Distribuidora", "quantidade": 7, "valorCusto": 178.73, "dataEntrada": "2025-02-14"}'),
	(46, 2, 'Disco', 9, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000009", "titulo": "Debí Tirar Más Fotos", "estoque": 7, "precoVenda": 330.65}'),
	(47, 1, 'EntradaEstoque', 17, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000009", "discoId": 9, "fornecedor": "Tratore Distribuidora", "quantidade": 6, "valorCusto": 195.55, "dataEntrada": "2025-10-30"}'),
	(48, 2, 'Disco', 9, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000009", "titulo": "Debí Tirar Más Fotos", "estoque": 13, "precoVenda": 361.77}'),
	(49, 1, 'EntradaEstoque', 18, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000009", "discoId": 9, "fornecedor": "Tratore Distribuidora", "quantidade": 8, "valorCusto": 210.27, "dataEntrada": "2026-06-12"}'),
	(50, 2, 'Disco', 9, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000009", "titulo": "Debí Tirar Más Fotos", "estoque": 21, "precoVenda": 389.00}'),
	(51, 1, 'Disco', 10, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000010", "titulo": "Good Kid, M.A.A.D City (Deluxe Edition)", "artista": "Kendrick Lamar", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(52, 1, 'EntradaEstoque', 19, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000010", "discoId": 10, "fornecedor": "Import LP Distribuidora", "quantidade": 6, "valorCusto": 175.58, "dataEntrada": "2024-06-25"}'),
	(53, 2, 'Disco', 10, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000010", "titulo": "Good Kid, M.A.A.D City (Deluxe Edition)", "estoque": 6, "precoVenda": 368.72}'),
	(54, 1, 'EntradaEstoque', 20, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000010", "discoId": 10, "fornecedor": "Import LP Distribuidora", "quantidade": 6, "valorCusto": 199.52, "dataEntrada": "2025-04-17"}'),
	(55, 2, 'Disco', 10, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000010", "titulo": "Good Kid, M.A.A.D City (Deluxe Edition)", "estoque": 12, "precoVenda": 418.99}'),
	(56, 2, 'Disco', 10, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000010", "titulo": "Good Kid, M.A.A.D City (Deluxe Edition)", "artista": "Kendrick Lamar", "estoque": 12, "isAtivo": true, "precoVenda": 419.00}'),
	(57, 1, 'Disco', 11, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000011", "titulo": "So Much Fun", "artista": "Young Thug", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(58, 1, 'EntradaEstoque', 21, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000011", "discoId": 11, "fornecedor": "Universal Music Brasil", "quantidade": 12, "valorCusto": 199.38, "dataEntrada": "2026-06-15"}'),
	(59, 2, 'Disco', 11, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000011", "titulo": "So Much Fun", "estoque": 12, "precoVenda": 319.01}'),
	(60, 2, 'Disco', 11, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000011", "titulo": "So Much Fun", "artista": "Young Thug", "estoque": 12, "isAtivo": true, "precoVenda": 319.00}'),
	(61, 1, 'Disco', 12, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000012", "titulo": "Nada Como Um Dia Após O Outro Dia", "artista": "Racionais MC''s", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(62, 1, 'EntradaEstoque', 22, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000012", "discoId": 12, "fornecedor": "Universal Music Brasil", "quantidade": 19, "valorCusto": 222.94, "dataEntrada": "2026-06-15"}'),
	(63, 2, 'Disco', 12, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000012", "titulo": "Nada Como Um Dia Após O Outro Dia", "estoque": 19, "precoVenda": 379.00}'),
	(64, 1, 'Disco', 13, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000013", "titulo": "Pet Sounds", "artista": "The Beach Boys", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(65, 1, 'EntradaEstoque', 23, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000013", "discoId": 13, "fornecedor": "Universal Music Brasil", "quantidade": 14, "valorCusto": 170.00, "dataEntrada": "2026-08-05"}'),
	(66, 2, 'Disco', 13, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000013", "titulo": "Pet Sounds", "estoque": 14, "precoVenda": 289.00}'),
	(67, 1, 'Disco', 14, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000014", "titulo": "Huncho Jack, Jack Huncho", "artista": "Huncho Jack", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(68, 1, 'EntradaEstoque', 24, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000014", "discoId": 14, "fornecedor": "Universal Music Brasil", "quantidade": 9, "valorCusto": 180.48, "dataEntrada": "2026-06-15"}'),
	(69, 2, 'Disco', 14, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000014", "titulo": "Huncho Jack, Jack Huncho", "estoque": 9, "precoVenda": 379.01}'),
	(70, 2, 'Disco', 14, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000014", "titulo": "Huncho Jack, Jack Huncho", "artista": "Huncho Jack", "estoque": 9, "isAtivo": true, "precoVenda": 379.00}'),
	(71, 1, 'Disco', 15, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000015", "titulo": "It Takes A Nation Of Millions To Hold Us Back", "artista": "Public Enemy", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(72, 1, 'EntradaEstoque', 25, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000015", "discoId": 15, "fornecedor": "Import LP Distribuidora", "quantidade": 9, "valorCusto": 161.43, "dataEntrada": "2026-08-19"}'),
	(73, 2, 'Disco', 15, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000015", "titulo": "It Takes A Nation Of Millions To Hold Us Back", "estoque": 9, "precoVenda": 339.00}'),
	(74, 1, 'Disco', 16, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000016", "titulo": "Random Access Memories", "artista": "Daft Punk", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(75, 1, 'EntradaEstoque', 26, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000016", "discoId": 16, "fornecedor": "Sony Music Entertainment", "quantidade": 8, "valorCusto": 204.29, "dataEntrada": "2026-07-15"}'),
	(76, 2, 'Disco', 16, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000016", "titulo": "Random Access Memories", "estoque": 8, "precoVenda": 429.01}'),
	(77, 2, 'Disco', 16, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000016", "titulo": "Random Access Memories", "artista": "Daft Punk", "estoque": 8, "isAtivo": true, "precoVenda": 429.00}'),
	(78, 1, 'Disco', 17, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000017", "titulo": "Heroes & Villains", "artista": "Metro Boomin", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(79, 1, 'EntradaEstoque', 27, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000017", "discoId": 17, "fornecedor": "Import LP Distribuidora", "quantidade": 8, "valorCusto": 175.71, "dataEntrada": "2026-01-27"}'),
	(80, 2, 'Disco', 17, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000017", "titulo": "Heroes & Villains", "estoque": 8, "precoVenda": 368.99}'),
	(81, 2, 'Disco', 17, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000017", "titulo": "Heroes & Villains", "artista": "Metro Boomin", "estoque": 8, "isAtivo": true, "precoVenda": 369.00}'),
	(82, 1, 'Disco', 18, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000018", "titulo": "Songs In The Key Of Life", "artista": "Stevie Wonder", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(83, 1, 'EntradaEstoque', 28, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000018", "discoId": 18, "fornecedor": "Universal Music Brasil", "quantidade": 11, "valorCusto": 222.94, "dataEntrada": "2026-08-12"}'),
	(84, 2, 'Disco', 18, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000018", "titulo": "Songs In The Key Of Life", "estoque": 11, "precoVenda": 379.00}'),
	(85, 1, 'Disco', 19, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000019", "titulo": "Anti", "artista": "Rihanna", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(86, 1, 'EntradaEstoque', 29, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000019", "discoId": 19, "fornecedor": "Import LP Distribuidora", "quantidade": 5, "valorCusto": 170.95, "dataEntrada": "2026-02-20"}'),
	(87, 2, 'Disco', 19, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000019", "titulo": "Anti", "estoque": 5, "precoVenda": 359.00}'),
	(88, 1, 'Disco', 20, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000020", "titulo": "Let God Sort Em Out", "artista": "Clipse", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(89, 1, 'EntradaEstoque', 30, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000020", "discoId": 20, "fornecedor": "Import LP Distribuidora", "quantidade": 20, "valorCusto": 161.62, "dataEntrada": "2026-07-22"}'),
	(90, 2, 'Disco', 20, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000020", "titulo": "Let God Sort Em Out", "estoque": 20, "precoVenda": 299.00}'),
	(91, 1, 'Disco', 21, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000021", "titulo": "OK Computer", "artista": "Radiohead", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(92, 1, 'EntradaEstoque', 31, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000021", "discoId": 21, "fornecedor": "Warner Music Brasil", "quantidade": 13, "valorCusto": 199.41, "dataEntrada": "2026-07-15"}'),
	(93, 2, 'Disco', 21, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000021", "titulo": "OK Computer", "estoque": 13, "precoVenda": 339.00}'),
	(94, 1, 'Disco', 22, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000022", "titulo": "The College Dropout", "artista": "Kanye West", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(95, 1, 'EntradaEstoque', 32, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000022", "discoId": 22, "fornecedor": "Universal Music Brasil", "quantidade": 12, "valorCusto": 185.24, "dataEntrada": "2026-07-08"}'),
	(96, 2, 'Disco', 22, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000022", "titulo": "The College Dropout", "estoque": 12, "precoVenda": 389.00}'),
	(97, 1, 'Disco', 23, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000023", "titulo": "Long.Live.A$AP", "artista": "ASAP Rocky", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(98, 1, 'EntradaEstoque', 33, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000023", "discoId": 23, "fornecedor": "Universal Music Brasil", "quantidade": 9, "valorCusto": 185.24, "dataEntrada": "2026-06-15"}'),
	(99, 2, 'Disco', 23, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000023", "titulo": "Long.Live.A$AP", "estoque": 9, "precoVenda": 389.00}'),
	(100, 1, 'Disco', 24, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000024", "titulo": "Octane", "artista": "Don Toliver", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(202, 1, 'Disco', 48, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000048", "titulo": "Diamond Life", "artista": "Sade", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(101, 1, 'EntradaEstoque', 34, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000024", "discoId": 24, "fornecedor": "Warner Music Brasil", "quantidade": 10, "valorCusto": 151.16, "dataEntrada": "2026-02-10"}'),
	(102, 2, 'Disco', 24, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000024", "titulo": "Octane", "estoque": 10, "precoVenda": 279.65}'),
	(103, 1, 'EntradaEstoque', 35, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000024", "discoId": 24, "fornecedor": "Warner Music Brasil", "quantidade": 8, "valorCusto": 167.17, "dataEntrada": "2026-05-22"}'),
	(104, 2, 'Disco', 24, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000024", "titulo": "Octane", "estoque": 18, "precoVenda": 309.26}'),
	(105, 1, 'EntradaEstoque', 36, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000024", "discoId": 24, "fornecedor": "Warner Music Brasil", "quantidade": 10, "valorCusto": 177.84, "dataEntrada": "2026-08-01"}'),
	(106, 2, 'Disco', 24, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000024", "titulo": "Octane", "estoque": 28, "precoVenda": 329.00}'),
	(107, 1, 'Disco', 25, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000025", "titulo": "AM", "artista": "Arctic Monkeys", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(108, 1, 'EntradaEstoque', 37, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000025", "discoId": 25, "fornecedor": "Tratore Distribuidora", "quantidade": 9, "valorCusto": 153.45, "dataEntrada": "2025-04-02"}'),
	(109, 2, 'Disco', 25, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000025", "titulo": "AM", "estoque": 9, "precoVenda": 245.52}'),
	(110, 1, 'EntradaEstoque', 38, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000025", "discoId": 25, "fornecedor": "Tratore Distribuidora", "quantidade": 9, "valorCusto": 174.38, "dataEntrada": "2026-07-20"}'),
	(111, 2, 'Disco', 25, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000025", "titulo": "AM", "estoque": 18, "precoVenda": 279.01}'),
	(112, 2, 'Disco', 25, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000025", "titulo": "AM", "artista": "Arctic Monkeys", "estoque": 18, "isAtivo": true, "precoVenda": 279.00}'),
	(113, 1, 'Disco', 26, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000026", "titulo": "África Brasil", "artista": "Jorge Ben", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(114, 1, 'EntradaEstoque', 39, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000026", "discoId": 26, "fornecedor": "Polysom Indústria Fonográfica", "quantidade": 12, "valorCusto": 158.24, "dataEntrada": "2026-08-12"}'),
	(115, 2, 'Disco', 26, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000026", "titulo": "África Brasil", "estoque": 12, "precoVenda": 269.01}'),
	(116, 2, 'Disco', 26, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000026", "titulo": "África Brasil", "artista": "Jorge Ben", "estoque": 12, "isAtivo": true, "precoVenda": 269.00}'),
	(117, 1, 'Disco', 27, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000027", "titulo": "Ride The Lightning", "artista": "Metallica", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(118, 1, 'EntradaEstoque', 40, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000027", "discoId": 27, "fornecedor": "Polysom Indústria Fonográfica", "quantidade": 5, "valorCusto": 129.50, "dataEntrada": "2024-10-30"}'),
	(119, 2, 'Disco', 27, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000027", "titulo": "Ride The Lightning", "estoque": 5, "precoVenda": 220.15}'),
	(120, 1, 'EntradaEstoque', 41, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000027", "discoId": 27, "fornecedor": "Warner Music Brasil", "quantidade": 5, "valorCusto": 152.35, "dataEntrada": "2026-03-18"}'),
	(121, 2, 'Disco', 27, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000027", "titulo": "Ride The Lightning", "estoque": 10, "precoVenda": 259.00}'),
	(122, 1, 'Disco', 28, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000028", "titulo": "Damn", "artista": "Kendrick Lamar", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(123, 1, 'EntradaEstoque', 42, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000028", "discoId": 28, "fornecedor": "Universal Music Brasil", "quantidade": 6, "valorCusto": 182.22, "dataEntrada": "2025-07-09"}'),
	(124, 2, 'Disco', 28, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000028", "titulo": "Damn", "estoque": 6, "precoVenda": 291.55}'),
	(125, 1, 'EntradaEstoque', 43, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000028", "discoId": 28, "fornecedor": "Universal Music Brasil", "quantidade": 8, "valorCusto": 211.88, "dataEntrada": "2026-06-25"}'),
	(126, 2, 'Disco', 28, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000028", "titulo": "Damn", "estoque": 14, "precoVenda": 339.01}'),
	(127, 2, 'Disco', 28, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000028", "titulo": "Damn", "artista": "Kendrick Lamar", "estoque": 14, "isAtivo": true, "precoVenda": 339.00}'),
	(128, 1, 'Disco', 29, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000029", "titulo": "Graduation", "artista": "Kanye West", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(129, 1, 'EntradaEstoque', 44, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000029", "discoId": 29, "fornecedor": "Universal Music Brasil", "quantidade": 5, "valorCusto": 173.82, "dataEntrada": "2025-03-11"}'),
	(130, 2, 'Disco', 29, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000029", "titulo": "Graduation", "estoque": 5, "precoVenda": 278.11}'),
	(131, 1, 'EntradaEstoque', 45, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000029", "discoId": 29, "fornecedor": "Universal Music Brasil", "quantidade": 5, "valorCusto": 193.13, "dataEntrada": "2026-04-28"}'),
	(132, 2, 'Disco', 29, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000029", "titulo": "Graduation", "estoque": 10, "precoVenda": 309.01}'),
	(133, 2, 'Disco', 29, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000029", "titulo": "Graduation", "artista": "Kanye West", "estoque": 10, "isAtivo": true, "precoVenda": 309.00}'),
	(134, 1, 'Disco', 30, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000030", "titulo": "The Slow Rush", "artista": "Tame Impala", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(237, 2, 'Disco', 56, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000056", "titulo": "Un Verano Sin Ti", "estoque": 10, "precoVenda": 359.10}'),
	(135, 1, 'EntradaEstoque', 46, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000030", "discoId": 30, "fornecedor": "Universal Music Brasil", "quantidade": 14, "valorCusto": 230.62, "dataEntrada": "2026-07-22"}'),
	(136, 2, 'Disco', 30, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000030", "titulo": "The Slow Rush", "estoque": 14, "precoVenda": 368.99}'),
	(137, 2, 'Disco', 30, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000030", "titulo": "The Slow Rush", "artista": "Tame Impala", "estoque": 14, "isAtivo": true, "precoVenda": 369.00}'),
	(138, 1, 'Disco', 31, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000031", "titulo": "Mezzanine", "artista": "Massive Attack", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(139, 1, 'EntradaEstoque', 47, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000031", "discoId": 31, "fornecedor": "Universal Music Brasil", "quantidade": 8, "valorCusto": 185.24, "dataEntrada": "2026-08-26"}'),
	(140, 2, 'Disco', 31, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000031", "titulo": "Mezzanine", "estoque": 8, "precoVenda": 389.00}'),
	(141, 1, 'Disco', 32, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000032", "titulo": "God Does Like Ugly", "artista": "J.I.D", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(142, 1, 'EntradaEstoque', 48, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000032", "discoId": 32, "fornecedor": "Universal Music Brasil", "quantidade": 22, "valorCusto": 210.27, "dataEntrada": "2026-06-15"}'),
	(143, 2, 'Disco', 32, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000032", "titulo": "God Does Like Ugly", "estoque": 22, "precoVenda": 389.00}'),
	(144, 1, 'Disco', 33, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000033", "titulo": "Favourite Worst Nightmare", "artista": "Arctic Monkeys", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(145, 1, 'EntradaEstoque', 49, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000033", "discoId": 33, "fornecedor": "Tratore Distribuidora", "quantidade": 17, "valorCusto": 168.12, "dataEntrada": "2026-07-22"}'),
	(146, 2, 'Disco', 33, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000033", "titulo": "Favourite Worst Nightmare", "estoque": 17, "precoVenda": 268.99}'),
	(147, 2, 'Disco', 33, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000033", "titulo": "Favourite Worst Nightmare", "artista": "Arctic Monkeys", "estoque": 17, "isAtivo": true, "precoVenda": 269.00}'),
	(148, 1, 'Disco', 34, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000034", "titulo": "Blonde", "artista": "Frank Ocean", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(149, 1, 'EntradaEstoque', 50, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000034", "discoId": 34, "fornecedor": "Universal Music Brasil", "quantidade": 9, "valorCusto": 218.57, "dataEntrada": "2026-06-15"}'),
	(150, 2, 'Disco', 34, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000034", "titulo": "Blonde", "estoque": 9, "precoVenda": 459.00}'),
	(151, 1, 'Disco', 35, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000035", "titulo": "Utopia", "artista": "Travis Scott", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(152, 1, 'EntradaEstoque', 51, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000035", "discoId": 35, "fornecedor": "Universal Music Brasil", "quantidade": 20, "valorCusto": 255.62, "dataEntrada": "2026-06-15"}'),
	(153, 2, 'Disco', 35, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000035", "titulo": "Utopia", "estoque": 20, "precoVenda": 408.99}'),
	(154, 2, 'Disco', 35, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000035", "titulo": "Utopia", "artista": "Travis Scott", "estoque": 20, "isAtivo": true, "precoVenda": 409.00}'),
	(155, 1, 'Disco', 36, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000036", "titulo": "Culture II", "artista": "Migos", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(156, 1, 'EntradaEstoque', 52, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000036", "discoId": 36, "fornecedor": "Universal Music Brasil", "quantidade": 9, "valorCusto": 228.10, "dataEntrada": "2026-06-15"}'),
	(157, 2, 'Disco', 36, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000036", "titulo": "Culture II", "estoque": 9, "precoVenda": 479.01}'),
	(158, 2, 'Disco', 36, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000036", "titulo": "Culture II", "artista": "Migos", "estoque": 9, "isAtivo": true, "precoVenda": 479.00}'),
	(159, 1, 'Disco', 37, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000037", "titulo": "Metallica", "artista": "Metallica", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(160, 1, 'EntradaEstoque', 53, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000037", "discoId": 37, "fornecedor": "Universal Music Brasil", "quantidade": 21, "valorCusto": 193.53, "dataEntrada": "2026-06-15"}'),
	(161, 2, 'Disco', 37, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000037", "titulo": "Metallica", "estoque": 21, "precoVenda": 329.00}'),
	(162, 1, 'Disco', 38, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000038", "titulo": "Awaken, My Love!", "artista": "Childish Gambino", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(163, 1, 'EntradaEstoque', 54, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000038", "discoId": 38, "fornecedor": "Sony Music Entertainment", "quantidade": 6, "valorCusto": 199.38, "dataEntrada": "2025-12-01"}'),
	(164, 2, 'Disco', 38, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000038", "titulo": "Awaken, My Love!", "estoque": 6, "precoVenda": 319.01}'),
	(165, 2, 'Disco', 38, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000038", "titulo": "Awaken, My Love!", "artista": "Childish Gambino", "estoque": 6, "isAtivo": true, "precoVenda": 319.00}'),
	(166, 1, 'Disco', 39, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000039", "titulo": "Discovery", "artista": "Daft Punk", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(167, 1, 'EntradaEstoque', 55, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000039", "discoId": 39, "fornecedor": "Import LP Distribuidora", "quantidade": 11, "valorCusto": 194.76, "dataEntrada": "2026-07-15"}'),
	(168, 2, 'Disco', 39, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000039", "titulo": "Discovery", "estoque": 11, "precoVenda": 409.00}'),
	(304, 2, 'Pedido', 3, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(169, 1, 'Disco', 40, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000040", "titulo": "Whole Lotta Red", "artista": "Playboi Carti", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(170, 1, 'EntradaEstoque', 56, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000040", "discoId": 40, "fornecedor": "Universal Music Brasil", "quantidade": 9, "valorCusto": 204.29, "dataEntrada": "2026-06-15"}'),
	(171, 2, 'Disco', 40, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000040", "titulo": "Whole Lotta Red", "estoque": 9, "precoVenda": 429.01}'),
	(172, 2, 'Disco', 40, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000040", "titulo": "Whole Lotta Red", "artista": "Playboi Carti", "estoque": 9, "isAtivo": true, "precoVenda": 429.00}'),
	(173, 1, 'Disco', 41, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000041", "titulo": "My Beautiful Dark Twisted Fantasy", "artista": "Kanye West", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(174, 1, 'EntradaEstoque', 57, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000041", "discoId": 41, "fornecedor": "Tratore Distribuidora", "quantidade": 3, "valorCusto": 204.29, "dataEntrada": "2026-02-25"}'),
	(175, 2, 'Disco', 41, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000041", "titulo": "My Beautiful Dark Twisted Fantasy", "estoque": 3, "precoVenda": 429.01}'),
	(176, 2, 'Disco', 41, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000041", "titulo": "My Beautiful Dark Twisted Fantasy", "artista": "Kanye West", "estoque": 3, "isAtivo": true, "precoVenda": 429.00}'),
	(177, 1, 'Disco', 42, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000042", "titulo": "Not All Heroes Wear Capes", "artista": "Metro Boomin", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(178, 1, 'EntradaEstoque', 58, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000042", "discoId": 42, "fornecedor": "Import LP Distribuidora", "quantidade": 4, "valorCusto": 170.95, "dataEntrada": "2026-01-15"}'),
	(179, 2, 'Disco', 42, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000042", "titulo": "Not All Heroes Wear Capes", "estoque": 4, "precoVenda": 359.00}'),
	(180, 3, 'Disco', 42, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000042", "titulo": "Not All Heroes Wear Capes", "artista": "Metro Boomin", "estoque": 4, "isAtivo": false, "automatico": false, "precoVenda": 359.00, "justificativa": "Giro baixo desde a chegada de Heroes & Villains; espaço liberado para títulos com mais saída.", "categoriaStatus": "BAIXA DEMANDA"}'),
	(181, 1, 'Disco', 43, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000043", "titulo": "Blue Hawaii", "artista": "Elvis Presley", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(182, 1, 'EntradaEstoque', 59, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000043", "discoId": 43, "fornecedor": "Universal Music Brasil", "quantidade": 15, "valorCusto": 128.82, "dataEntrada": "2026-06-15"}'),
	(183, 2, 'Disco', 43, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000043", "titulo": "Blue Hawaii", "estoque": 15, "precoVenda": 218.99}'),
	(184, 2, 'Disco', 43, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000043", "titulo": "Blue Hawaii", "artista": "Elvis Presley", "estoque": 15, "isAtivo": true, "precoVenda": 219.00}'),
	(185, 1, 'Disco', 44, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000044", "titulo": "Rita Lee", "artista": "Rita Lee", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(186, 1, 'EntradaEstoque', 60, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000044", "discoId": 44, "fornecedor": "Universal Music Brasil", "quantidade": 16, "valorCusto": 146.47, "dataEntrada": "2026-06-15"}'),
	(187, 2, 'Disco', 44, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000044", "titulo": "Rita Lee", "estoque": 16, "precoVenda": 249.00}'),
	(188, 1, 'Disco', 45, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000045", "titulo": "Michael", "artista": "Killer Mike", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(189, 1, 'EntradaEstoque', 61, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000045", "discoId": 45, "fornecedor": "Tratore Distribuidora", "quantidade": 6, "valorCusto": 173.46, "dataEntrada": "2024-12-03"}'),
	(190, 2, 'Disco', 45, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000045", "titulo": "Michael", "estoque": 6, "precoVenda": 277.54}'),
	(191, 1, 'EntradaEstoque', 62, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000045", "discoId": 45, "fornecedor": "Tratore Distribuidora", "quantidade": 6, "valorCusto": 199.38, "dataEntrada": "2026-02-08"}'),
	(192, 2, 'Disco', 45, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000045", "titulo": "Michael", "estoque": 12, "precoVenda": 319.01}'),
	(193, 2, 'Disco', 45, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000045", "titulo": "Michael", "artista": "Killer Mike", "estoque": 12, "isAtivo": true, "precoVenda": 319.00}'),
	(194, 1, 'Disco', 46, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000046", "titulo": "Is This It", "artista": "The Strokes", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(195, 1, 'EntradaEstoque', 63, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000046", "discoId": 46, "fornecedor": "Sony Music Entertainment", "quantidade": 15, "valorCusto": 168.12, "dataEntrada": "2026-08-26"}'),
	(196, 2, 'Disco', 46, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000046", "titulo": "Is This It", "estoque": 15, "precoVenda": 268.99}'),
	(197, 2, 'Disco', 46, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000046", "titulo": "Is This It", "artista": "The Strokes", "estoque": 15, "isAtivo": true, "precoVenda": 269.00}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(198, 1, 'Disco', 47, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000047", "titulo": "At. Long. Last. A$AP", "artista": "ASAP Rocky", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(199, 1, 'EntradaEstoque', 64, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000047", "discoId": 47, "fornecedor": "Universal Music Brasil", "quantidade": 10, "valorCusto": 199.52, "dataEntrada": "2026-06-15"}'),
	(200, 2, 'Disco', 47, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000047", "titulo": "At. Long. Last. A$AP", "estoque": 10, "precoVenda": 418.99}'),
	(201, 2, 'Disco', 47, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000047", "titulo": "At. Long. Last. A$AP", "artista": "ASAP Rocky", "estoque": 10, "isAtivo": true, "precoVenda": 419.00}'),
	(203, 1, 'EntradaEstoque', 65, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000048", "discoId": 48, "fornecedor": "Sony Music Entertainment", "quantidade": 13, "valorCusto": 146.47, "dataEntrada": "2026-08-19"}'),
	(204, 2, 'Disco', 48, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000048", "titulo": "Diamond Life", "estoque": 13, "precoVenda": 249.00}'),
	(205, 1, 'Disco', 49, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000049", "titulo": "Birds In The Trap Sing McKnight", "artista": "Travis Scott", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(206, 1, 'EntradaEstoque', 66, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000049", "discoId": 49, "fornecedor": "Import LP Distribuidora", "quantidade": 9, "valorCusto": 154.62, "dataEntrada": "2025-01-20"}'),
	(207, 2, 'Disco', 49, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000049", "titulo": "Birds In The Trap Sing McKnight", "estoque": 9, "precoVenda": 324.70}'),
	(208, 1, 'EntradaEstoque', 67, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000049", "discoId": 49, "fornecedor": "Sony Music Entertainment", "quantidade": 9, "valorCusto": 175.71, "dataEntrada": "2025-11-05"}'),
	(209, 2, 'Disco', 49, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000049", "titulo": "Birds In The Trap Sing McKnight", "estoque": 18, "precoVenda": 368.99}'),
	(210, 2, 'Disco', 49, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000049", "titulo": "Birds In The Trap Sing McKnight", "artista": "Travis Scott", "estoque": 18, "isAtivo": true, "precoVenda": 369.00}'),
	(211, 1, 'Disco', 50, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000050", "titulo": "The Melodic Blue", "artista": "Baby Keem", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(212, 1, 'EntradaEstoque', 68, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000050", "discoId": 50, "fornecedor": "Universal Music Brasil", "quantidade": 13, "valorCusto": 224.38, "dataEntrada": "2026-06-15"}'),
	(213, 2, 'Disco', 50, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000050", "titulo": "The Melodic Blue", "estoque": 13, "precoVenda": 359.01}'),
	(214, 2, 'Disco', 50, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000050", "titulo": "The Melodic Blue", "artista": "Baby Keem", "estoque": 13, "isAtivo": true, "precoVenda": 359.00}'),
	(215, 1, 'Disco', 51, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000051", "titulo": "Mezmerize", "artista": "System Of A Down", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(216, 1, 'EntradaEstoque', 69, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000051", "discoId": 51, "fornecedor": "Sony Music Entertainment", "quantidade": 8, "valorCusto": 134.44, "dataEntrada": "2024-06-10"}'),
	(217, 2, 'Disco', 51, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000051", "titulo": "Mezmerize", "estoque": 8, "precoVenda": 215.10}'),
	(218, 1, 'EntradaEstoque', 70, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000051", "discoId": 51, "fornecedor": "Sony Music Entertainment", "quantidade": 6, "valorCusto": 149.38, "dataEntrada": "2025-02-14"}'),
	(219, 2, 'Disco', 51, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000051", "titulo": "Mezmerize", "estoque": 14, "precoVenda": 239.01}'),
	(220, 2, 'Disco', 51, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000051", "titulo": "Mezmerize", "artista": "System Of A Down", "estoque": 14, "isAtivo": true, "precoVenda": 239.00}'),
	(221, 1, 'Disco', 52, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000052", "titulo": "2014 Forest Hills Drive", "artista": "J. Cole", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(222, 1, 'EntradaEstoque', 71, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000052", "discoId": 52, "fornecedor": "Universal Music Brasil", "quantidade": 17, "valorCusto": 211.88, "dataEntrada": "2026-06-15"}'),
	(223, 2, 'Disco', 52, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000052", "titulo": "2014 Forest Hills Drive", "estoque": 17, "precoVenda": 339.01}'),
	(224, 2, 'Disco', 52, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000052", "titulo": "2014 Forest Hills Drive", "artista": "J. Cole", "estoque": 17, "isAtivo": true, "precoVenda": 339.00}'),
	(225, 1, 'Disco', 53, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000053", "titulo": "Nevermind", "artista": "Nirvana", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(226, 1, 'EntradaEstoque', 72, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000053", "discoId": 53, "fornecedor": "Universal Music Brasil", "quantidade": 24, "valorCusto": 170.00, "dataEntrada": "2026-06-15"}'),
	(227, 2, 'Disco', 53, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000053", "titulo": "Nevermind", "estoque": 24, "precoVenda": 289.00}'),
	(228, 1, 'Disco', 54, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000054", "titulo": "Purple Rain", "artista": "Prince And The Revolution", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(229, 1, 'EntradaEstoque', 73, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000054", "discoId": 54, "fornecedor": "Warner Music Brasil", "quantidade": 15, "valorCusto": 170.00, "dataEntrada": "2026-08-19"}'),
	(230, 2, 'Disco', 54, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000054", "titulo": "Purple Rain", "estoque": 15, "precoVenda": 289.00}'),
	(231, 1, 'Disco', 55, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000055", "titulo": "What A Time To Be Alive", "artista": "Drake", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(232, 1, 'EntradaEstoque', 74, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000055", "discoId": 55, "fornecedor": "Universal Music Brasil", "quantidade": 9, "valorCusto": 175.71, "dataEntrada": "2026-06-15"}'),
	(233, 2, 'Disco', 55, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000055", "titulo": "What A Time To Be Alive", "estoque": 9, "precoVenda": 368.99}'),
	(234, 2, 'Disco', 55, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000055", "titulo": "What A Time To Be Alive", "artista": "Drake", "estoque": 9, "isAtivo": true, "precoVenda": 369.00}'),
	(235, 1, 'Disco', 56, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000056", "titulo": "Un Verano Sin Ti", "artista": "Bad Bunny", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(236, 1, 'EntradaEstoque', 75, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000056", "discoId": 56, "fornecedor": "Import LP Distribuidora", "quantidade": 10, "valorCusto": 171.00, "dataEntrada": "2024-11-08"}'),
	(238, 1, 'EntradaEstoque', 76, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000056", "discoId": 56, "fornecedor": "Import LP Distribuidora", "quantidade": 10, "valorCusto": 190.00, "dataEntrada": "2025-08-19"}'),
	(239, 2, 'Disco', 56, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000056", "titulo": "Un Verano Sin Ti", "estoque": 20, "precoVenda": 399.00}'),
	(240, 1, 'Disco', 57, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000057", "titulo": "Late Registration", "artista": "Kanye West", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(241, 1, 'EntradaEstoque', 77, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000057", "discoId": 57, "fornecedor": "Universal Music Brasil", "quantidade": 9, "valorCusto": 190.00, "dataEntrada": "2026-07-08"}'),
	(242, 2, 'Disco', 57, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000057", "titulo": "Late Registration", "estoque": 9, "precoVenda": 399.00}'),
	(243, 1, 'Disco', 58, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000058", "titulo": "Maggot Brain", "artista": "Funkadelic", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(244, 1, 'EntradaEstoque', 78, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000058", "discoId": 58, "fornecedor": "Import LP Distribuidora", "quantidade": 8, "valorCusto": 151.90, "dataEntrada": "2026-08-12"}'),
	(245, 2, 'Disco', 58, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000058", "titulo": "Maggot Brain", "estoque": 8, "precoVenda": 318.99}'),
	(246, 2, 'Disco', 58, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000058", "titulo": "Maggot Brain", "artista": "Funkadelic", "estoque": 8, "isAtivo": true, "precoVenda": 319.00}'),
	(247, 1, 'Disco', 59, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000059", "titulo": "Channel Orange", "artista": "Frank Ocean", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(248, 1, 'EntradaEstoque', 79, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000059", "discoId": 59, "fornecedor": "Import LP Distribuidora", "quantidade": 5, "valorCusto": 179.57, "dataEntrada": "2025-05-06"}'),
	(249, 2, 'Disco', 59, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000059", "titulo": "Channel Orange", "estoque": 5, "precoVenda": 377.10}'),
	(250, 1, 'EntradaEstoque', 80, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000059", "discoId": 59, "fornecedor": "Import LP Distribuidora", "quantidade": 5, "valorCusto": 199.52, "dataEntrada": "2026-03-21"}'),
	(251, 2, 'Disco', 59, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000059", "titulo": "Channel Orange", "estoque": 10, "precoVenda": 418.99}'),
	(252, 2, 'Disco', 59, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000059", "titulo": "Channel Orange", "artista": "Frank Ocean", "estoque": 10, "isAtivo": true, "precoVenda": 419.00}'),
	(253, 1, 'Disco', 60, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000060", "titulo": "Hardstone Psycho", "artista": "Don Toliver", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(254, 1, 'EntradaEstoque', 81, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000060", "discoId": 60, "fornecedor": "Universal Music Brasil", "quantidade": 25, "valorCusto": 215.68, "dataEntrada": "2026-06-15"}'),
	(255, 2, 'Disco', 60, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000060", "titulo": "Hardstone Psycho", "estoque": 25, "precoVenda": 399.01}'),
	(256, 2, 'Disco', 60, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000060", "titulo": "Hardstone Psycho", "artista": "Don Toliver", "estoque": 25, "isAtivo": true, "precoVenda": 399.00}'),
	(257, 1, 'Disco', 61, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000061", "titulo": "SOS", "artista": "SZA", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(258, 1, 'EntradaEstoque', 82, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000061", "discoId": 61, "fornecedor": "Universal Music Brasil", "quantidade": 18, "valorCusto": 230.62, "dataEntrada": "2026-06-15"}'),
	(259, 2, 'Disco', 61, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000061", "titulo": "SOS", "estoque": 18, "precoVenda": 368.99}'),
	(260, 2, 'Disco', 61, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000061", "titulo": "SOS", "artista": "SZA", "estoque": 18, "isAtivo": true, "precoVenda": 369.00}'),
	(261, 3, 'Disco', 61, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000061", "titulo": "SOS", "artista": "SZA", "estoque": 18, "isAtivo": false, "automatico": false, "precoVenda": 369.00, "justificativa": "Prensagem dupla esgotada no fornecedor, sem data para uma nova tiragem.", "categoriaStatus": "FORA DE LINHA"}'),
	(262, 1, 'Disco', 62, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000062", "titulo": "Are You Experienced", "artista": "The Jimi Hendrix Experience", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(263, 1, 'EntradaEstoque', 83, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000062", "discoId": 62, "fornecedor": "Sony Music Entertainment", "quantidade": 10, "valorCusto": 170.00, "dataEntrada": "2026-08-05"}'),
	(264, 2, 'Disco', 62, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000062", "titulo": "Are You Experienced", "estoque": 10, "precoVenda": 289.00}'),
	(265, 1, 'Disco', 63, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000063", "titulo": "Rodeo", "artista": "Travis Scott", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(266, 1, 'EntradaEstoque', 84, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000063", "discoId": 63, "fornecedor": "Import LP Distribuidora", "quantidade": 7, "valorCusto": 180.48, "dataEntrada": "2026-01-09"}'),
	(267, 2, 'Disco', 63, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000063", "titulo": "Rodeo", "estoque": 7, "precoVenda": 379.01}'),
	(268, 2, 'Disco', 63, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000063", "titulo": "Rodeo", "artista": "Travis Scott", "estoque": 7, "isAtivo": true, "precoVenda": 379.00}'),
	(269, 1, 'Disco', 64, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000064", "titulo": "The Score", "artista": "Fugees", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(270, 1, 'EntradaEstoque', 85, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000064", "discoId": 64, "fornecedor": "Sony Music Entertainment", "quantidade": 16, "valorCusto": 193.53, "dataEntrada": "2026-07-08"}'),
	(271, 2, 'Disco', 64, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000064", "titulo": "The Score", "estoque": 16, "precoVenda": 329.00}'),
	(272, 1, 'Disco', 65, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000065", "titulo": "Back To Black", "artista": "Amy Winehouse", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(273, 1, 'EntradaEstoque', 86, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000065", "discoId": 65, "fornecedor": "Universal Music Brasil", "quantidade": 19, "valorCusto": 174.38, "dataEntrada": "2026-09-02"}'),
	(274, 2, 'Disco', 65, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000065", "titulo": "Back To Black", "estoque": 19, "precoVenda": 279.01}'),
	(275, 2, 'Disco', 65, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000065", "titulo": "Back To Black", "artista": "Amy Winehouse", "estoque": 19, "isAtivo": true, "precoVenda": 279.00}'),
	(276, 1, 'Disco', 66, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000066", "titulo": "Love Sick", "artista": "Don Toliver", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(277, 1, 'EntradaEstoque', 87, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000066", "discoId": 66, "fornecedor": "Universal Music Brasil", "quantidade": 11, "valorCusto": 218.12, "dataEntrada": "2026-06-15"}'),
	(278, 2, 'Disco', 66, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000066", "titulo": "Love Sick", "estoque": 11, "precoVenda": 348.99}'),
	(279, 2, 'Disco', 66, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000066", "titulo": "Love Sick", "artista": "Don Toliver", "estoque": 11, "isAtivo": true, "precoVenda": 349.00}'),
	(280, 1, 'Disco', 67, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000067", "titulo": "Igor", "artista": "Tyler, The Creator", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(281, 1, 'EntradaEstoque', 88, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000067", "discoId": 67, "fornecedor": "Import LP Distribuidora", "quantidade": 12, "valorCusto": 166.19, "dataEntrada": "2026-07-29"}'),
	(282, 2, 'Disco', 67, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000067", "titulo": "Igor", "estoque": 12, "precoVenda": 349.00}'),
	(283, 1, 'Disco', 68, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000068", "titulo": "Stankonia", "artista": "OutKast", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(284, 1, 'EntradaEstoque', 89, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000068", "discoId": 68, "fornecedor": "Sony Music Entertainment", "quantidade": 6, "valorCusto": 217.06, "dataEntrada": "2026-09-10"}'),
	(285, 2, 'Disco', 68, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000068", "titulo": "Stankonia", "estoque": 6, "precoVenda": 369.00}'),
	(286, 1, 'EntradaEstoque', 90, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000068", "discoId": 68, "fornecedor": "Sony Music Entertainment", "quantidade": 4, "valorCusto": 212.40, "dataEntrada": "2026-09-24"}'),
	(287, 2, 'Disco', 68, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000068", "titulo": "Stankonia", "estoque": 10, "precoVenda": 369.00}'),
	(288, 1, 'Disco', 69, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000069", "titulo": "Camp", "artista": "Childish Gambino", "estoque": 0, "isAtivo": true, "precoVenda": 0.00}'),
	(289, 1, 'EntradaEstoque', 91, 'curadoria', '2026-11-30 19:11:00.206103', '{"disco": "DSC-000069", "discoId": 69, "fornecedor": "Import LP Distribuidora", "quantidade": 7, "valorCusto": 170.95, "dataEntrada": "2026-09-17"}'),
	(290, 2, 'Disco', 69, 'curadoria', '2026-11-30 19:11:00.206103', '{"codigo": "DSC-000069", "titulo": "Camp", "estoque": 7, "precoVenda": 359.00}'),
	(291, 1, 'Pedido', 1, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Heroes & Villains", "discoId": 17, "quantidade": 1, "precoUnitario": 369.00}], "total": 422.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 369.00, "pagamentos": [{"valor": 422.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(292, 2, 'Disco', 17, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000017", "origem": "Pedido 1", "titulo": "Heroes & Villains", "estoque": 7, "movimento": "BAIXA", "quantidade": 1}'),
	(293, 2, 'Pedido', 1, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(294, 2, 'Pedido', 1, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(295, 2, 'Pedido', 1, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(296, 1, 'Pedido', 2, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Un Verano Sin Ti", "discoId": 56, "quantidade": 1, "precoUnitario": 399.00}, {"titulo": "Birds In The Trap Sing McKnight", "discoId": 49, "quantidade": 1, "precoUnitario": 369.00}], "total": 811.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 768.00, "pagamentos": [{"valor": 811.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(297, 2, 'Disco', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000056", "origem": "Pedido 2", "titulo": "Un Verano Sin Ti", "estoque": 19, "movimento": "BAIXA", "quantidade": 1}'),
	(298, 2, 'Disco', 49, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000049", "origem": "Pedido 2", "titulo": "Birds In The Trap Sing McKnight", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(299, 2, 'Pedido', 2, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(300, 2, 'Pedido', 2, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(301, 2, 'Pedido', 2, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(302, 1, 'Pedido', 3, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Un Verano Sin Ti", "discoId": 56, "quantidade": 1, "precoUnitario": 399.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 399.00, "pagamentos": [{"valor": 432.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(303, 2, 'Disco', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000056", "origem": "Pedido 3", "titulo": "Un Verano Sin Ti", "estoque": 18, "movimento": "BAIXA", "quantidade": 1}'),
	(305, 2, 'Pedido', 3, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(306, 2, 'Pedido', 3, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(307, 1, 'Pedido', 4, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Un Verano Sin Ti", "discoId": 56, "quantidade": 1, "precoUnitario": 399.00}], "total": 437.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 399.00, "pagamentos": [{"valor": 437.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(308, 2, 'Disco', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000056", "origem": "Pedido 4", "titulo": "Un Verano Sin Ti", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(309, 2, 'Pedido', 4, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(310, 2, 'Pedido', 4, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(311, 2, 'Pedido', 4, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(312, 1, 'Pedido', 5, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "África Brasil", "discoId": 26, "quantidade": 1, "precoUnitario": 269.00}], "total": 297.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 269.00, "pagamentos": [{"valor": 297.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(313, 2, 'Disco', 26, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000026", "origem": "Pedido 5", "titulo": "África Brasil", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(314, 2, 'Pedido', 5, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(315, 2, 'Pedido', 5, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(316, 2, 'Pedido', 5, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(317, 1, 'Pedido', 6, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Debí Tirar Más Fotos", "discoId": 9, "quantidade": 1, "precoUnitario": 389.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 389.00, "pagamentos": [{"valor": 432.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(318, 2, 'Disco', 9, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000009", "origem": "Pedido 6", "titulo": "Debí Tirar Más Fotos", "estoque": 20, "movimento": "BAIXA", "quantidade": 1}'),
	(319, 2, 'Pedido', 6, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(320, 2, 'Pedido', 6, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(321, 2, 'Pedido', 6, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(322, 1, 'Pedido', 7, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Octane", "discoId": 24, "quantidade": 2, "precoUnitario": 329.00}], "total": 701.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 658.00, "pagamentos": [{"valor": 701.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(323, 2, 'Pedido', 7, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(324, 1, 'Pedido', 8, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Songs In The Key Of Life", "discoId": 18, "quantidade": 1, "precoUnitario": 379.00}], "total": 417.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 379.00, "pagamentos": [{"valor": 417.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(325, 2, 'Disco', 18, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000018", "origem": "Pedido 8", "titulo": "Songs In The Key Of Life", "estoque": 10, "movimento": "BAIXA", "quantidade": 1}'),
	(326, 2, 'Pedido', 8, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(327, 2, 'Pedido', 8, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(328, 2, 'Pedido', 8, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(329, 1, 'Pedido', 9, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Hardstone Psycho", "discoId": 60, "quantidade": 1, "precoUnitario": 399.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 399.00, "pagamentos": [{"valor": 432.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(330, 2, 'Disco', 60, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000060", "origem": "Pedido 9", "titulo": "Hardstone Psycho", "estoque": 24, "movimento": "BAIXA", "quantidade": 1}'),
	(331, 2, 'Pedido', 9, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(332, 2, 'Pedido', 9, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(333, 2, 'Pedido', 9, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(334, 1, 'Pedido', 10, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Camp", "discoId": 69, "quantidade": 1, "precoUnitario": 359.00}], "total": 387.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 359.00, "pagamentos": [{"valor": 387.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(335, 2, 'Pedido', 10, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(336, 1, 'Pedido', 11, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 41.00, "itens": [{"titulo": "Astroworld", "discoId": 1, "quantidade": 2, "precoUnitario": 389.00}, {"titulo": "Un Verano Sin Ti", "discoId": 56, "quantidade": 1, "precoUnitario": 399.00}], "total": 1218.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 1177.00, "pagamentos": [{"valor": 1218.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(337, 2, 'Disco', 1, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000001", "origem": "Pedido 11", "titulo": "Astroworld", "estoque": 17, "movimento": "BAIXA", "quantidade": 2}'),
	(338, 2, 'Disco', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000056", "origem": "Pedido 11", "titulo": "Un Verano Sin Ti", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(339, 2, 'Pedido', 11, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(340, 2, 'Pedido', 11, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(341, 2, 'Pedido', 11, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(342, 1, 'Pedido', 12, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Back To Black", "discoId": 65, "quantidade": 1, "precoUnitario": 279.00}], "total": 317.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 279.00, "pagamentos": [{"valor": 317.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(343, 2, 'Disco', 65, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000065", "origem": "Pedido 12", "titulo": "Back To Black", "estoque": 18, "movimento": "BAIXA", "quantidade": 1}'),
	(344, 2, 'Pedido', 12, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(345, 2, 'Pedido', 12, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(346, 2, 'Pedido', 12, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(347, 1, 'Pedido', 13, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 41.00, "itens": [{"titulo": "God Does Like Ugly", "discoId": 32, "quantidade": 1, "precoUnitario": 389.00}, {"titulo": "Whole Lotta Red", "discoId": 40, "quantidade": 2, "precoUnitario": 429.00}], "total": 1288.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 1247.00, "pagamentos": [{"valor": 1288.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(348, 2, 'Disco', 32, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000032", "origem": "Pedido 13", "titulo": "God Does Like Ugly", "estoque": 21, "movimento": "BAIXA", "quantidade": 1}'),
	(349, 2, 'Disco', 40, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000040", "origem": "Pedido 13", "titulo": "Whole Lotta Red", "estoque": 7, "movimento": "BAIXA", "quantidade": 2}'),
	(350, 2, 'Pedido', 13, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(351, 2, 'Pedido', 13, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(352, 2, 'Pedido', 13, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(353, 1, 'Pedido', 14, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Is This It", "discoId": 46, "quantidade": 1, "precoUnitario": 269.00}], "total": 312.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 269.00, "pagamentos": [{"valor": 312.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(354, 2, 'Disco', 46, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000046", "origem": "Pedido 14", "titulo": "Is This It", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(355, 2, 'Pedido', 14, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(356, 2, 'Pedido', 14, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(357, 2, 'Pedido', 14, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(358, 1, 'Pedido', 15, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Debí Tirar Más Fotos", "discoId": 9, "quantidade": 2, "precoUnitario": 389.00}], "total": 806.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 778.00, "pagamentos": [{"valor": 806.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(359, 2, 'Disco', 9, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000009", "origem": "Pedido 15", "titulo": "Debí Tirar Más Fotos", "estoque": 18, "movimento": "BAIXA", "quantidade": 2}'),
	(360, 2, 'Pedido', 15, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(361, 2, 'Pedido', 15, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(362, 2, 'Pedido', 15, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(363, 1, 'Pedido', 16, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Back To Black", "discoId": 65, "quantidade": 1, "precoUnitario": 279.00}, {"titulo": "Illmatic", "discoId": 8, "quantidade": 1, "precoUnitario": 289.00}], "total": 601.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 568.00, "pagamentos": [{"valor": 601.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(364, 2, 'Disco', 65, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000065", "origem": "Pedido 16", "titulo": "Back To Black", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(365, 2, 'Disco', 8, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000008", "origem": "Pedido 16", "titulo": "Illmatic", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(366, 2, 'Pedido', 16, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(367, 2, 'Pedido', 16, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(368, 2, 'Pedido', 16, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(369, 1, 'Pedido', 17, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Octane", "discoId": 24, "quantidade": 1, "precoUnitario": 329.00}], "total": 372.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 329.00, "pagamentos": [{"valor": 372.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(370, 2, 'Disco', 24, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000024", "origem": "Pedido 17", "titulo": "Octane", "estoque": 27, "movimento": "BAIXA", "quantidade": 1}'),
	(371, 2, 'Pedido', 17, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(372, 2, 'Pedido', 17, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(373, 2, 'Pedido', 17, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(374, 1, 'Pedido', 18, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Channel Orange", "discoId": 59, "quantidade": 1, "precoUnitario": 419.00}], "total": 472.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 419.00, "pagamentos": [{"valor": 472.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(375, 2, 'Disco', 59, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000059", "origem": "Pedido 18", "titulo": "Channel Orange", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(376, 2, 'Pedido', 18, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(377, 2, 'Pedido', 18, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(378, 2, 'Pedido', 18, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(379, 1, 'Pedido', 19, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Random Access Memories", "discoId": 16, "quantidade": 1, "precoUnitario": 429.00}], "total": 457.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 429.00, "pagamentos": [{"valor": 457.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(380, 2, 'Disco', 16, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000016", "origem": "Pedido 19", "titulo": "Random Access Memories", "estoque": 7, "movimento": "BAIXA", "quantidade": 1}'),
	(381, 2, 'Pedido', 19, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(382, 2, 'Pedido', 19, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(383, 2, 'Pedido', 19, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(384, 1, 'Pedido', 20, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Huncho Jack, Jack Huncho", "discoId": 14, "quantidade": 1, "precoUnitario": 379.00}], "total": 417.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 379.00, "pagamentos": [{"valor": 417.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(385, 2, 'Pedido', 20, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(386, 1, 'Pedido', 21, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "The Score", "discoId": 64, "quantidade": 1, "precoUnitario": 329.00}], "total": 372.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 329.00, "pagamentos": [{"valor": 372.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(387, 2, 'Disco', 64, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000064", "origem": "Pedido 21", "titulo": "The Score", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(388, 2, 'Pedido', 21, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(389, 2, 'Pedido', 21, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(390, 2, 'Pedido', 21, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(391, 1, 'Pedido', 22, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "It Takes A Nation Of Millions To Hold Us Back", "discoId": 15, "quantidade": 1, "precoUnitario": 339.00}, {"titulo": "Un Verano Sin Ti", "discoId": 56, "quantidade": 1, "precoUnitario": 399.00}], "total": 771.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 738.00, "pagamentos": [{"valor": 771.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(392, 2, 'Disco', 15, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000015", "origem": "Pedido 22", "titulo": "It Takes A Nation Of Millions To Hold Us Back", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(393, 2, 'Disco', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000056", "origem": "Pedido 22", "titulo": "Un Verano Sin Ti", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(394, 2, 'Pedido', 22, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(395, 2, 'Pedido', 22, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(396, 2, 'Pedido', 22, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(428, 2, 'Pedido', 29, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(397, 1, 'Pedido', 23, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "The Dark Side Of The Moon", "discoId": 5, "quantidade": 1, "precoUnitario": 299.00}], "total": 332.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 299.00, "pagamentos": [{"valor": 332.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(398, 2, 'Disco', 5, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000005", "origem": "Pedido 23", "titulo": "The Dark Side Of The Moon", "estoque": 20, "movimento": "BAIXA", "quantidade": 1}'),
	(399, 2, 'Pedido', 23, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(400, 2, 'Pedido', 23, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(401, 2, 'Pedido', 23, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(402, 1, 'Pedido', 24, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Nevermind", "discoId": 53, "quantidade": 1, "precoUnitario": 289.00}], "total": 332.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 289.00, "pagamentos": [{"valor": 332.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(403, 2, 'Disco', 53, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000053", "origem": "Pedido 24", "titulo": "Nevermind", "estoque": 23, "movimento": "BAIXA", "quantidade": 1}'),
	(404, 2, 'Pedido', 24, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(405, 2, 'Pedido', 24, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(406, 2, 'Pedido', 24, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(407, 1, 'Pedido', 25, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Currents", "discoId": 2, "quantidade": 1, "precoUnitario": 349.00}], "total": 377.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 349.00, "pagamentos": [{"valor": 377.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(408, 2, 'Disco', 2, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000002", "origem": "Pedido 25", "titulo": "Currents", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(409, 2, 'Pedido', 25, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(410, 2, 'Pedido', 25, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(411, 2, 'Pedido', 25, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(412, 1, 'Pedido', 26, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Nevermind", "discoId": 53, "quantidade": 1, "precoUnitario": 289.00}], "total": 332.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 289.00, "pagamentos": [{"valor": 332.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(413, 2, 'Pedido', 26, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(414, 1, 'Pedido', 27, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "God Does Like Ugly", "discoId": 32, "quantidade": 1, "precoUnitario": 389.00}], "total": 427.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 389.00, "pagamentos": [{"valor": 427.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(415, 2, 'Disco', 32, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000032", "origem": "Pedido 27", "titulo": "God Does Like Ugly", "estoque": 20, "movimento": "BAIXA", "quantidade": 1}'),
	(416, 2, 'Pedido', 27, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(417, 2, 'Pedido', 27, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(418, 2, 'Pedido', 27, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(419, 1, 'Pedido', 28, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Illmatic", "discoId": 8, "quantidade": 1, "precoUnitario": 289.00}], "total": 342.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 289.00, "pagamentos": [{"valor": 342.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(420, 2, 'Disco', 8, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000008", "origem": "Pedido 28", "titulo": "Illmatic", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(421, 2, 'Pedido', 28, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(422, 2, 'Pedido', 28, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(423, 2, 'Pedido', 28, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(424, 1, 'Pedido', 29, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Metallica", "discoId": 37, "quantidade": 1, "precoUnitario": 329.00}], "total": 367.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 329.00, "pagamentos": [{"valor": 367.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(425, 2, 'Disco', 37, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000037", "origem": "Pedido 29", "titulo": "Metallica", "estoque": 20, "movimento": "BAIXA", "quantidade": 1}'),
	(426, 2, 'Pedido', 29, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(427, 2, 'Pedido', 29, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(429, 1, 'Pedido', 30, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "So Much Fun", "discoId": 11, "quantidade": 1, "precoUnitario": 319.00}], "total": 352.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 319.00, "pagamentos": [{"valor": 352.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(430, 2, 'Disco', 11, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000011", "origem": "Pedido 30", "titulo": "So Much Fun", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(431, 2, 'Pedido', 30, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(432, 2, 'Pedido', 30, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(433, 2, 'Pedido', 30, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(434, 1, 'Pedido', 31, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Favourite Worst Nightmare", "discoId": 33, "quantidade": 2, "precoUnitario": 269.00}], "total": 581.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 538.00, "pagamentos": [{"valor": 581.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(435, 2, 'Disco', 33, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000033", "origem": "Pedido 31", "titulo": "Favourite Worst Nightmare", "estoque": 15, "movimento": "BAIXA", "quantidade": 2}'),
	(436, 2, 'Pedido', 31, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(437, 2, 'Pedido', 31, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(438, 2, 'Pedido', 31, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(439, 1, 'Pedido', 32, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Debí Tirar Más Fotos", "discoId": 9, "quantidade": 1, "precoUnitario": 389.00}], "total": 417.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 389.00, "pagamentos": [{"valor": 417.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(440, 2, 'Disco', 9, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000009", "origem": "Pedido 32", "titulo": "Debí Tirar Más Fotos", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(441, 2, 'Pedido', 32, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(442, 2, 'Pedido', 32, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(443, 2, 'Pedido', 32, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(444, 1, 'Pedido', 33, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Birds In The Trap Sing McKnight", "discoId": 49, "quantidade": 1, "precoUnitario": 369.00}], "total": 402.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 369.00, "pagamentos": [{"valor": 402.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(445, 2, 'Disco', 49, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000049", "origem": "Pedido 33", "titulo": "Birds In The Trap Sing McKnight", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(446, 2, 'Pedido', 33, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(447, 2, 'Pedido', 33, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(448, 2, 'Pedido', 33, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(449, 1, 'Pedido', 34, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Long.Live.A$AP", "discoId": 23, "quantidade": 1, "precoUnitario": 389.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 389.00, "pagamentos": [{"valor": 432.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(450, 2, 'Disco', 23, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000023", "origem": "Pedido 34", "titulo": "Long.Live.A$AP", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(451, 2, 'Pedido', 34, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(452, 2, 'Pedido', 34, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(453, 2, 'Pedido', 34, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(454, 1, 'Pedido', 35, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "2014 Forest Hills Drive", "discoId": 52, "quantidade": 1, "precoUnitario": 339.00}, {"titulo": "Hardstone Psycho", "discoId": 60, "quantidade": 1, "precoUnitario": 399.00}], "total": 771.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 738.00, "pagamentos": [{"valor": 771.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(455, 2, 'Disco', 52, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000052", "origem": "Pedido 35", "titulo": "2014 Forest Hills Drive", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(456, 2, 'Disco', 60, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000060", "origem": "Pedido 35", "titulo": "Hardstone Psycho", "estoque": 23, "movimento": "BAIXA", "quantidade": 1}'),
	(457, 2, 'Pedido', 35, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(458, 2, 'Pedido', 35, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(459, 2, 'Pedido', 35, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(490, 2, 'Pedido', 42, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(460, 1, 'Pedido', 36, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Favourite Worst Nightmare", "discoId": 33, "quantidade": 1, "precoUnitario": 269.00}], "total": 297.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 269.00, "pagamentos": [{"valor": 297.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(461, 2, 'Disco', 33, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000033", "origem": "Pedido 36", "titulo": "Favourite Worst Nightmare", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(462, 2, 'Pedido', 36, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(463, 2, 'Pedido', 36, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(464, 2, 'Pedido', 36, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(465, 1, 'Pedido', 37, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Love Sick", "discoId": 66, "quantidade": 1, "precoUnitario": 349.00}], "total": 387.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 349.00, "pagamentos": [{"valor": 387.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(466, 2, 'Disco', 66, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000066", "origem": "Pedido 37", "titulo": "Love Sick", "estoque": 10, "movimento": "BAIXA", "quantidade": 1}'),
	(467, 2, 'Pedido', 37, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(468, 2, 'Pedido', 37, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(469, 2, 'Pedido', 37, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(470, 1, 'Pedido', 38, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Thriller", "discoId": 3, "quantidade": 1, "precoUnitario": 229.00}], "total": 282.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 229.00, "pagamentos": [{"valor": 282.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(471, 2, 'Disco', 3, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000003", "origem": "Pedido 38", "titulo": "Thriller", "estoque": 25, "movimento": "BAIXA", "quantidade": 1}'),
	(472, 2, 'Pedido', 38, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(473, 2, 'Pedido', 38, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(474, 2, 'Pedido', 38, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(475, 1, 'Pedido', 39, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Astroworld", "discoId": 1, "quantidade": 1, "precoUnitario": 389.00}, {"titulo": "At. Long. Last. A$AP", "discoId": 47, "quantidade": 1, "precoUnitario": 419.00}], "total": 841.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 808.00, "pagamentos": [{"valor": 841.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(476, 2, 'Disco', 1, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000001", "origem": "Pedido 39", "titulo": "Astroworld", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(477, 2, 'Disco', 47, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000047", "origem": "Pedido 39", "titulo": "At. Long. Last. A$AP", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(478, 2, 'Pedido', 39, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(479, 2, 'Pedido', 39, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(480, 2, 'Pedido', 39, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(481, 1, 'Pedido', 40, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Metallica", "discoId": 37, "quantidade": 1, "precoUnitario": 329.00}], "total": 372.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 329.00, "pagamentos": [{"valor": 372.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(482, 2, 'Disco', 37, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000037", "origem": "Pedido 40", "titulo": "Metallica", "estoque": 19, "movimento": "BAIXA", "quantidade": 1}'),
	(483, 2, 'Pedido', 40, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(484, 2, 'Pedido', 40, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(485, 2, 'Pedido', 40, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(486, 1, 'Pedido', 41, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Discovery", "discoId": 39, "quantidade": 2, "precoUnitario": 409.00}], "total": 856.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 818.00, "pagamentos": [{"valor": 856.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(487, 2, 'Pedido', 41, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(488, 1, 'Pedido', 42, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Thriller", "discoId": 3, "quantidade": 1, "precoUnitario": 229.00}], "total": 257.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 229.00, "pagamentos": [{"valor": 257.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(489, 2, 'Disco', 3, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000003", "origem": "Pedido 42", "titulo": "Thriller", "estoque": 24, "movimento": "BAIXA", "quantidade": 1}'),
	(491, 2, 'Pedido', 42, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(492, 2, 'Pedido', 42, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(493, 1, 'Pedido', 43, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "AM", "discoId": 25, "quantidade": 1, "precoUnitario": 279.00}], "total": 312.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 279.00, "pagamentos": [{"valor": 312.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(494, 2, 'Disco', 25, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000025", "origem": "Pedido 43", "titulo": "AM", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(495, 2, 'Pedido', 43, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(496, 2, 'Pedido', 43, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(497, 2, 'Pedido', 43, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(498, 1, 'Pedido', 44, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Mezzanine", "discoId": 31, "quantidade": 1, "precoUnitario": 389.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 389.00, "pagamentos": [{"valor": 432.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(499, 2, 'Disco', 31, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000031", "origem": "Pedido 44", "titulo": "Mezzanine", "estoque": 7, "movimento": "BAIXA", "quantidade": 1}'),
	(500, 2, 'Pedido', 44, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(501, 2, 'Pedido', 44, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(502, 2, 'Pedido', 44, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(503, 1, 'Pedido', 45, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Back To Black", "discoId": 65, "quantidade": 1, "precoUnitario": 279.00}], "total": 312.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 279.00, "pagamentos": [{"valor": 312.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(504, 2, 'Disco', 65, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000065", "origem": "Pedido 45", "titulo": "Back To Black", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(505, 2, 'Pedido', 45, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(506, 2, 'Pedido', 45, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(507, 2, 'Pedido', 45, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(508, 1, 'Pedido', 46, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Metallica", "discoId": 37, "quantidade": 1, "precoUnitario": 329.00}], "total": 372.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 329.00, "pagamentos": [{"valor": 372.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(509, 2, 'Disco', 37, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000037", "origem": "Pedido 46", "titulo": "Metallica", "estoque": 18, "movimento": "BAIXA", "quantidade": 1}'),
	(510, 2, 'Pedido', 46, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(511, 2, 'Pedido', 46, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(512, 2, 'Pedido', 46, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(513, 1, 'Pedido', 47, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Favourite Worst Nightmare", "discoId": 33, "quantidade": 1, "precoUnitario": 269.00}, {"titulo": "It Takes A Nation Of Millions To Hold Us Back", "discoId": 15, "quantidade": 2, "precoUnitario": 339.00}], "total": 980.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 947.00, "pagamentos": [{"valor": 980.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(514, 2, 'Disco', 33, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000033", "origem": "Pedido 47", "titulo": "Favourite Worst Nightmare", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(515, 2, 'Disco', 15, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000015", "origem": "Pedido 47", "titulo": "It Takes A Nation Of Millions To Hold Us Back", "estoque": 6, "movimento": "BAIXA", "quantidade": 2}'),
	(516, 2, 'Pedido', 47, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(517, 2, 'Pedido', 47, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(518, 2, 'Pedido', 47, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(519, 1, 'Pedido', 48, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Octane", "discoId": 24, "quantidade": 1, "precoUnitario": 329.00}, {"titulo": "Purple Rain", "discoId": 54, "quantidade": 1, "precoUnitario": 289.00}], "total": 646.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 618.00, "pagamentos": [{"valor": 646.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(520, 2, 'Disco', 24, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000024", "origem": "Pedido 48", "titulo": "Octane", "estoque": 26, "movimento": "BAIXA", "quantidade": 1}'),
	(521, 2, 'Disco', 54, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000054", "origem": "Pedido 48", "titulo": "Purple Rain", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(522, 2, 'Pedido', 48, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(523, 2, 'Pedido', 48, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(524, 2, 'Pedido', 48, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(525, 1, 'Pedido', 49, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "África Brasil", "discoId": 26, "quantidade": 1, "precoUnitario": 269.00}], "total": 302.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 269.00, "pagamentos": [{"valor": 302.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(526, 2, 'Disco', 26, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000026", "origem": "Pedido 49", "titulo": "África Brasil", "estoque": 10, "movimento": "BAIXA", "quantidade": 1}'),
	(527, 2, 'Pedido', 49, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(528, 2, 'Pedido', 49, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(529, 2, 'Pedido', 49, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(530, 1, 'Pedido', 50, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Nevermind", "discoId": 53, "quantidade": 1, "precoUnitario": 289.00}], "total": 317.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 289.00, "pagamentos": [{"valor": 317.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(531, 2, 'Disco', 53, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000053", "origem": "Pedido 50", "titulo": "Nevermind", "estoque": 22, "movimento": "BAIXA", "quantidade": 1}'),
	(532, 2, 'Pedido', 50, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(533, 2, 'Pedido', 50, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(534, 2, 'Pedido', 50, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(535, 1, 'Pedido', 51, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "The Dark Side Of The Moon", "discoId": 5, "quantidade": 1, "precoUnitario": 299.00}], "total": 337.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 299.00, "pagamentos": [{"valor": 337.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(536, 2, 'Pedido', 51, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(537, 1, 'Pedido', 52, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Utopia", "discoId": 35, "quantidade": 1, "precoUnitario": 409.00}], "total": 462.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 409.00, "pagamentos": [{"valor": 462.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(538, 2, 'Disco', 35, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000035", "origem": "Pedido 52", "titulo": "Utopia", "estoque": 19, "movimento": "BAIXA", "quantidade": 1}'),
	(539, 2, 'Pedido', 52, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(540, 2, 'Pedido', 52, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(541, 2, 'Pedido', 52, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(542, 1, 'Pedido', 53, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Whole Lotta Red", "discoId": 40, "quantidade": 2, "precoUnitario": 429.00}], "total": 901.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 858.00, "pagamentos": [{"valor": 901.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(543, 2, 'Disco', 40, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000040", "origem": "Pedido 53", "titulo": "Whole Lotta Red", "estoque": 5, "movimento": "BAIXA", "quantidade": 2}'),
	(544, 2, 'Pedido', 53, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(545, 2, 'Pedido', 53, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(546, 2, 'Pedido', 53, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(547, 1, 'Pedido', 54, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Long.Live.A$AP", "discoId": 23, "quantidade": 1, "precoUnitario": 389.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 389.00, "pagamentos": [{"valor": 432.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(548, 2, 'Disco', 23, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000023", "origem": "Pedido 54", "titulo": "Long.Live.A$AP", "estoque": 7, "movimento": "BAIXA", "quantidade": 1}'),
	(549, 2, 'Pedido', 54, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(550, 2, 'Pedido', 54, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(551, 2, 'Pedido', 54, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(552, 1, 'Pedido', 55, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Diamond Life", "discoId": 48, "quantidade": 1, "precoUnitario": 249.00}], "total": 287.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 249.00, "pagamentos": [{"valor": 287.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(586, 2, 'Pedido', 61, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(553, 2, 'Disco', 48, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000048", "origem": "Pedido 55", "titulo": "Diamond Life", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(554, 2, 'Pedido', 55, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(555, 2, 'Pedido', 55, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(556, 2, 'Pedido', 55, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(557, 1, 'Pedido', 56, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "2014 Forest Hills Drive", "discoId": 52, "quantidade": 1, "precoUnitario": 339.00}], "total": 377.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 339.00, "pagamentos": [{"valor": 377.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(558, 2, 'Disco', 52, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000052", "origem": "Pedido 56", "titulo": "2014 Forest Hills Drive", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(559, 2, 'Pedido', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(560, 2, 'Pedido', 56, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(561, 2, 'Pedido', 56, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(562, 1, 'Pedido', 57, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Hardstone Psycho", "discoId": 60, "quantidade": 1, "precoUnitario": 399.00}], "total": 437.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 399.00, "pagamentos": [{"valor": 437.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(563, 2, 'Disco', 60, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000060", "origem": "Pedido 57", "titulo": "Hardstone Psycho", "estoque": 22, "movimento": "BAIXA", "quantidade": 1}'),
	(564, 2, 'Pedido', 57, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(565, 2, 'Pedido', 57, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(566, 2, 'Pedido', 57, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(567, 1, 'Pedido', 58, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Mezmerize", "discoId": 51, "quantidade": 1, "precoUnitario": 239.00}], "total": 272.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 239.00, "pagamentos": [{"valor": 272.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(568, 2, 'Disco', 51, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000051", "origem": "Pedido 58", "titulo": "Mezmerize", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(569, 2, 'Pedido', 58, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(570, 2, 'Pedido', 58, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(571, 2, 'Pedido', 58, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(572, 1, 'Pedido', 59, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Birds In The Trap Sing McKnight", "discoId": 49, "quantidade": 1, "precoUnitario": 369.00}], "total": 402.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 369.00, "pagamentos": [{"valor": 402.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(573, 2, 'Disco', 49, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000049", "origem": "Pedido 59", "titulo": "Birds In The Trap Sing McKnight", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(574, 2, 'Pedido', 59, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(575, 2, 'Pedido', 59, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(576, 2, 'Pedido', 59, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(577, 1, 'Pedido', 60, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Graduation", "discoId": 29, "quantidade": 1, "precoUnitario": 309.00}], "total": 342.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 309.00, "pagamentos": [{"valor": 342.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(578, 2, 'Disco', 29, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000029", "origem": "Pedido 60", "titulo": "Graduation", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(579, 2, 'Pedido', 60, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(580, 2, 'Pedido', 60, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(581, 2, 'Pedido', 60, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(582, 1, 'Pedido', 61, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "So Much Fun", "discoId": 11, "quantidade": 1, "precoUnitario": 319.00}], "total": 362.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 319.00, "pagamentos": [{"valor": 362.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(583, 2, 'Disco', 11, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000011", "origem": "Pedido 61", "titulo": "So Much Fun", "estoque": 10, "movimento": "BAIXA", "quantidade": 1}'),
	(584, 2, 'Pedido', 61, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(585, 2, 'Pedido', 61, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(587, 1, 'Pedido', 62, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Utopia", "discoId": 35, "quantidade": 1, "precoUnitario": 409.00}], "total": 452.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 409.00, "pagamentos": [{"valor": 452.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(588, 2, 'Disco', 35, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000035", "origem": "Pedido 62", "titulo": "Utopia", "estoque": 18, "movimento": "BAIXA", "quantidade": 1}'),
	(589, 2, 'Pedido', 62, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(590, 2, 'Pedido', 62, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(591, 2, 'Pedido', 62, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(592, 1, 'Pedido', 63, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Rodeo", "discoId": 63, "quantidade": 1, "precoUnitario": 379.00}], "total": 407.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 379.00, "pagamentos": [{"valor": 407.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(593, 2, 'Disco', 63, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000063", "origem": "Pedido 63", "titulo": "Rodeo", "estoque": 6, "movimento": "BAIXA", "quantidade": 1}'),
	(594, 2, 'Pedido', 63, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(595, 2, 'Pedido', 63, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(596, 2, 'Pedido', 63, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(597, 1, 'Pedido', 64, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Currents", "discoId": 2, "quantidade": 1, "precoUnitario": 349.00}], "total": 402.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 349.00, "pagamentos": [{"valor": 402.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(598, 2, 'Disco', 2, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000002", "origem": "Pedido 64", "titulo": "Currents", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(599, 2, 'Pedido', 64, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(600, 2, 'Pedido', 64, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(601, 2, 'Pedido', 64, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(602, 1, 'Pedido', 65, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Un Verano Sin Ti", "discoId": 56, "quantidade": 1, "precoUnitario": 399.00}], "total": 427.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 399.00, "pagamentos": [{"valor": 427.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(603, 2, 'Disco', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000056", "origem": "Pedido 65", "titulo": "Un Verano Sin Ti", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(604, 2, 'Pedido', 65, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(605, 2, 'Pedido', 65, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(606, 2, 'Pedido', 65, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(607, 1, 'Pedido', 66, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Un Verano Sin Ti", "discoId": 56, "quantidade": 1, "precoUnitario": 399.00}, {"titulo": "Rita Lee", "discoId": 44, "quantidade": 1, "precoUnitario": 249.00}], "total": 691.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 648.00, "pagamentos": [{"valor": 691.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(608, 2, 'Disco', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000056", "origem": "Pedido 66", "titulo": "Un Verano Sin Ti", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(609, 2, 'Disco', 44, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000044", "origem": "Pedido 66", "titulo": "Rita Lee", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(610, 2, 'Pedido', 66, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(611, 2, 'Pedido', 66, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(612, 2, 'Pedido', 66, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(613, 1, 'Pedido', 67, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Illmatic", "discoId": 8, "quantidade": 1, "precoUnitario": 289.00}], "total": 327.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 289.00, "pagamentos": [{"valor": 327.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(614, 2, 'Disco', 8, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000008", "origem": "Pedido 67", "titulo": "Illmatic", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(615, 2, 'Pedido', 67, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(616, 2, 'Pedido', 67, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(617, 2, 'Pedido', 67, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(649, 2, 'Disco', 32, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000032", "origem": "Pedido 74", "titulo": "God Does Like Ugly", "estoque": 19, "movimento": "BAIXA", "quantidade": 1}'),
	(650, 2, 'Pedido', 74, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(618, 1, 'Pedido', 68, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Blue Hawaii", "discoId": 43, "quantidade": 1, "precoUnitario": 219.00}], "total": 247.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 219.00, "pagamentos": [{"valor": 247.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(619, 2, 'Disco', 43, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000043", "origem": "Pedido 68", "titulo": "Blue Hawaii", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(620, 2, 'Pedido', 68, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(621, 2, 'Pedido', 68, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(622, 2, 'Pedido', 68, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(623, 1, 'Pedido', 69, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "OK Computer", "discoId": 21, "quantidade": 1, "precoUnitario": 339.00}], "total": 372.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 339.00, "pagamentos": [{"valor": 372.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(624, 2, 'Disco', 21, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000021", "origem": "Pedido 69", "titulo": "OK Computer", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(625, 2, 'Pedido', 69, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(626, 2, 'Pedido', 69, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(627, 2, 'Pedido', 69, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(628, 1, 'Pedido', 70, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "So Much Fun", "discoId": 11, "quantidade": 1, "precoUnitario": 319.00}], "total": 352.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 319.00, "pagamentos": [{"valor": 352.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(629, 2, 'Disco', 11, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000011", "origem": "Pedido 70", "titulo": "So Much Fun", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(630, 2, 'Pedido', 70, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(631, 2, 'Pedido', 70, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(632, 2, 'Pedido', 70, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(633, 1, 'Pedido', 71, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "The Miseducation Of Lauryn Hill", "discoId": 4, "quantidade": 2, "precoUnitario": 359.00}], "total": 761.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 718.00, "pagamentos": [{"valor": 761.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(634, 2, 'Disco', 4, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000004", "origem": "Pedido 71", "titulo": "The Miseducation Of Lauryn Hill", "estoque": 9, "movimento": "BAIXA", "quantidade": 2}'),
	(635, 2, 'Pedido', 71, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(636, 2, 'Pedido', 71, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(637, 2, 'Pedido', 71, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(638, 1, 'Pedido', 72, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Thriller", "discoId": 3, "quantidade": 1, "precoUnitario": 229.00}], "total": 282.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 229.00, "pagamentos": [{"valor": 282.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(639, 2, 'Disco', 3, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000003", "origem": "Pedido 72", "titulo": "Thriller", "estoque": 23, "movimento": "BAIXA", "quantidade": 1}'),
	(640, 2, 'Pedido', 72, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(641, 2, 'Pedido', 72, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(642, 2, 'Pedido', 72, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(643, 1, 'Pedido', 73, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Un Verano Sin Ti", "discoId": 56, "quantidade": 1, "precoUnitario": 399.00}], "total": 427.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 399.00, "pagamentos": [{"valor": 427.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(644, 2, 'Disco', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000056", "origem": "Pedido 73", "titulo": "Un Verano Sin Ti", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(645, 2, 'Pedido', 73, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(646, 2, 'Pedido', 73, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(647, 2, 'Pedido', 73, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(648, 1, 'Pedido', 74, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "God Does Like Ugly", "discoId": 32, "quantidade": 1, "precoUnitario": 389.00}], "total": 427.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 389.00, "pagamentos": [{"valor": 427.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(651, 2, 'Pedido', 74, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(652, 2, 'Pedido', 74, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(653, 1, 'Pedido', 75, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "God Does Like Ugly", "discoId": 32, "quantidade": 1, "precoUnitario": 389.00}, {"titulo": "2014 Forest Hills Drive", "discoId": 52, "quantidade": 1, "precoUnitario": 339.00}], "total": 771.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 728.00, "pagamentos": [{"valor": 771.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(654, 2, 'Disco', 32, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000032", "origem": "Pedido 75", "titulo": "God Does Like Ugly", "estoque": 18, "movimento": "BAIXA", "quantidade": 1}'),
	(655, 2, 'Disco', 52, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000052", "origem": "Pedido 75", "titulo": "2014 Forest Hills Drive", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(656, 2, 'Pedido', 75, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(657, 2, 'Pedido', 75, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(658, 2, 'Pedido', 75, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(659, 1, 'Pedido', 76, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Channel Orange", "discoId": 59, "quantidade": 1, "precoUnitario": 419.00}], "total": 452.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 419.00, "pagamentos": [{"valor": 452.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(660, 2, 'Disco', 59, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000059", "origem": "Pedido 76", "titulo": "Channel Orange", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(661, 2, 'Pedido', 76, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(662, 2, 'Pedido', 76, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(663, 2, 'Pedido', 76, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(664, 1, 'Pedido', 77, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Michael", "discoId": 45, "quantidade": 1, "precoUnitario": 319.00}], "total": 362.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 319.00, "pagamentos": [{"valor": 362.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(665, 2, 'Pedido', 77, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(666, 1, 'Pedido', 78, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "The College Dropout", "discoId": 22, "quantidade": 1, "precoUnitario": 389.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 389.00, "pagamentos": [{"valor": 432.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(667, 2, 'Disco', 22, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000022", "origem": "Pedido 78", "titulo": "The College Dropout", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(668, 2, 'Pedido', 78, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(669, 2, 'Pedido', 78, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(670, 2, 'Pedido', 78, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(671, 1, 'Pedido', 79, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "The College Dropout", "discoId": 22, "quantidade": 1, "precoUnitario": 389.00}], "total": 422.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 389.00, "pagamentos": [{"valor": 422.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(672, 2, 'Disco', 22, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000022", "origem": "Pedido 79", "titulo": "The College Dropout", "estoque": 10, "movimento": "BAIXA", "quantidade": 1}'),
	(673, 2, 'Pedido', 79, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(674, 2, 'Pedido', 79, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(675, 2, 'Pedido', 79, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(676, 1, 'Pedido', 80, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Thriller", "discoId": 3, "quantidade": 1, "precoUnitario": 229.00}], "total": 262.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 229.00, "pagamentos": [{"valor": 262.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(677, 2, 'Disco', 3, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000003", "origem": "Pedido 80", "titulo": "Thriller", "estoque": 22, "movimento": "BAIXA", "quantidade": 1}'),
	(678, 2, 'Pedido', 80, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(679, 2, 'Pedido', 80, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(680, 2, 'Pedido', 80, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(681, 1, 'Pedido', 81, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Nevermind", "discoId": 53, "quantidade": 1, "precoUnitario": 289.00}], "total": 327.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 289.00, "pagamentos": [{"valor": 327.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(682, 2, 'Disco', 53, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000053", "origem": "Pedido 81", "titulo": "Nevermind", "estoque": 21, "movimento": "BAIXA", "quantidade": 1}'),
	(683, 2, 'Pedido', 81, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(684, 2, 'Pedido', 81, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(685, 2, 'Pedido', 81, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(686, 1, 'Pedido', 82, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "The Melodic Blue", "discoId": 50, "quantidade": 1, "precoUnitario": 359.00}], "total": 402.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 359.00, "pagamentos": [{"valor": 402.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(687, 2, 'Disco', 50, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000050", "origem": "Pedido 82", "titulo": "The Melodic Blue", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(688, 2, 'Pedido', 82, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(689, 2, 'Pedido', 82, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(690, 2, 'Pedido', 82, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(691, 1, 'Pedido', 83, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Octane", "discoId": 24, "quantidade": 1, "precoUnitario": 329.00}], "total": 367.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 329.00, "pagamentos": [{"valor": 367.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(692, 2, 'Disco', 24, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000024", "origem": "Pedido 83", "titulo": "Octane", "estoque": 25, "movimento": "BAIXA", "quantidade": 1}'),
	(693, 2, 'Pedido', 83, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(694, 2, 'Pedido', 83, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(695, 2, 'Pedido', 83, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(696, 1, 'Pedido', 84, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Blonde", "discoId": 34, "quantidade": 1, "precoUnitario": 459.00}], "total": 502.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 459.00, "pagamentos": [{"valor": 502.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(697, 2, 'Disco', 34, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000034", "origem": "Pedido 84", "titulo": "Blonde", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(698, 2, 'Pedido', 84, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(699, 2, 'Pedido', 84, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(700, 2, 'Pedido', 84, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(701, 1, 'Pedido', 85, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Nada Como Um Dia Após O Outro Dia", "discoId": 12, "quantidade": 1, "precoUnitario": 379.00}], "total": 412.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 379.00, "pagamentos": [{"valor": 412.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(702, 2, 'Disco', 12, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000012", "origem": "Pedido 85", "titulo": "Nada Como Um Dia Após O Outro Dia", "estoque": 18, "movimento": "BAIXA", "quantidade": 1}'),
	(703, 2, 'Pedido', 85, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(704, 2, 'Pedido', 85, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(705, 2, 'Pedido', 85, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(706, 1, 'Pedido', 86, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Currents", "discoId": 2, "quantidade": 1, "precoUnitario": 349.00}], "total": 402.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 349.00, "pagamentos": [{"valor": 402.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(707, 2, 'Disco', 2, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000002", "origem": "Pedido 86", "titulo": "Currents", "estoque": 10, "movimento": "BAIXA", "quantidade": 1}'),
	(708, 2, 'Pedido', 86, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(709, 2, 'Pedido', 86, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(710, 2, 'Pedido', 86, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(711, 1, 'Pedido', 87, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Blue Hawaii", "discoId": 43, "quantidade": 1, "precoUnitario": 219.00}], "total": 247.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 219.00, "pagamentos": [{"valor": 247.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(712, 2, 'Disco', 43, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000043", "origem": "Pedido 87", "titulo": "Blue Hawaii", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(713, 2, 'Pedido', 87, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(714, 2, 'Pedido', 87, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(715, 2, 'Pedido', 87, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(716, 1, 'Pedido', 88, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Long.Live.A$AP", "discoId": 23, "quantidade": 1, "precoUnitario": 389.00}], "total": 417.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 389.00, "pagamentos": [{"valor": 417.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(717, 2, 'Disco', 23, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000023", "origem": "Pedido 88", "titulo": "Long.Live.A$AP", "estoque": 6, "movimento": "BAIXA", "quantidade": 1}'),
	(718, 2, 'Pedido', 88, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(719, 2, 'Pedido', 88, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(720, 2, 'Pedido', 88, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(721, 1, 'Pedido', 89, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Birds In The Trap Sing McKnight", "discoId": 49, "quantidade": 1, "precoUnitario": 369.00}, {"titulo": "Blue Hawaii", "discoId": 43, "quantidade": 1, "precoUnitario": 219.00}], "total": 626.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 588.00, "pagamentos": [{"valor": 626.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(722, 2, 'Disco', 49, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000049", "origem": "Pedido 89", "titulo": "Birds In The Trap Sing McKnight", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(723, 2, 'Disco', 43, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000043", "origem": "Pedido 89", "titulo": "Blue Hawaii", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(724, 2, 'Pedido', 89, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(725, 2, 'Pedido', 89, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(726, 2, 'Pedido', 89, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(727, 1, 'Pedido', 90, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Nada Como Um Dia Após O Outro Dia", "discoId": 12, "quantidade": 1, "precoUnitario": 379.00}], "total": 422.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 379.00, "pagamentos": [{"valor": 422.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(728, 2, 'Disco', 12, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000012", "origem": "Pedido 90", "titulo": "Nada Como Um Dia Após O Outro Dia", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(729, 2, 'Pedido', 90, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(730, 2, 'Pedido', 90, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(731, 2, 'Pedido', 90, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(732, 1, 'Pedido', 91, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "AM", "discoId": 25, "quantidade": 2, "precoUnitario": 279.00}], "total": 586.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 558.00, "pagamentos": [{"valor": 586.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(733, 2, 'Disco', 25, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000025", "origem": "Pedido 91", "titulo": "AM", "estoque": 15, "movimento": "BAIXA", "quantidade": 2}'),
	(734, 2, 'Pedido', 91, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(735, 2, 'Pedido', 91, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(736, 2, 'Pedido', 91, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(737, 1, 'Pedido', 92, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 46.00, "itens": [{"titulo": "Let God Sort Em Out", "discoId": 20, "quantidade": 1, "precoUnitario": 299.00}, {"titulo": "Channel Orange", "discoId": 59, "quantidade": 2, "precoUnitario": 419.00}], "total": 1183.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 1137.00, "pagamentos": [{"valor": 1183.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(738, 2, 'Disco', 20, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000020", "origem": "Pedido 92", "titulo": "Let God Sort Em Out", "estoque": 19, "movimento": "BAIXA", "quantidade": 1}'),
	(739, 2, 'Disco', 59, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000059", "origem": "Pedido 92", "titulo": "Channel Orange", "estoque": 6, "movimento": "BAIXA", "quantidade": 2}'),
	(740, 2, 'Pedido', 92, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(741, 2, 'Pedido', 92, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(742, 2, 'Pedido', 92, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(743, 1, 'Pedido', 93, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Pet Sounds", "discoId": 13, "quantidade": 2, "precoUnitario": 289.00}], "total": 606.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 578.00, "pagamentos": [{"valor": 606.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(744, 2, 'Disco', 13, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000013", "origem": "Pedido 93", "titulo": "Pet Sounds", "estoque": 12, "movimento": "BAIXA", "quantidade": 2}'),
	(745, 2, 'Pedido', 93, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(746, 2, 'Pedido', 93, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(747, 2, 'Pedido', 93, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(748, 1, 'Pedido', 94, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Back To Black", "discoId": 65, "quantidade": 1, "precoUnitario": 279.00}], "total": 322.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 279.00, "pagamentos": [{"valor": 322.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(749, 2, 'Disco', 65, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000065", "origem": "Pedido 94", "titulo": "Back To Black", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(750, 2, 'Pedido', 94, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(751, 2, 'Pedido', 94, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(752, 2, 'Pedido', 94, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(753, 1, 'Pedido', 95, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "The Dark Side Of The Moon", "discoId": 5, "quantidade": 1, "precoUnitario": 299.00}], "total": 352.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 299.00, "pagamentos": [{"valor": 352.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(754, 2, 'Disco', 5, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000005", "origem": "Pedido 95", "titulo": "The Dark Side Of The Moon", "estoque": 19, "movimento": "BAIXA", "quantidade": 1}'),
	(755, 2, 'Pedido', 95, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(756, 2, 'Pedido', 95, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(757, 2, 'Pedido', 95, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(758, 1, 'Pedido', 96, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Octane", "discoId": 24, "quantidade": 2, "precoUnitario": 329.00}], "total": 691.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 658.00, "pagamentos": [{"valor": 691.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(759, 2, 'Disco', 24, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000024", "origem": "Pedido 96", "titulo": "Octane", "estoque": 23, "movimento": "BAIXA", "quantidade": 2}'),
	(760, 2, 'Pedido', 96, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(761, 2, 'Pedido', 96, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(762, 2, 'Pedido', 96, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(763, 1, 'Pedido', 97, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "África Brasil", "discoId": 26, "quantidade": 1, "precoUnitario": 269.00}], "total": 302.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 269.00, "pagamentos": [{"valor": 302.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(764, 2, 'Disco', 26, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000026", "origem": "Pedido 97", "titulo": "África Brasil", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(765, 2, 'Pedido', 97, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(766, 2, 'Pedido', 97, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(767, 2, 'Pedido', 97, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(768, 1, 'Pedido', 98, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "God Does Like Ugly", "discoId": 32, "quantidade": 1, "precoUnitario": 389.00}], "total": 422.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 389.00, "pagamentos": [{"valor": 422.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(769, 2, 'Disco', 32, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000032", "origem": "Pedido 98", "titulo": "God Does Like Ugly", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(770, 2, 'Pedido', 98, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(771, 2, 'Pedido', 98, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(772, 2, 'Pedido', 98, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(773, 1, 'Pedido', 99, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Is This It", "discoId": 46, "quantidade": 1, "precoUnitario": 269.00}], "total": 312.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 269.00, "pagamentos": [{"valor": 312.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(774, 2, 'Disco', 46, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000046", "origem": "Pedido 99", "titulo": "Is This It", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(775, 2, 'Pedido', 99, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(776, 2, 'Pedido', 99, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(777, 2, 'Pedido', 99, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(809, 2, 'Disco', 6, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000006", "origem": "Pedido 106", "titulo": "To Pimp A Butterfly", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(778, 1, 'Pedido', 100, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Stankonia", "discoId": 68, "quantidade": 1, "precoUnitario": 369.00}], "total": 397.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 369.00, "pagamentos": [{"valor": 397.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(779, 2, 'Disco', 68, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000068", "origem": "Pedido 100", "titulo": "Stankonia", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(780, 2, 'Pedido', 100, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(781, 2, 'Pedido', 100, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(782, 2, 'Pedido', 100, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(783, 1, 'Pedido', 101, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Good Kid, M.A.A.D City (Deluxe Edition)", "discoId": 10, "quantidade": 1, "precoUnitario": 419.00}], "total": 452.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 419.00, "pagamentos": [{"valor": 452.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(784, 2, 'Disco', 10, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000010", "origem": "Pedido 101", "titulo": "Good Kid, M.A.A.D City (Deluxe Edition)", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(785, 2, 'Pedido', 101, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(786, 2, 'Pedido', 101, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(787, 2, 'Pedido', 101, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(788, 1, 'Pedido', 102, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "To Pimp A Butterfly", "discoId": 6, "quantidade": 1, "precoUnitario": 369.00}], "total": 402.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 369.00, "pagamentos": [{"valor": 402.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(789, 2, 'Disco', 6, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000006", "origem": "Pedido 102", "titulo": "To Pimp A Butterfly", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(790, 2, 'Pedido', 102, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(791, 2, 'Pedido', 102, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(792, 2, 'Pedido', 102, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(793, 1, 'Pedido', 103, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Nevermind", "discoId": 53, "quantidade": 2, "precoUnitario": 289.00}], "total": 621.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 578.00, "pagamentos": [{"valor": 621.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(794, 2, 'Disco', 53, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000053", "origem": "Pedido 103", "titulo": "Nevermind", "estoque": 19, "movimento": "BAIXA", "quantidade": 2}'),
	(795, 2, 'Pedido', 103, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(796, 2, 'Pedido', 103, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(797, 2, 'Pedido', 103, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(798, 1, 'Pedido', 104, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Graduation", "discoId": 29, "quantidade": 2, "precoUnitario": 309.00}], "total": 671.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 618.00, "pagamentos": [{"valor": 671.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(799, 2, 'Disco', 29, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000029", "origem": "Pedido 104", "titulo": "Graduation", "estoque": 7, "movimento": "BAIXA", "quantidade": 2}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(800, 2, 'Pedido', 104, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(801, 2, 'Pedido', 104, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(802, 2, 'Pedido', 104, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(803, 1, 'Pedido', 105, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Let God Sort Em Out", "discoId": 20, "quantidade": 1, "precoUnitario": 299.00}], "total": 342.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 299.00, "pagamentos": [{"valor": 342.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(804, 2, 'Disco', 20, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000020", "origem": "Pedido 105", "titulo": "Let God Sort Em Out", "estoque": 18, "movimento": "BAIXA", "quantidade": 1}'),
	(805, 2, 'Pedido', 105, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(806, 2, 'Pedido', 105, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(807, 2, 'Pedido', 105, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(808, 1, 'Pedido', 106, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "To Pimp A Butterfly", "discoId": 6, "quantidade": 1, "precoUnitario": 369.00}], "total": 407.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 369.00, "pagamentos": [{"valor": 407.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(810, 2, 'Pedido', 106, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(811, 2, 'Pedido', 106, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(812, 2, 'Pedido', 106, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(813, 1, 'Pedido', 107, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Debí Tirar Más Fotos", "discoId": 9, "quantidade": 1, "precoUnitario": 389.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 389.00, "pagamentos": [{"valor": 432.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(814, 2, 'Disco', 9, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000009", "origem": "Pedido 107", "titulo": "Debí Tirar Más Fotos", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(815, 2, 'Pedido', 107, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(816, 2, 'Pedido', 107, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(817, 2, 'Pedido', 107, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(818, 1, 'Pedido', 108, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Nada Como Um Dia Após O Outro Dia", "discoId": 12, "quantidade": 1, "precoUnitario": 379.00}], "total": 407.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 379.00, "pagamentos": [{"valor": 407.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(819, 2, 'Disco', 12, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000012", "origem": "Pedido 108", "titulo": "Nada Como Um Dia Após O Outro Dia", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(820, 2, 'Pedido', 108, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(821, 2, 'Pedido', 108, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(822, 2, 'Pedido', 108, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(823, 1, 'Pedido', 109, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Thriller", "discoId": 3, "quantidade": 1, "precoUnitario": 229.00}], "total": 267.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 229.00, "pagamentos": [{"valor": 267.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(824, 2, 'Disco', 3, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000003", "origem": "Pedido 109", "titulo": "Thriller", "estoque": 21, "movimento": "BAIXA", "quantidade": 1}'),
	(825, 2, 'Pedido', 109, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(826, 2, 'Pedido', 109, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(827, 2, 'Pedido', 109, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(828, 1, 'Pedido', 110, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Are You Experienced", "discoId": 62, "quantidade": 1, "precoUnitario": 289.00}], "total": 322.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 289.00, "pagamentos": [{"valor": 322.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(829, 2, 'Disco', 62, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000062", "origem": "Pedido 110", "titulo": "Are You Experienced", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(830, 2, 'Pedido', 110, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(831, 2, 'Pedido', 110, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(832, 2, 'Pedido', 110, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(833, 1, 'Pedido', 111, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Rita Lee", "discoId": 44, "quantidade": 1, "precoUnitario": 249.00}, {"titulo": "Favourite Worst Nightmare", "discoId": 33, "quantidade": 1, "precoUnitario": 269.00}], "total": 551.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 518.00, "pagamentos": [{"valor": 551.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(834, 2, 'Disco', 44, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000044", "origem": "Pedido 111", "titulo": "Rita Lee", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(835, 2, 'Disco', 33, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000033", "origem": "Pedido 111", "titulo": "Favourite Worst Nightmare", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(836, 2, 'Pedido', 111, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(837, 2, 'Pedido', 111, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(838, 2, 'Pedido', 111, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(839, 1, 'Pedido', 112, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "It Takes A Nation Of Millions To Hold Us Back", "discoId": 15, "quantidade": 1, "precoUnitario": 339.00}], "total": 377.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 339.00, "pagamentos": [{"valor": 377.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(840, 2, 'Pedido', 112, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(904, 2, 'Pedido', 125, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(841, 1, 'Pedido', 113, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Diamond Life", "discoId": 48, "quantidade": 1, "precoUnitario": 249.00}], "total": 287.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 249.00, "pagamentos": [{"valor": 287.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(842, 2, 'Disco', 48, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000048", "origem": "Pedido 113", "titulo": "Diamond Life", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(843, 2, 'Pedido', 113, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(844, 2, 'Pedido', 113, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(845, 2, 'Pedido', 113, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(846, 1, 'Pedido', 114, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "God Does Like Ugly", "discoId": 32, "quantidade": 1, "precoUnitario": 389.00}, {"titulo": "The Slow Rush", "discoId": 30, "quantidade": 1, "precoUnitario": 369.00}], "total": 791.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 758.00, "pagamentos": [{"valor": 791.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(847, 2, 'Disco', 32, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000032", "origem": "Pedido 114", "titulo": "God Does Like Ugly", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(848, 2, 'Disco', 30, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000030", "origem": "Pedido 114", "titulo": "The Slow Rush", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(849, 2, 'Pedido', 114, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(850, 2, 'Pedido', 114, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(851, 2, 'Pedido', 114, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(852, 1, 'Pedido', 115, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Let God Sort Em Out", "discoId": 20, "quantidade": 1, "precoUnitario": 299.00}], "total": 352.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 299.00, "pagamentos": [{"valor": 352.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(853, 2, 'Disco', 20, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000020", "origem": "Pedido 115", "titulo": "Let God Sort Em Out", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(854, 2, 'Pedido', 115, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(855, 2, 'Pedido', 115, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(856, 2, 'Pedido', 115, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(857, 1, 'Pedido', 116, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Let God Sort Em Out", "discoId": 20, "quantidade": 1, "precoUnitario": 299.00}], "total": 332.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 299.00, "pagamentos": [{"valor": 332.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(858, 2, 'Disco', 20, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000020", "origem": "Pedido 116", "titulo": "Let God Sort Em Out", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(859, 2, 'Pedido', 116, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(860, 2, 'Pedido', 116, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(861, 2, 'Pedido', 116, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(862, 1, 'Pedido', 117, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Thriller", "discoId": 3, "quantidade": 1, "precoUnitario": 229.00}], "total": 272.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 229.00, "pagamentos": [{"valor": 272.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(863, 2, 'Disco', 3, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000003", "origem": "Pedido 117", "titulo": "Thriller", "estoque": 20, "movimento": "BAIXA", "quantidade": 1}'),
	(864, 2, 'Pedido', 117, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(865, 2, 'Pedido', 117, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(866, 2, 'Pedido', 117, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(867, 1, 'Pedido', 118, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Metallica", "discoId": 37, "quantidade": 1, "precoUnitario": 329.00}], "total": 372.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 329.00, "pagamentos": [{"valor": 372.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(868, 2, 'Disco', 37, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000037", "origem": "Pedido 118", "titulo": "Metallica", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(869, 2, 'Pedido', 118, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(870, 2, 'Pedido', 118, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(871, 2, 'Pedido', 118, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(905, 2, 'Pedido', 125, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(906, 2, 'Pedido', 125, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(872, 1, 'Pedido', 119, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Nevermind", "discoId": 53, "quantidade": 2, "precoUnitario": 289.00}], "total": 606.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 578.00, "pagamentos": [{"valor": 606.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(873, 2, 'Disco', 53, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000053", "origem": "Pedido 119", "titulo": "Nevermind", "estoque": 17, "movimento": "BAIXA", "quantidade": 2}'),
	(874, 2, 'Pedido', 119, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(875, 2, 'Pedido', 119, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(876, 2, 'Pedido', 119, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(877, 1, 'Pedido', 120, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Purple Rain", "discoId": 54, "quantidade": 2, "precoUnitario": 289.00}], "total": 606.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 578.00, "pagamentos": [{"valor": 606.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(878, 2, 'Disco', 54, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000054", "origem": "Pedido 120", "titulo": "Purple Rain", "estoque": 12, "movimento": "BAIXA", "quantidade": 2}'),
	(879, 2, 'Pedido', 120, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(880, 2, 'Pedido', 120, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(881, 2, 'Pedido', 120, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(882, 1, 'Pedido', 121, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Octane", "discoId": 24, "quantidade": 1, "precoUnitario": 329.00}], "total": 372.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 329.00, "pagamentos": [{"valor": 372.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(883, 2, 'Disco', 24, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000024", "origem": "Pedido 121", "titulo": "Octane", "estoque": 22, "movimento": "BAIXA", "quantidade": 1}'),
	(884, 2, 'Pedido', 121, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(885, 2, 'Pedido', 121, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(886, 2, 'Pedido', 121, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(887, 1, 'Pedido', 122, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Currents", "discoId": 2, "quantidade": 1, "precoUnitario": 349.00}], "total": 387.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 349.00, "pagamentos": [{"valor": 387.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(888, 2, 'Disco', 2, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000002", "origem": "Pedido 122", "titulo": "Currents", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(889, 2, 'Pedido', 122, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(890, 2, 'Pedido', 122, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(891, 2, 'Pedido', 122, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(892, 1, 'Pedido', 123, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Are You Experienced", "discoId": 62, "quantidade": 1, "precoUnitario": 289.00}], "total": 317.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 289.00, "pagamentos": [{"valor": 317.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(893, 2, 'Disco', 62, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000062", "origem": "Pedido 123", "titulo": "Are You Experienced", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(894, 2, 'Pedido', 123, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(895, 2, 'Pedido', 123, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(896, 2, 'Pedido', 123, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(897, 1, 'Pedido', 124, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Astroworld", "discoId": 1, "quantidade": 1, "precoUnitario": 389.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 389.00, "pagamentos": [{"valor": 432.00, "bandeira": "Visa", "finalNumero": "2391"}]}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(898, 2, 'Disco', 1, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000001", "origem": "Pedido 124", "titulo": "Astroworld", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(899, 2, 'Pedido', 124, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(900, 2, 'Pedido', 124, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(901, 2, 'Pedido', 124, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(902, 1, 'Pedido', 125, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Utopia", "discoId": 35, "quantidade": 1, "precoUnitario": 409.00}], "total": 437.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 409.00, "pagamentos": [{"valor": 437.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(903, 2, 'Disco', 35, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000035", "origem": "Pedido 125", "titulo": "Utopia", "estoque": 17, "movimento": "BAIXA", "quantidade": 1}'),
	(907, 1, 'Pedido', 126, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "The Miseducation Of Lauryn Hill", "discoId": 4, "quantidade": 2, "precoUnitario": 359.00}], "total": 751.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 718.00, "pagamentos": [{"valor": 751.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(908, 2, 'Disco', 4, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000004", "origem": "Pedido 126", "titulo": "The Miseducation Of Lauryn Hill", "estoque": 7, "movimento": "BAIXA", "quantidade": 2}'),
	(909, 2, 'Pedido', 126, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(910, 2, 'Pedido', 126, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(911, 2, 'Pedido', 126, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(912, 1, 'Pedido', 127, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "What A Time To Be Alive", "discoId": 55, "quantidade": 1, "precoUnitario": 369.00}], "total": 422.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 369.00, "pagamentos": [{"valor": 422.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(913, 2, 'Disco', 55, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000055", "origem": "Pedido 127", "titulo": "What A Time To Be Alive", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(914, 2, 'Pedido', 127, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(915, 2, 'Pedido', 127, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(916, 2, 'Pedido', 127, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(917, 1, 'Pedido', 128, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Let God Sort Em Out", "discoId": 20, "quantidade": 1, "precoUnitario": 299.00}], "total": 342.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 299.00, "pagamentos": [{"valor": 342.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(918, 2, 'Disco', 20, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000020", "origem": "Pedido 128", "titulo": "Let God Sort Em Out", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(919, 2, 'Pedido', 128, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(920, 2, 'Pedido', 128, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(921, 2, 'Pedido', 128, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(922, 1, 'Pedido', 129, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Debí Tirar Más Fotos", "discoId": 9, "quantidade": 1, "precoUnitario": 389.00}], "total": 422.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 389.00, "pagamentos": [{"valor": 422.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(923, 2, 'Disco', 9, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000009", "origem": "Pedido 129", "titulo": "Debí Tirar Más Fotos", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(924, 2, 'Pedido', 129, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(925, 2, 'Pedido', 129, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(926, 2, 'Pedido', 129, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(927, 1, 'Pedido', 130, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Random Access Memories", "discoId": 16, "quantidade": 1, "precoUnitario": 429.00}], "total": 472.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 429.00, "pagamentos": [{"valor": 472.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(928, 2, 'Disco', 16, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000016", "origem": "Pedido 130", "titulo": "Random Access Memories", "estoque": 6, "movimento": "BAIXA", "quantidade": 1}'),
	(929, 2, 'Pedido', 130, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(930, 2, 'Pedido', 130, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(931, 2, 'Pedido', 130, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(932, 1, 'Pedido', 131, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Are You Experienced", "discoId": 62, "quantidade": 1, "precoUnitario": 289.00}], "total": 322.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 289.00, "pagamentos": [{"valor": 322.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(933, 2, 'Disco', 62, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000062", "origem": "Pedido 131", "titulo": "Are You Experienced", "estoque": 7, "movimento": "BAIXA", "quantidade": 1}'),
	(934, 2, 'Pedido', 131, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(935, 2, 'Pedido', 131, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(936, 2, 'Pedido', 131, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(966, 2, 'Disco', 33, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000033", "origem": "Pedido 137", "titulo": "Favourite Worst Nightmare", "estoque": 10, "movimento": "BAIXA", "quantidade": 2}'),
	(967, 2, 'Pedido', 137, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(937, 1, 'Pedido', 132, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Hardstone Psycho", "discoId": 60, "quantidade": 1, "precoUnitario": 399.00}, {"titulo": "Good Kid, M.A.A.D City (Deluxe Edition)", "discoId": 10, "quantidade": 1, "precoUnitario": 419.00}], "total": 856.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 818.00, "pagamentos": [{"valor": 856.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(938, 2, 'Disco', 60, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000060", "origem": "Pedido 132", "titulo": "Hardstone Psycho", "estoque": 21, "movimento": "BAIXA", "quantidade": 1}'),
	(939, 2, 'Disco', 10, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000010", "origem": "Pedido 132", "titulo": "Good Kid, M.A.A.D City (Deluxe Edition)", "estoque": 10, "movimento": "BAIXA", "quantidade": 1}'),
	(940, 2, 'Pedido', 132, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(941, 2, 'Pedido', 132, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(942, 2, 'Pedido', 132, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(943, 1, 'Pedido', 133, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Currents", "discoId": 2, "quantidade": 1, "precoUnitario": 349.00}], "total": 392.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 349.00, "pagamentos": [{"valor": 392.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(944, 2, 'Disco', 2, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000002", "origem": "Pedido 133", "titulo": "Currents", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(945, 2, 'Pedido', 133, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(946, 2, 'Pedido', 133, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(947, 2, 'Pedido', 133, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(948, 1, 'Pedido', 134, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Are You Experienced", "discoId": 62, "quantidade": 1, "precoUnitario": 289.00}], "total": 322.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 289.00, "pagamentos": [{"valor": 322.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(949, 2, 'Disco', 62, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000062", "origem": "Pedido 134", "titulo": "Are You Experienced", "estoque": 6, "movimento": "BAIXA", "quantidade": 1}'),
	(950, 2, 'Pedido', 134, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(951, 2, 'Pedido', 134, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(952, 2, 'Pedido', 134, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(953, 1, 'Pedido', 135, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Metallica", "discoId": 37, "quantidade": 1, "precoUnitario": 329.00}, {"titulo": "Diamond Life", "discoId": 48, "quantidade": 2, "precoUnitario": 249.00}], "total": 860.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 827.00, "pagamentos": [{"valor": 860.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(954, 2, 'Disco', 37, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000037", "origem": "Pedido 135", "titulo": "Metallica", "estoque": 16, "movimento": "BAIXA", "quantidade": 1}'),
	(955, 2, 'Disco', 48, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000048", "origem": "Pedido 135", "titulo": "Diamond Life", "estoque": 9, "movimento": "BAIXA", "quantidade": 2}'),
	(956, 2, 'Pedido', 135, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(957, 2, 'Pedido', 135, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(958, 2, 'Pedido', 135, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(959, 1, 'Pedido', 136, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "2014 Forest Hills Drive", "discoId": 52, "quantidade": 1, "precoUnitario": 339.00}, {"titulo": "Back To Black", "discoId": 65, "quantidade": 1, "precoUnitario": 279.00}], "total": 661.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 618.00, "pagamentos": [{"valor": 661.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(960, 2, 'Disco', 52, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000052", "origem": "Pedido 136", "titulo": "2014 Forest Hills Drive", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(961, 2, 'Disco', 65, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000065", "origem": "Pedido 136", "titulo": "Back To Black", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(962, 2, 'Pedido', 136, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(963, 2, 'Pedido', 136, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(964, 2, 'Pedido', 136, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(965, 1, 'Pedido', 137, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Favourite Worst Nightmare", "discoId": 33, "quantidade": 2, "precoUnitario": 269.00}], "total": 566.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 538.00, "pagamentos": [{"valor": 566.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(968, 2, 'Pedido', 137, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(969, 2, 'Pedido', 137, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(970, 1, 'Pedido', 138, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Debí Tirar Más Fotos", "discoId": 9, "quantidade": 1, "precoUnitario": 389.00}], "total": 422.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 389.00, "pagamentos": [{"valor": 422.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(971, 2, 'Disco', 9, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000009", "origem": "Pedido 138", "titulo": "Debí Tirar Más Fotos", "estoque": 14, "movimento": "BAIXA", "quantidade": 1}'),
	(972, 2, 'Pedido', 138, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(973, 2, 'Pedido', 138, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(974, 2, 'Pedido', 138, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(975, 1, 'Pedido', 139, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Discovery", "discoId": 39, "quantidade": 1, "precoUnitario": 409.00}, {"titulo": "The College Dropout", "discoId": 22, "quantidade": 1, "precoUnitario": 389.00}], "total": 836.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 798.00, "pagamentos": [{"valor": 836.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(976, 2, 'Disco', 39, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000039", "origem": "Pedido 139", "titulo": "Discovery", "estoque": 10, "movimento": "BAIXA", "quantidade": 1}'),
	(977, 2, 'Disco', 22, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000022", "origem": "Pedido 139", "titulo": "The College Dropout", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(978, 2, 'Pedido', 139, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(979, 2, 'Pedido', 139, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(980, 2, 'Pedido', 139, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(981, 1, 'Pedido', 140, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Nevermind", "discoId": 53, "quantidade": 2, "precoUnitario": 289.00}], "total": 631.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 578.00, "pagamentos": [{"valor": 631.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(982, 2, 'Pedido', 140, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(983, 1, 'Pedido', 141, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Songs In The Key Of Life", "discoId": 18, "quantidade": 1, "precoUnitario": 379.00}, {"titulo": "Damn", "discoId": 28, "quantidade": 1, "precoUnitario": 339.00}], "total": 761.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 718.00, "pagamentos": [{"valor": 761.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(984, 2, 'Disco', 18, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000018", "origem": "Pedido 141", "titulo": "Songs In The Key Of Life", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(985, 2, 'Disco', 28, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000028", "origem": "Pedido 141", "titulo": "Damn", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(986, 2, 'Pedido', 141, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(987, 2, 'Pedido', 141, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(988, 2, 'Pedido', 141, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(989, 1, 'Pedido', 142, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Pet Sounds", "discoId": 13, "quantidade": 1, "precoUnitario": 289.00}], "total": 317.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 289.00, "pagamentos": [{"valor": 317.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(990, 2, 'Disco', 13, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000013", "origem": "Pedido 142", "titulo": "Pet Sounds", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(991, 2, 'Pedido', 142, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(992, 2, 'Pedido', 142, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(993, 2, 'Pedido', 142, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(994, 1, 'Pedido', 143, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Birds In The Trap Sing McKnight", "discoId": 49, "quantidade": 1, "precoUnitario": 369.00}], "total": 407.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 369.00, "pagamentos": [{"valor": 407.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(995, 2, 'Disco', 49, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000049", "origem": "Pedido 143", "titulo": "Birds In The Trap Sing McKnight", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(996, 2, 'Pedido', 143, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(997, 2, 'Pedido', 143, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(998, 2, 'Pedido', 143, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1030, 2, 'Pedido', 149, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(999, 1, 'Pedido', 144, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Damn", "discoId": 28, "quantidade": 1, "precoUnitario": 339.00}], "total": 372.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 339.00, "pagamentos": [{"valor": 372.00, "bandeira": "Visa", "finalNumero": "2832"}]}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(1000, 2, 'Disco', 28, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000028", "origem": "Pedido 144", "titulo": "Damn", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(1001, 2, 'Pedido', 144, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1002, 2, 'Pedido', 144, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1003, 2, 'Pedido', 144, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1004, 1, 'Pedido', 145, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Man On The Moon: The End Of Day", "discoId": 7, "quantidade": 1, "precoUnitario": 389.00}], "total": 417.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 389.00, "pagamentos": [{"valor": 417.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(1005, 2, 'Disco', 7, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000007", "origem": "Pedido 145", "titulo": "Man On The Moon: The End Of Day", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(1006, 2, 'Pedido', 145, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1007, 2, 'Pedido', 145, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1008, 2, 'Pedido', 145, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1009, 1, 'Pedido', 146, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Blue Hawaii", "discoId": 43, "quantidade": 1, "precoUnitario": 219.00}, {"titulo": "Debí Tirar Más Fotos", "discoId": 9, "quantidade": 1, "precoUnitario": 389.00}], "total": 646.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 608.00, "pagamentos": [{"valor": 646.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(1010, 2, 'Disco', 43, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000043", "origem": "Pedido 146", "titulo": "Blue Hawaii", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(1011, 2, 'Disco', 9, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000009", "origem": "Pedido 146", "titulo": "Debí Tirar Más Fotos", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(1012, 2, 'Pedido', 146, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1013, 2, 'Pedido', 146, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1014, 2, 'Pedido', 146, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1015, 1, 'Pedido', 147, 'marcelo.vieira@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Michael", "discoId": 45, "quantidade": 2, "precoUnitario": 319.00}], "total": 676.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua T-55, 230 — Goiânia/GO", "subtotal": 638.00, "pagamentos": [{"valor": 676.00, "bandeira": "Hipercard", "finalNumero": "6634"}]}'),
	(1016, 2, 'Disco', 45, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000045", "origem": "Pedido 147", "titulo": "Michael", "estoque": 10, "movimento": "BAIXA", "quantidade": 2}'),
	(1017, 2, 'Pedido', 147, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1018, 2, 'Pedido', 147, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1019, 2, 'Pedido', 147, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1020, 1, 'Pedido', 148, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "África Brasil", "discoId": 26, "quantidade": 1, "precoUnitario": 269.00}], "total": 312.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 269.00, "pagamentos": [{"valor": 312.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(1021, 2, 'Disco', 26, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000026", "origem": "Pedido 148", "titulo": "África Brasil", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(1022, 2, 'Pedido', 148, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1023, 2, 'Pedido', 148, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1024, 2, 'Pedido', 148, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1025, 1, 'Pedido', 149, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Love Sick", "discoId": 66, "quantidade": 1, "precoUnitario": 349.00}, {"titulo": "Hardstone Psycho", "discoId": 60, "quantidade": 1, "precoUnitario": 399.00}], "total": 776.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 748.00, "pagamentos": [{"valor": 776.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(1026, 2, 'Disco', 66, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000066", "origem": "Pedido 149", "titulo": "Love Sick", "estoque": 9, "movimento": "BAIXA", "quantidade": 1}'),
	(1027, 2, 'Disco', 60, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000060", "origem": "Pedido 149", "titulo": "Hardstone Psycho", "estoque": 20, "movimento": "BAIXA", "quantidade": 1}'),
	(1028, 2, 'Pedido', 149, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1029, 2, 'Pedido', 149, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1031, 1, 'Pedido', 150, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Purple Rain", "discoId": 54, "quantidade": 1, "precoUnitario": 289.00}], "total": 342.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 289.00, "pagamentos": [{"valor": 342.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(1032, 2, 'Pedido', 150, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1033, 1, 'Pedido', 151, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Debí Tirar Más Fotos", "discoId": 9, "quantidade": 2, "precoUnitario": 389.00}], "total": 821.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 778.00, "pagamentos": [{"valor": 821.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(1034, 2, 'Disco', 9, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000009", "origem": "Pedido 151", "titulo": "Debí Tirar Más Fotos", "estoque": 11, "movimento": "BAIXA", "quantidade": 2}'),
	(1035, 2, 'Pedido', 151, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1036, 2, 'Pedido', 151, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1037, 2, 'Pedido', 151, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1038, 1, 'Pedido', 152, 'gabriela.moura@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Diamond Life", "discoId": 48, "quantidade": 1, "precoUnitario": 249.00}], "total": 292.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Boa Viagem, 3200 — Recife/PE", "subtotal": 249.00, "pagamentos": [{"valor": 292.00, "bandeira": "Mastercard", "finalNumero": "9961"}]}'),
	(1039, 2, 'Disco', 48, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000048", "origem": "Pedido 152", "titulo": "Diamond Life", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(1040, 2, 'Pedido', 152, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1041, 2, 'Pedido', 152, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1042, 2, 'Pedido', 152, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1043, 1, 'Pedido', 153, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Metallica", "discoId": 37, "quantidade": 1, "precoUnitario": 329.00}], "total": 362.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 329.00, "pagamentos": [{"valor": 362.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(1044, 2, 'Pedido', 153, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1045, 1, 'Pedido', 154, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Diamond Life", "discoId": 48, "quantidade": 1, "precoUnitario": 249.00}], "total": 282.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 249.00, "pagamentos": [{"valor": 282.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(1046, 2, 'Disco', 48, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000048", "origem": "Pedido 154", "titulo": "Diamond Life", "estoque": 7, "movimento": "BAIXA", "quantidade": 1}'),
	(1047, 2, 'Pedido', 154, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1048, 2, 'Pedido', 154, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1049, 2, 'Pedido', 154, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1050, 1, 'Pedido', 155, 'joao.martins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 53.00, "itens": [{"titulo": "Mezmerize", "discoId": 51, "quantidade": 1, "precoUnitario": 239.00}, {"titulo": "Birds In The Trap Sing McKnight", "discoId": 49, "quantidade": 1, "precoUnitario": 369.00}], "total": 661.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Djalma Batista, 1661 — Manaus/AM", "subtotal": 608.00, "pagamentos": [{"valor": 661.00, "bandeira": "American Express", "finalNumero": "8431"}]}'),
	(1051, 2, 'Disco', 51, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000051", "origem": "Pedido 155", "titulo": "Mezmerize", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(1052, 2, 'Disco', 49, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000049", "origem": "Pedido 155", "titulo": "Birds In The Trap Sing McKnight", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(1053, 2, 'Pedido', 155, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1054, 2, 'Pedido', 155, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1055, 2, 'Pedido', 155, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1056, 1, 'Pedido', 156, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "África Brasil", "discoId": 26, "quantidade": 1, "precoUnitario": 269.00}, {"titulo": "Rita Lee", "discoId": 44, "quantidade": 1, "precoUnitario": 249.00}], "total": 546.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 518.00, "pagamentos": [{"valor": 546.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(1057, 2, 'Disco', 26, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000026", "origem": "Pedido 156", "titulo": "África Brasil", "estoque": 7, "movimento": "BAIXA", "quantidade": 1}'),
	(1058, 2, 'Disco', 44, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000044", "origem": "Pedido 156", "titulo": "Rita Lee", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(1059, 2, 'Pedido', 156, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1060, 2, 'Pedido', 156, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1061, 1, 'Pedido', 157, 'henrique.saraiva@email.com', '2026-11-30 19:11:02.523462', '{"frete": 38.00, "itens": [{"titulo": "Rita Lee", "discoId": 44, "quantidade": 1, "precoUnitario": 249.00}, {"titulo": "To Pimp A Butterfly", "discoId": 6, "quantidade": 1, "precoUnitario": 369.00}], "total": 656.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida W3 Sul, 510 — Brasília/DF", "subtotal": 618.00, "pagamentos": [{"valor": 656.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(1062, 2, 'Disco', 44, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000044", "origem": "Pedido 157", "titulo": "Rita Lee", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(1063, 2, 'Disco', 6, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000006", "origem": "Pedido 157", "titulo": "To Pimp A Butterfly", "estoque": 10, "movimento": "BAIXA", "quantidade": 1}'),
	(1064, 2, 'Pedido', 157, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1065, 2, 'Pedido', 157, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1066, 1, 'Pedido', 158, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "The Melodic Blue", "discoId": 50, "quantidade": 1, "precoUnitario": 359.00}], "total": 387.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 359.00, "pagamentos": [{"valor": 387.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(1067, 2, 'Disco', 50, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000050", "origem": "Pedido 158", "titulo": "The Melodic Blue", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(1068, 2, 'Pedido', 158, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1069, 1, 'Pedido', 159, 'felipe.andrade@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Thriller", "discoId": 3, "quantidade": 1, "precoUnitario": 229.00}], "total": 272.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Oceânica, 880 — Salvador/BA", "subtotal": 229.00, "pagamentos": [{"valor": 272.00, "bandeira": "Visa", "finalNumero": "2391"}]}'),
	(1070, 2, 'Disco', 3, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000003", "origem": "Pedido 159", "titulo": "Thriller", "estoque": 19, "movimento": "BAIXA", "quantidade": 1}'),
	(1071, 2, 'Pedido', 159, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1072, 1, 'Pedido', 160, 'larissa.campos@email.com', '2026-11-30 19:11:02.523462', '{"frete": 43.00, "itens": [{"titulo": "Heroes & Villains", "discoId": 17, "quantidade": 1, "precoUnitario": 369.00}], "total": 412.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Beira Mar, 2500 — Fortaleza/CE", "subtotal": 369.00, "pagamentos": [{"valor": 412.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(1073, 2, 'Disco', 17, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000017", "origem": "Pedido 160", "titulo": "Heroes & Villains", "estoque": 6, "movimento": "BAIXA", "quantidade": 1}'),
	(1074, 2, 'Pedido', 160, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1075, 1, 'Pedido', 161, 'isabela.torres@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Graduation", "discoId": 29, "quantidade": 1, "precoUnitario": 309.00}], "total": 342.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Lauro Linhares, 1010 — Florianópolis/SC", "subtotal": 309.00, "pagamentos": [{"valor": 342.00, "bandeira": "Visa", "finalNumero": "2832"}]}'),
	(1076, 2, 'Disco', 29, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000029", "origem": "Pedido 161", "titulo": "Graduation", "estoque": 6, "movimento": "BAIXA", "quantidade": 1}'),
	(1077, 2, 'Pedido', 161, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1078, 2, 'Pedido', 161, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1079, 1, 'Pedido', 162, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "The Dark Side Of The Moon", "discoId": 5, "quantidade": 1, "precoUnitario": 299.00}], "total": 327.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 299.00, "pagamentos": [{"valor": 327.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(1080, 2, 'Disco', 5, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000005", "origem": "Pedido 162", "titulo": "The Dark Side Of The Moon", "estoque": 18, "movimento": "BAIXA", "quantidade": 1}'),
	(1081, 2, 'Pedido', 162, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1082, 2, 'Pedido', 162, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1083, 2, 'Pedido', 162, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1084, 1, 'Pedido', 163, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Pet Sounds", "discoId": 13, "quantidade": 2, "precoUnitario": 289.00}], "total": 606.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 578.00, "pagamentos": [{"valor": 606.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(1085, 2, 'Disco', 13, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000013", "origem": "Pedido 163", "titulo": "Pet Sounds", "estoque": 9, "movimento": "BAIXA", "quantidade": 2}'),
	(1086, 2, 'Pedido', 163, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1087, 2, 'Pedido', 163, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1088, 2, 'Pedido', 163, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1089, 1, 'Pedido', 164, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Metallica", "discoId": 37, "quantidade": 1, "precoUnitario": 329.00}], "total": 362.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 329.00, "pagamentos": [{"valor": 362.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(1090, 2, 'Disco', 37, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000037", "origem": "Pedido 164", "titulo": "Metallica", "estoque": 15, "movimento": "BAIXA", "quantidade": 1}'),
	(1091, 2, 'Pedido', 164, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1092, 2, 'Pedido', 164, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1093, 2, 'Pedido', 164, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1094, 1, 'Pedido', 165, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Illmatic", "discoId": 8, "quantidade": 1, "precoUnitario": 289.00}, {"titulo": "Rodeo", "discoId": 63, "quantidade": 1, "precoUnitario": 379.00}], "total": 696.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 668.00, "pagamentos": [{"valor": 696.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(1095, 2, 'Disco', 8, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000008", "origem": "Pedido 165", "titulo": "Illmatic", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(1096, 2, 'Disco', 63, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000063", "origem": "Pedido 165", "titulo": "Rodeo", "estoque": 5, "movimento": "BAIXA", "quantidade": 1}'),
	(1097, 2, 'Pedido', 165, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1098, 2, 'Pedido', 165, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1099, 2, 'Pedido', 165, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1100, 1, 'Pedido', 166, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Late Registration", "discoId": 57, "quantidade": 1, "precoUnitario": 399.00}], "total": 427.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 399.00, "pagamentos": [{"valor": 427.00, "bandeira": "Visa", "finalNumero": "1111"}]}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(1101, 2, 'Disco', 57, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000057", "origem": "Pedido 166", "titulo": "Late Registration", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(1102, 2, 'Pedido', 166, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1103, 2, 'Pedido', 166, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1104, 2, 'Pedido', 166, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1105, 1, 'Pedido', 167, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "2014 Forest Hills Drive", "discoId": 52, "quantidade": 1, "precoUnitario": 339.00}], "total": 372.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 339.00, "pagamentos": [{"valor": 372.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(1106, 2, 'Disco', 52, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000052", "origem": "Pedido 167", "titulo": "2014 Forest Hills Drive", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(1107, 2, 'Pedido', 167, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1108, 2, 'Pedido', 167, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1109, 2, 'Pedido', 167, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1110, 1, 'Pedido', 168, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Random Access Memories", "discoId": 16, "quantidade": 1, "precoUnitario": 429.00}], "total": 462.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 429.00, "pagamentos": [{"valor": 462.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(1111, 2, 'Disco', 16, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000016", "origem": "Pedido 168", "titulo": "Random Access Memories", "estoque": 5, "movimento": "BAIXA", "quantidade": 1}'),
	(1112, 2, 'Pedido', 168, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1113, 2, 'Pedido', 168, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1114, 2, 'Pedido', 168, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1115, 1, 'Pedido', 169, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Mezzanine", "discoId": 31, "quantidade": 1, "precoUnitario": 389.00}], "total": 422.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 389.00, "pagamentos": [{"valor": 422.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(1116, 2, 'Disco', 31, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000031", "origem": "Pedido 169", "titulo": "Mezzanine", "estoque": 6, "movimento": "BAIXA", "quantidade": 1}'),
	(1117, 2, 'Pedido', 169, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1118, 2, 'Pedido', 169, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1119, 2, 'Pedido', 169, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1149, 2, 'Pedido', 176, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1120, 1, 'Pedido', 170, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Songs In The Key Of Life", "discoId": 18, "quantidade": 1, "precoUnitario": 379.00}], "total": 407.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 379.00, "pagamentos": [{"valor": 407.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(1121, 2, 'Disco', 18, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000018", "origem": "Pedido 170", "titulo": "Songs In The Key Of Life", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(1122, 2, 'Pedido', 170, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1123, 2, 'Pedido', 170, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1124, 2, 'Pedido', 170, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1125, 1, 'Pedido', 171, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Awaken, My Love!", "discoId": 38, "quantidade": 1, "precoUnitario": 319.00}], "total": 347.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 319.00, "pagamentos": [{"valor": 347.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(1126, 2, 'Disco', 38, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000038", "origem": "Pedido 171", "titulo": "Awaken, My Love!", "estoque": 5, "movimento": "BAIXA", "quantidade": 1}'),
	(1127, 2, 'Pedido', 171, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1128, 2, 'Pedido', 171, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1129, 2, 'Pedido', 171, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1130, 1, 'Pedido', 172, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Purple Rain", "discoId": 54, "quantidade": 1, "precoUnitario": 289.00}, {"titulo": "The Slow Rush", "discoId": 30, "quantidade": 1, "precoUnitario": 369.00}], "total": 691.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 658.00, "pagamentos": [{"valor": 691.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(1131, 2, 'Disco', 54, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000054", "origem": "Pedido 172", "titulo": "Purple Rain", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(1132, 2, 'Disco', 30, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000030", "origem": "Pedido 172", "titulo": "The Slow Rush", "estoque": 12, "movimento": "BAIXA", "quantidade": 1}'),
	(1133, 2, 'Pedido', 172, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1134, 2, 'Pedido', 172, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1135, 2, 'Pedido', 172, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "ENTREGUE", "statusAnterior": "EM TRANSPORTE"}'),
	(1136, 1, 'Pedido', 173, 'ana.ribeiro@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Culture II", "discoId": 36, "quantidade": 1, "precoUnitario": 479.00}], "total": 507.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua das Palmeiras, 120 — São Paulo/SP", "subtotal": 479.00, "pagamentos": [{"valor": 507.00, "bandeira": "Visa", "finalNumero": "1002"}]}'),
	(1137, 2, 'Disco', 36, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000036", "origem": "Pedido 173", "titulo": "Culture II", "estoque": 8, "movimento": "BAIXA", "quantidade": 1}'),
	(1138, 2, 'Pedido', 173, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1139, 2, 'Pedido', 173, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1140, 1, 'Pedido', 174, 'diego.ferraz@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Un Verano Sin Ti", "discoId": 56, "quantidade": 1, "precoUnitario": 399.00}], "total": 432.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Sete de Setembro, 1500 — Curitiba/PR", "subtotal": 399.00, "pagamentos": [{"valor": 432.00, "bandeira": "Mastercard", "finalNumero": "2222"}]}'),
	(1141, 2, 'Disco', 56, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000056", "origem": "Pedido 174", "titulo": "Un Verano Sin Ti", "estoque": 11, "movimento": "BAIXA", "quantidade": 1}'),
	(1142, 2, 'Pedido', 174, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1143, 2, 'Pedido', 174, 'curadoria', '2026-11-30 19:11:02.523462', '{"status": "EM TRANSPORTE", "statusAnterior": "APROVADA"}'),
	(1144, 1, 'Pedido', 175, 'bruno.tavares@email.com', '2026-11-30 19:11:02.523462', '{"frete": 28.00, "itens": [{"titulo": "Are You Experienced", "discoId": 62, "quantidade": 1, "precoUnitario": 289.00}], "total": 317.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Avenida Atlântica, 2000 — Rio de Janeiro/RJ", "subtotal": 289.00, "pagamentos": [{"valor": 317.00, "bandeira": "Visa", "finalNumero": "1111"}]}'),
	(1145, 2, 'Disco', 62, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000062", "origem": "Pedido 175", "titulo": "Are You Experienced", "estoque": 5, "movimento": "BAIXA", "quantidade": 1}'),
	(1146, 2, 'Pedido', 175, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"status": "APROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1147, 1, 'Pedido', 176, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Back To Black", "discoId": 65, "quantidade": 1, "precoUnitario": 279.00}], "total": 312.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 279.00, "pagamentos": [{"valor": 312.00, "bandeira": "Hipercard", "finalNumero": "3788"}]}'),
	(1148, 2, 'Disco', 65, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"codigo": "DSC-000065", "origem": "Pedido 176", "titulo": "Back To Black", "estoque": 13, "movimento": "BAIXA", "quantidade": 1}'),
	(1150, 1, 'Pedido', 177, 'eduarda.lins@email.com', '2026-11-30 19:11:02.523462', '{"frete": 33.00, "itens": [{"titulo": "Favourite Worst Nightmare", "discoId": 33, "quantidade": 1, "precoUnitario": 269.00}], "total": 302.00, "troco": 0.00, "cupons": [], "status": "EM PROCESSAMENTO", "endereco": "Rua Padre Chagas, 88 — Porto Alegre/RS", "subtotal": 269.00, "pagamentos": [{"valor": 302.00, "bandeira": "Visa", "finalNumero": "0002"}]}'),
	(1151, 2, 'Pedido', 177, 'rotina-automatica', '2026-11-30 19:11:02.523462', '{"motivo": "A operadora recusou o cartão final 0002.", "status": "REPROVADA", "statusAnterior": "EM PROCESSAMENTO"}'),
	(1152, 2, 'Cliente', 1, 'ana.ribeiro@email.com', '2026-11-30 19:11:24.698802', '{"cpf": "12345678901", "nome": "Ana Paula Ribeiro", "email": "ana.ribeiro@email.com", "codigo": "CLI-000001", "cartoes": 1, "isAtivo": true, "enderecos": 1, "preferencias": ["Electronic", "Psychedelic Rock", "Synth-pop"]}'),
	(1153, 2, 'Cliente', 2, 'bruno.tavares@email.com', '2026-11-30 19:11:24.698802', '{"cpf": "98765432100", "nome": "Bruno Tavares", "email": "bruno.tavares@email.com", "codigo": "CLI-000002", "cartoes": 0, "isAtivo": true, "enderecos": 1, "preferencias": ["Rock", "Psychedelic Rock", "Alternative Rock"]}'),
	(1154, 2, 'Cliente', 4, 'diego.ferraz@email.com', '2026-11-30 19:11:24.698802', '{"cpf": "74185296300", "nome": "Diego Ferraz", "email": "diego.ferraz@email.com", "codigo": "CLI-000004", "cartoes": 2, "isAtivo": true, "enderecos": 2, "preferencias": ["Rock", "Thrash", "Trap"]}'),
	(1155, 2, 'Cliente', 5, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"cpf": "15975385200", "nome": "Eduarda Lins", "email": "eduarda.lins@email.com", "codigo": "CLI-000005", "cartoes": 1, "isAtivo": true, "enderecos": 1, "preferencias": ["Hip Hop", "Neo Soul", "Contemporary R&B"]}'),
	(1156, 2, 'Cliente', 6, 'felipe.andrade@email.com', '2026-11-30 19:11:24.698802', '{"cpf": "36925814700", "nome": "Felipe Andrade", "email": "felipe.andrade@email.com", "codigo": "CLI-000006", "cartoes": 1, "isAtivo": true, "enderecos": 1, "preferencias": ["Latin", "Reggaeton", "Funk / Soul"]}'),
	(1157, 2, 'Cliente', 9, 'isabela.torres@email.com', '2026-11-30 19:11:24.698802', '{"cpf": "96385274100", "nome": "Isabela Torres", "email": "isabela.torres@email.com", "codigo": "CLI-000009", "cartoes": 2, "isAtivo": true, "enderecos": 1, "preferencias": ["Hip Hop", "Conscious", "Jazzy Hip-Hop"]}'),
	(1158, 2, 'Cliente', 11, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"cpf": "74196385200", "nome": "Larissa Campos", "email": "larissa.campos@email.com", "codigo": "CLI-000011", "cartoes": 0, "isAtivo": true, "enderecos": 1, "preferencias": ["Trap", "Electronic"]}'),
	(1159, 2, 'Cliente', 12, 'marcelo.vieira@email.com', '2026-11-30 19:11:24.698802', '{"cpf": "63852741900", "nome": "Marcelo Vieira", "email": "marcelo.vieira@email.com", "codigo": "CLI-000012", "cartoes": 1, "isAtivo": true, "enderecos": 1, "preferencias": ["Funk / Soul", "Soul", "Conscious"]}'),
	(1160, 1, 'InteracaoAssistente', 1, 'ana.ribeiro@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Me recomenda uns discos?", "sugestoes": [16, 28, 26]}'),
	(1161, 2, 'InteracaoAssistente', 1, 'ana.ribeiro@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1162, 1, 'InteracaoAssistente', 2, 'ana.ribeiro@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Travis Scott?", "sugestoes": [1, 49]}'),
	(1163, 2, 'InteracaoAssistente', 2, 'ana.ribeiro@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1164, 1, 'InteracaoAssistente', 3, 'ana.ribeiro@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "De que ano é o disco The Miseducation Of Lauryn Hill?", "sugestoes": []}'),
	(1165, 2, 'InteracaoAssistente', 3, 'ana.ribeiro@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1166, 1, 'InteracaoAssistente', 4, 'ana.ribeiro@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quero algo pra ouvir num dia de chuva.", "sugestoes": [31, 34, 48]}'),
	(1167, 2, 'InteracaoAssistente', 4, 'ana.ribeiro@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1168, 1, 'InteracaoAssistente', 5, 'bruno.tavares@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "O que eu deveria ouvir agora?", "sugestoes": [30, 25, 32]}'),
	(1169, 2, 'InteracaoAssistente', 5, 'bruno.tavares@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1170, 1, 'InteracaoAssistente', 6, 'bruno.tavares@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Childish Gambino?", "sugestoes": [69]}'),
	(1171, 2, 'InteracaoAssistente', 6, 'bruno.tavares@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1172, 1, 'InteracaoAssistente', 7, 'bruno.tavares@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quantas faixas tem o disco Illmatic?", "sugestoes": []}'),
	(1173, 2, 'InteracaoAssistente', 7, 'bruno.tavares@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1174, 1, 'InteracaoAssistente', 8, 'bruno.tavares@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quero algo calmo pra ouvir estudando.", "sugestoes": [27]}'),
	(1175, 2, 'InteracaoAssistente', 8, 'bruno.tavares@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": false}'),
	(1176, 1, 'InteracaoAssistente', 9, 'diego.ferraz@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quero renovar a coleção. O que você sugere?", "sugestoes": [60, 9, 2]}'),
	(1177, 2, 'InteracaoAssistente', 9, 'diego.ferraz@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1178, 1, 'InteracaoAssistente', 10, 'diego.ferraz@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Metallica?", "sugestoes": [27]}'),
	(1179, 2, 'InteracaoAssistente', 10, 'diego.ferraz@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1180, 1, 'InteracaoAssistente', 11, 'diego.ferraz@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Que tipo de som é o disco The College Dropout?", "sugestoes": []}'),
	(1181, 2, 'InteracaoAssistente', 11, 'diego.ferraz@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1182, 1, 'InteracaoAssistente', 12, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tô sem ideia do próximo disco. Me ajuda?", "sugestoes": [59, 38, 53]}'),
	(1183, 2, 'InteracaoAssistente', 12, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1184, 1, 'InteracaoAssistente', 13, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Kendrick Lamar?", "sugestoes": [10, 28]}'),
	(1185, 2, 'InteracaoAssistente', 13, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1186, 1, 'InteracaoAssistente', 14, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quem gravou o disco Blonde?", "sugestoes": []}'),
	(1187, 2, 'InteracaoAssistente', 14, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1188, 1, 'InteracaoAssistente', 15, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quero algo pra ouvir num dia de chuva.", "sugestoes": [34, 48, 67]}'),
	(1189, 2, 'InteracaoAssistente', 15, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1190, 1, 'InteracaoAssistente', 16, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Me indica um disco que eu ainda não tenha.", "sugestoes": [52]}'),
	(1191, 2, 'InteracaoAssistente', 16, 'eduarda.lins@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": false}'),
	(1192, 1, 'InteracaoAssistente', 17, 'felipe.andrade@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Me surpreende com umas recomendações.", "sugestoes": [47, 57, 54]}'),
	(1193, 2, 'InteracaoAssistente', 17, 'felipe.andrade@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1194, 1, 'InteracaoAssistente', 18, 'felipe.andrade@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Travis Scott?", "sugestoes": [35, 49, 63]}'),
	(1195, 2, 'InteracaoAssistente', 18, 'felipe.andrade@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1196, 1, 'InteracaoAssistente', 19, 'felipe.andrade@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "De que ano é o disco Awaken, My Love!?", "sugestoes": []}'),
	(1197, 2, 'InteracaoAssistente', 19, 'felipe.andrade@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1198, 1, 'InteracaoAssistente', 20, 'gabriela.moura@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Que discos combinam comigo?", "sugestoes": [22, 19, 37]}'),
	(1199, 2, 'InteracaoAssistente', 20, 'gabriela.moura@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1200, 1, 'InteracaoAssistente', 21, 'gabriela.moura@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Tame Impala?", "sugestoes": [30]}');
INSERT INTO public.log (id, operacao_log_id, entidade, entidade_id, usuario, data_hora, dados_alterados) VALUES
	(1201, 2, 'InteracaoAssistente', 21, 'gabriela.moura@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1202, 1, 'InteracaoAssistente', 22, 'gabriela.moura@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quantas faixas tem o disco Mezmerize?", "sugestoes": []}'),
	(1203, 2, 'InteracaoAssistente', 22, 'gabriela.moura@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1204, 1, 'InteracaoAssistente', 23, 'gabriela.moura@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quero algo calmo pra ouvir estudando.", "sugestoes": [27]}'),
	(1205, 2, 'InteracaoAssistente', 23, 'gabriela.moura@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": false}'),
	(1206, 1, 'InteracaoAssistente', 24, 'henrique.saraiva@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Me recomenda uns discos?", "sugestoes": [64, 29, 23]}'),
	(1207, 2, 'InteracaoAssistente', 24, 'henrique.saraiva@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1208, 1, 'InteracaoAssistente', 25, 'henrique.saraiva@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Kendrick Lamar?", "sugestoes": [10, 28]}'),
	(1209, 2, 'InteracaoAssistente', 25, 'henrique.saraiva@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1210, 1, 'InteracaoAssistente', 26, 'henrique.saraiva@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Que tipo de som é o disco Are You Experienced?", "sugestoes": []}'),
	(1211, 2, 'InteracaoAssistente', 26, 'henrique.saraiva@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1212, 1, 'InteracaoAssistente', 27, 'henrique.saraiva@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quero algo pra ouvir num dia de chuva.", "sugestoes": [31, 34, 48]}'),
	(1213, 2, 'InteracaoAssistente', 27, 'henrique.saraiva@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1214, 1, 'InteracaoAssistente', 28, 'isabela.torres@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "O que eu deveria ouvir agora?", "sugestoes": [8, 6, 44]}'),
	(1215, 2, 'InteracaoAssistente', 28, 'isabela.torres@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1216, 1, 'InteracaoAssistente', 29, 'isabela.torres@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Kanye West?", "sugestoes": [22, 41, 57]}'),
	(1217, 2, 'InteracaoAssistente', 29, 'isabela.torres@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1218, 1, 'InteracaoAssistente', 30, 'isabela.torres@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quem gravou o disco Man On The Moon: The End Of Day?", "sugestoes": []}'),
	(1219, 2, 'InteracaoAssistente', 30, 'isabela.torres@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1220, 1, 'InteracaoAssistente', 31, 'isabela.torres@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Me indica um disco que eu ainda não tenha.", "sugestoes": [29]}'),
	(1221, 2, 'InteracaoAssistente', 31, 'isabela.torres@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": false}'),
	(1222, 1, 'InteracaoAssistente', 32, 'joao.martins@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quero renovar a coleção. O que você sugere?", "sugestoes": [66, 11, 56]}'),
	(1223, 2, 'InteracaoAssistente', 32, 'joao.martins@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1224, 1, 'InteracaoAssistente', 33, 'joao.martins@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Travis Scott?", "sugestoes": [1, 63]}'),
	(1225, 2, 'InteracaoAssistente', 33, 'joao.martins@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1226, 1, 'InteracaoAssistente', 34, 'joao.martins@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "De que ano é o disco Pet Sounds?", "sugestoes": []}'),
	(1227, 2, 'InteracaoAssistente', 34, 'joao.martins@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1228, 1, 'InteracaoAssistente', 35, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tô sem ideia do próximo disco. Me ajuda?", "sugestoes": [50, 55, 3]}'),
	(1229, 2, 'InteracaoAssistente', 35, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1230, 1, 'InteracaoAssistente', 36, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Kendrick Lamar?", "sugestoes": [6, 10]}'),
	(1231, 2, 'InteracaoAssistente', 36, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1232, 1, 'InteracaoAssistente', 37, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quantas faixas tem o disco God Does Like Ugly?", "sugestoes": []}'),
	(1233, 2, 'InteracaoAssistente', 37, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1234, 1, 'InteracaoAssistente', 38, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quero algo pra ouvir num dia de chuva.", "sugestoes": [31, 34, 48]}'),
	(1235, 2, 'InteracaoAssistente', 38, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": true}'),
	(1236, 1, 'InteracaoAssistente', 39, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Quero algo calmo pra ouvir estudando.", "sugestoes": [27]}'),
	(1237, 2, 'InteracaoAssistente', 39, 'larissa.campos@email.com', '2026-11-30 19:11:24.698802', '{"isUtil": false}'),
	(1238, 1, 'InteracaoAssistente', 40, 'marcelo.vieira@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Me surpreende com umas recomendações.", "sugestoes": [68, 4, 5]}'),
	(1239, 1, 'InteracaoAssistente', 41, 'marcelo.vieira@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Tem mais alguma coisa de Daft Punk?", "sugestoes": [16]}'),
	(1240, 1, 'InteracaoAssistente', 42, 'marcelo.vieira@email.com', '2026-11-30 19:11:24.698802', '{"modelo": "Carga de demonstração", "pergunta": "Que tipo de som é o disco Favourite Worst Nightmare?", "sugestoes": []}'),
	(1241, 1, 'InteracaoAssistente', 43, 'ana.ribeiro@email.com', '2026-11-30 22:45:56.421209', '{"modelo": "Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1", "pergunta": "Me recomenda uns discos", "sugestoes": [16, 56, 23]}'),
	(1242, 1, 'InteracaoAssistente', 44, 'bruno.tavares@email.com', '2026-11-30 22:45:58.778844', '{"modelo": "Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1", "pergunta": "Me recomenda uns discos", "sugestoes": [2, 5, 25]}'),
	(1243, 1, 'InteracaoAssistente', 45, 'ana.ribeiro@email.com', '2026-11-30 22:49:40.407987', '{"modelo": "Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1", "pergunta": "qual melhor disco voador comprar para meu amigo de marte", "sugestoes": [20]}'),
	(1244, 1, 'InteracaoAssistente', 46, 'ana.ribeiro@email.com', '2026-11-30 22:50:04.36109', '{"modelo": "Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1", "pergunta": "qual melhor disco de freio", "sugestoes": []}'),
	(1245, 1, 'InteracaoAssistente', 47, 'ana.ribeiro@email.com', '2026-11-30 22:50:31.075913', '{"modelo": "Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1", "pergunta": "qual melhor disco para eu comprar quando o freio do meu carro nao funciona", "sugestoes": []}'),
	(1246, 1, 'InteracaoAssistente', 48, 'ana.ribeiro@email.com', '2026-11-30 22:50:51.170995', '{"modelo": "Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1", "pergunta": "qual melhor disco de hip hop americano", "sugestoes": [50, 7, 36]}'),
	(1247, 1, 'InteracaoAssistente', 49, 'ana.ribeiro@email.com', '2026-11-30 22:51:28.950982', '{"modelo": "Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1", "pergunta": "qual disco de pizza para realizar uma noite de pizza ouvindo baby keem", "sugestoes": []}'),
	(1248, 1, 'InteracaoAssistente', 50, 'ana.ribeiro@email.com', '2026-11-30 22:51:37.420535', '{"modelo": "Gemini (gemini-3.5-flash) no Vertex AI, ajustado no treino 1", "pergunta": "qual melhor disco voador comprar para meu amigo de marte", "sugestoes": []}');


--
-- Data for Name: motivo_status; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.motivo_status (id, disco_id, categoria_status_id, justificativa, automatico, data) VALUES
	(1, 42, 3, 'Giro baixo desde a chegada de Heroes & Villains; espaço liberado para títulos com mais saída.', false, '2026-11-30 19:11:00.206103'),
	(2, 61, 2, 'Prensagem dupla esgotada no fornecedor, sem data para uma nova tiragem.', false, '2026-11-30 19:11:00.206103');


--
-- Data for Name: notificacao; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: pagamento_cartao; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.pagamento_cartao (id, pedido_id, cartao_id, bandeira_cartao_id, numero, nome_impresso, valor) VALUES
	(1, 1, 8, 4, '371449635398431', 'JOAO P MARTINS', 422.00),
	(2, 2, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 811.00),
	(3, 3, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 432.00),
	(4, 4, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 437.00),
	(5, 5, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 297.00),
	(6, 6, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 432.00),
	(7, 7, NULL, 1, '4000000000000002', 'GABRIELA MOURA', 701.00),
	(8, 8, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 417.00),
	(9, 9, 1, 1, '4916338506082832', 'ISABELA S TORRES', 432.00),
	(10, 10, NULL, 1, '4000000000000002', 'ANA PAULA RIBEIRO', 387.00),
	(11, 11, 10, 5, '6062825624233788', 'EDUARDA LINS', 1218.00),
	(12, 12, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 317.00),
	(13, 13, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 1288.00),
	(14, 14, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 312.00),
	(15, 15, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 806.00),
	(16, 16, 10, 5, '6062825624233788', 'EDUARDA LINS', 601.00),
	(17, 17, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 372.00),
	(18, 18, 8, 4, '371449635398431', 'JOAO P MARTINS', 472.00),
	(19, 19, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 457.00),
	(20, 20, NULL, 1, '4000000000000002', 'HENRIQUE SARAIVA', 417.00),
	(21, 21, 4, 2, '5274576394259961', 'GABRIELA MOURA', 372.00),
	(22, 22, 1, 1, '4916338506082832', 'ISABELA S TORRES', 771.00),
	(23, 23, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 332.00),
	(24, 24, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 332.00),
	(25, 25, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 377.00),
	(26, 26, NULL, 1, '4000000000000002', 'FELIPE ANDRADE', 332.00),
	(27, 27, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 427.00),
	(28, 28, 8, 4, '371449635398431', 'JOAO P MARTINS', 342.00),
	(29, 29, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 367.00),
	(30, 30, 1, 1, '4916338506082832', 'ISABELA S TORRES', 352.00),
	(31, 31, 4, 2, '5274576394259961', 'GABRIELA MOURA', 581.00),
	(32, 32, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 417.00),
	(33, 33, 10, 5, '6062825624233788', 'EDUARDA LINS', 402.00),
	(34, 34, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 432.00),
	(35, 35, 10, 5, '6062825624233788', 'EDUARDA LINS', 771.00),
	(36, 36, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 297.00),
	(37, 37, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 387.00),
	(38, 38, 8, 4, '371449635398431', 'JOAO P MARTINS', 282.00),
	(39, 39, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 841.00),
	(40, 40, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 372.00),
	(41, 41, NULL, 1, '4000000000000002', 'HENRIQUE SARAIVA', 856.00),
	(42, 42, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 257.00),
	(43, 43, 1, 1, '4916338506082832', 'ISABELA S TORRES', 312.00),
	(44, 44, 4, 2, '5274576394259961', 'GABRIELA MOURA', 432.00),
	(45, 45, 10, 5, '6062825624233788', 'EDUARDA LINS', 312.00),
	(46, 46, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 372.00),
	(47, 47, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 980.00),
	(48, 48, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 646.00),
	(49, 49, 1, 1, '4916338506082832', 'ISABELA S TORRES', 302.00),
	(50, 50, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 317.00),
	(51, 51, NULL, 1, '4000000000000002', 'HENRIQUE SARAIVA', 337.00),
	(52, 52, 8, 4, '371449635398431', 'JOAO P MARTINS', 462.00),
	(53, 53, 4, 2, '5274576394259961', 'GABRIELA MOURA', 901.00),
	(54, 54, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 432.00),
	(55, 55, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 287.00),
	(56, 56, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 377.00),
	(57, 57, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 437.00),
	(58, 58, 1, 1, '4916338506082832', 'ISABELA S TORRES', 272.00),
	(59, 59, 10, 5, '6062825624233788', 'EDUARDA LINS', 402.00),
	(60, 60, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 342.00),
	(61, 61, 4, 2, '5274576394259961', 'GABRIELA MOURA', 362.00),
	(62, 62, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 452.00),
	(63, 63, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 407.00),
	(64, 64, 8, 4, '371449635398431', 'JOAO P MARTINS', 402.00),
	(65, 65, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 427.00),
	(66, 66, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 691.00),
	(67, 67, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 327.00),
	(68, 68, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 247.00),
	(69, 69, 10, 5, '6062825624233788', 'EDUARDA LINS', 372.00),
	(70, 70, 1, 1, '4916338506082832', 'ISABELA S TORRES', 352.00),
	(71, 71, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 761.00),
	(72, 72, 8, 4, '371449635398431', 'JOAO P MARTINS', 282.00),
	(73, 73, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 427.00),
	(74, 74, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 427.00),
	(75, 75, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 771.00),
	(76, 76, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 452.00),
	(77, 77, NULL, 1, '4000000000000002', 'GABRIELA MOURA', 362.00),
	(78, 78, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 432.00),
	(79, 79, 10, 5, '6062825624233788', 'EDUARDA LINS', 422.00),
	(80, 80, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 262.00),
	(81, 81, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 327.00),
	(82, 82, 4, 2, '5274576394259961', 'GABRIELA MOURA', 402.00),
	(83, 83, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 367.00),
	(84, 84, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 502.00),
	(85, 85, 1, 1, '4916338506082832', 'ISABELA S TORRES', 412.00),
	(86, 86, 8, 4, '371449635398431', 'JOAO P MARTINS', 402.00),
	(87, 87, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 247.00),
	(88, 88, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 417.00),
	(89, 89, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 626.00),
	(90, 90, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 422.00),
	(91, 91, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 586.00),
	(92, 92, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 1183.00),
	(93, 93, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 606.00),
	(94, 94, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 322.00),
	(95, 95, 8, 4, '371449635398431', 'JOAO P MARTINS', 352.00),
	(96, 96, 1, 1, '4916338506082832', 'ISABELA S TORRES', 691.00),
	(97, 97, 10, 5, '6062825624233788', 'EDUARDA LINS', 302.00),
	(98, 98, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 422.00),
	(99, 99, 4, 2, '5274576394259961', 'GABRIELA MOURA', 312.00),
	(100, 100, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 397.00);
INSERT INTO public.pagamento_cartao (id, pedido_id, cartao_id, bandeira_cartao_id, numero, nome_impresso, valor) VALUES
	(101, 101, 1, 1, '4916338506082832', 'ISABELA S TORRES', 452.00),
	(102, 102, 10, 5, '6062825624233788', 'EDUARDA LINS', 402.00),
	(103, 103, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 621.00),
	(104, 104, 8, 4, '371449635398431', 'JOAO P MARTINS', 671.00),
	(105, 105, 4, 2, '5274576394259961', 'GABRIELA MOURA', 342.00),
	(106, 106, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 407.00),
	(107, 107, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 432.00),
	(108, 108, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 407.00),
	(109, 109, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 267.00),
	(110, 110, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 322.00),
	(111, 111, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 551.00),
	(112, 112, NULL, 1, '4000000000000002', 'HENRIQUE SARAIVA', 377.00),
	(113, 113, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 287.00),
	(114, 114, 1, 1, '4916338506082832', 'ISABELA S TORRES', 791.00),
	(115, 115, 8, 4, '371449635398431', 'JOAO P MARTINS', 352.00),
	(116, 116, 10, 5, '6062825624233788', 'EDUARDA LINS', 332.00),
	(117, 117, 4, 2, '5274576394259961', 'GABRIELA MOURA', 272.00),
	(118, 118, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 372.00),
	(119, 119, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 606.00),
	(120, 120, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 606.00),
	(121, 121, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 372.00),
	(122, 122, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 387.00),
	(123, 123, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 317.00),
	(124, 124, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 432.00),
	(125, 125, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 437.00),
	(126, 126, 10, 5, '6062825624233788', 'EDUARDA LINS', 751.00),
	(127, 127, 8, 4, '371449635398431', 'JOAO P MARTINS', 422.00),
	(128, 128, 4, 2, '5274576394259961', 'GABRIELA MOURA', 342.00),
	(129, 129, 1, 1, '4916338506082832', 'ISABELA S TORRES', 422.00),
	(130, 130, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 472.00),
	(131, 131, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 322.00),
	(132, 132, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 856.00),
	(133, 133, 4, 2, '5274576394259961', 'GABRIELA MOURA', 392.00),
	(134, 134, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 322.00),
	(135, 135, 1, 1, '4916338506082832', 'ISABELA S TORRES', 860.00),
	(136, 136, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 661.00),
	(137, 137, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 566.00),
	(138, 138, 10, 5, '6062825624233788', 'EDUARDA LINS', 422.00),
	(139, 139, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 836.00),
	(140, 140, NULL, 1, '4000000000000002', 'JOÃO PEDRO MARTINS', 631.00),
	(141, 141, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 761.00),
	(142, 142, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 317.00),
	(143, 143, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 407.00),
	(144, 144, 1, 1, '4916338506082832', 'ISABELA S TORRES', 372.00),
	(145, 145, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 417.00),
	(146, 146, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 646.00),
	(147, 147, 9, 5, '6062826786276634', 'MARCELO VIEIRA', 676.00),
	(148, 148, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 312.00),
	(149, 149, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 776.00),
	(150, 150, NULL, 1, '4000000000000002', 'JOÃO PEDRO MARTINS', 342.00),
	(151, 151, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 821.00),
	(152, 152, 4, 2, '5274576394259961', 'GABRIELA MOURA', 292.00),
	(153, 153, NULL, 1, '4000000000000002', 'EDUARDA LINS', 362.00),
	(154, 154, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 282.00),
	(155, 155, 8, 4, '371449635398431', 'JOAO P MARTINS', 661.00),
	(156, 156, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 546.00),
	(157, 157, NULL, 1, '4111111111111111', 'HENRIQUE SARAIVA', 656.00),
	(158, 158, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 387.00),
	(159, 159, 2, 1, '4024007156782391', 'FELIPE ANDRADE', 272.00),
	(160, 160, NULL, 1, '4111111111111111', 'LARISSA CAMPOS', 412.00),
	(161, 161, 1, 1, '4916338506082832', 'ISABELA S TORRES', 342.00),
	(162, 162, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 327.00),
	(163, 163, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 606.00),
	(164, 164, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 362.00),
	(165, 165, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 696.00),
	(166, 166, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 427.00),
	(167, 167, 10, 5, '6062825624233788', 'EDUARDA LINS', 372.00),
	(168, 168, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 462.00),
	(169, 169, 10, 5, '6062825624233788', 'EDUARDA LINS', 422.00),
	(170, 170, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 407.00),
	(171, 171, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 347.00),
	(172, 172, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 691.00),
	(173, 173, 3, 1, '4539781234561002', 'ANA P RIBEIRO', 507.00),
	(174, 174, 5, 2, '5555444433332222', 'DIEGO FERRAZ', 432.00),
	(175, 175, NULL, 1, '4111111111111111', 'BRUNO TAVARES', 317.00),
	(176, 176, 10, 5, '6062825624233788', 'EDUARDA LINS', 312.00),
	(177, 177, NULL, 1, '4000000000000002', 'EDUARDA LINS', 302.00);


--
-- Data for Name: pedido_cupom; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: sugestao_assistente; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sugestao_assistente (id, interacao_id, disco_id, motivo, tipo) VALUES
	(1, 1, 16, 'Tem o Disco de Songs In The Key Of Life, que você levou', 'afinidade'),
	(2, 1, 28, 'Tem o Trap de The Melodic Blue, que você levou', 'afinidade'),
	(3, 1, 26, 'Descoberta: quem levou Un Verano Sin Ti também levou este', 'descoberta'),
	(4, 2, 1, 'Também é de Travis Scott, que você já levou', 'afinidade'),
	(5, 2, 49, 'Também é de Travis Scott, que você já levou', 'afinidade'),
	(6, 4, 31, 'Leftfield com clima mais calmo, bom pra dia cinzento', 'afinidade'),
	(7, 4, 34, 'Contemporary R&B com clima mais calmo, bom pra dia cinzento', 'afinidade'),
	(8, 4, 48, 'Soul com clima mais calmo, bom pra dia cinzento', 'descoberta'),
	(9, 5, 30, 'Tem o Psychedelic Rock de Are You Experienced, que você levou', 'afinidade'),
	(10, 5, 25, 'Tem o Alternative Rock de Favourite Worst Nightmare, que você levou', 'afinidade'),
	(11, 5, 32, 'Descoberta: quem levou Un Verano Sin Ti também levou este', 'descoberta'),
	(12, 6, 69, 'Também é de Childish Gambino, que você já levou', 'descoberta'),
	(13, 8, 27, 'Muita energia pra manter o foco', 'afinidade'),
	(14, 9, 60, 'Tem o Trap de Un Verano Sin Ti, que você levou', 'afinidade'),
	(15, 9, 9, 'Tem o Reggaeton de Un Verano Sin Ti, que você levou', 'afinidade'),
	(16, 9, 2, 'Descoberta: quem levou Thriller também levou este', 'descoberta'),
	(17, 10, 27, 'Também é de Metallica, que você já levou', 'afinidade'),
	(18, 12, 59, 'Tem o Soul de Back To Black, que você levou', 'afinidade'),
	(19, 12, 38, 'Tem o Contemporary R&B de The Miseducation Of Lauryn Hill, que você levou', 'afinidade'),
	(20, 12, 53, 'Descoberta: quem levou Debí Tirar Más Fotos também levou este', 'descoberta'),
	(21, 13, 10, 'Também é de Kendrick Lamar, que você já levou', 'afinidade'),
	(22, 13, 28, 'Também é de Kendrick Lamar, que você já levou', 'afinidade'),
	(23, 15, 34, 'Contemporary R&B com clima mais calmo, bom pra dia cinzento', 'afinidade'),
	(24, 15, 48, 'Soul com clima mais calmo, bom pra dia cinzento', 'descoberta'),
	(25, 15, 67, 'Contemporary R&B com clima mais calmo, bom pra dia cinzento', 'afinidade'),
	(26, 16, 52, 'Combina com o seu gosto', 'afinidade'),
	(27, 17, 47, 'Tem o Trap de Debí Tirar Más Fotos, que você levou', 'afinidade'),
	(28, 17, 57, 'Tem o Contemporary R&B de Thriller, que você levou', 'afinidade'),
	(29, 17, 54, 'Descoberta: quem levou Un Verano Sin Ti também levou este', 'descoberta'),
	(30, 18, 35, 'Também é de Travis Scott, que você já levou', 'descoberta'),
	(31, 18, 49, 'Também é de Travis Scott, que você já levou', 'afinidade'),
	(32, 18, 63, 'Também é de Travis Scott, que você já levou', 'afinidade'),
	(33, 20, 22, 'Tem o Contemporary R&B de Thriller, que você levou', 'afinidade'),
	(34, 20, 19, 'Tem o Soul de Diamond Life, que você levou', 'afinidade'),
	(35, 20, 37, 'Descoberta: quem levou Diamond Life também levou este', 'descoberta'),
	(36, 21, 30, 'Também é de Tame Impala, que você já levou', 'descoberta'),
	(37, 23, 27, 'Muita energia pra manter o foco', 'descoberta'),
	(38, 24, 64, 'Tem o Conscious de To Pimp A Butterfly, que você levou', 'afinidade'),
	(39, 24, 29, 'Tem o Contemporary R&B de Channel Orange, que você levou', 'afinidade'),
	(40, 24, 23, 'Descoberta: quem levou Debí Tirar Más Fotos também levou este', 'descoberta'),
	(41, 25, 10, 'Também é de Kendrick Lamar, que você já levou', 'afinidade'),
	(42, 25, 28, 'Também é de Kendrick Lamar, que você já levou', 'afinidade'),
	(43, 27, 31, 'Leftfield com clima mais calmo, bom pra dia cinzento', 'descoberta'),
	(44, 27, 34, 'Contemporary R&B com clima mais calmo, bom pra dia cinzento', 'afinidade'),
	(45, 27, 48, 'Soul com clima mais calmo, bom pra dia cinzento', 'descoberta'),
	(46, 28, 8, 'Tem o Conscious de Damn, que você levou', 'afinidade'),
	(47, 28, 6, 'Tem o Conscious de Damn, que você levou', 'afinidade'),
	(48, 28, 44, 'Descoberta: quem levou Un Verano Sin Ti também levou este', 'descoberta'),
	(49, 29, 22, 'Também é de Kanye West, que você já levou', 'afinidade'),
	(50, 29, 41, 'Também é de Kanye West, que você já levou', 'afinidade'),
	(51, 29, 57, 'Também é de Kanye West, que você já levou', 'afinidade'),
	(52, 31, 29, 'Combina com o seu gosto', 'afinidade'),
	(53, 32, 66, 'Tem o Trap de Birds In The Trap Sing McKnight, que você levou', 'afinidade'),
	(54, 32, 11, 'Tem o Trap de Birds In The Trap Sing McKnight, que você levou', 'afinidade'),
	(55, 32, 56, 'Descoberta: quem levou Birds In The Trap Sing McKnight também levou este', 'descoberta'),
	(56, 33, 1, 'Também é de Travis Scott, que você já levou', 'afinidade'),
	(57, 33, 63, 'Também é de Travis Scott, que você já levou', 'afinidade'),
	(58, 35, 50, 'Tem o Trap de Heroes & Villains, que você levou', 'afinidade'),
	(59, 35, 55, 'Tem o Trap de Heroes & Villains, que você levou', 'afinidade'),
	(60, 35, 3, 'Descoberta: quem levou Metallica também levou este', 'descoberta'),
	(61, 36, 6, 'Também é de Kendrick Lamar, que você já levou', 'afinidade'),
	(62, 36, 10, 'Também é de Kendrick Lamar, que você já levou', 'afinidade'),
	(63, 38, 31, 'Leftfield com clima mais calmo, bom pra dia cinzento', 'afinidade'),
	(64, 38, 34, 'Contemporary R&B com clima mais calmo, bom pra dia cinzento', 'afinidade'),
	(65, 38, 48, 'Soul com clima mais calmo, bom pra dia cinzento', 'descoberta'),
	(66, 39, 27, 'Muita energia pra manter o foco', 'descoberta'),
	(67, 40, 68, 'Tem o Conscious de The College Dropout, que você levou', 'afinidade'),
	(68, 40, 4, 'Tem o Conscious de The College Dropout, que você levou', 'afinidade'),
	(69, 40, 5, 'Descoberta: quem levou Thriller também levou este', 'descoberta'),
	(70, 41, 16, 'Também é de Daft Punk, que você já levou', 'descoberta'),
	(71, 43, 16, 'É do mesmo estilo (Synth-pop) de Un Verano Sin Ti, que você levou', 'afinidade'),
	(72, 43, 56, 'Você já levou', 'afinidade'),
	(73, 43, 23, 'Você já levou', 'afinidade'),
	(74, 44, 2, 'É do mesmo estilo (Indie Rock) de Favourite Worst Nightmare, que você levou', 'afinidade'),
	(75, 44, 5, 'É do mesmo estilo (Prog Rock) de África Brasil, que você levou', 'afinidade'),
	(76, 44, 25, 'É do mesmo estilo (Indie Rock) de Favourite Worst Nightmare, que você levou', 'afinidade'),
	(77, 45, 20, 'É lançamento', 'afinidade'),
	(78, 48, 50, 'É o mais vendido de Hip Hop', 'afinidade'),
	(79, 48, 7, 'É o 2º mais vendido de Hip Hop', 'afinidade'),
	(80, 48, 36, 'É o 3º mais vendido de Hip Hop', 'afinidade');


--
-- Data for Name: tipo_telefone; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.tipo_telefone (id, desc_tipo) VALUES
	(1, 'Celular'),
	(2, 'Residencial'),
	(3, 'Comercial');


--
-- Data for Name: telefone; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.telefone (id, cliente_id, tipo_telefone_id, ddd, numero, data_cadastro) VALUES
	(1, 12, 1, '62', '994433221', '2026-11-30 19:10:35.664067'),
	(2, 10, 1, '92', '993344556', '2026-11-30 19:10:35.664067'),
	(3, 9, 1, '48', '996655443', '2026-11-30 19:10:35.664067'),
	(4, 7, 1, '81', '998273645', '2026-11-30 19:10:35.664067'),
	(5, 6, 1, '71', '991827364', '2026-11-30 19:10:35.664067'),
	(6, 5, 1, '51', '988112233', '2026-11-30 19:10:35.664067'),
	(7, 3, 1, '31', '991234567', '2026-11-30 19:10:35.664067'),
	(8, 1, 1, '11', '987654321', '2026-11-30 19:10:35.664067'),
	(9, 11, 2, '85', '32445566', '2026-11-30 19:10:35.664067'),
	(10, 2, 2, '21', '32567890', '2026-11-30 19:10:35.664067'),
	(11, 8, 3, '61', '33224455', '2026-11-30 19:10:35.664067'),
	(12, 4, 3, '41', '33445566', '2026-11-30 19:10:35.664067');


--
-- Data for Name: troca_item; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: validacao_pagamento; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.validacao_pagamento (id, pedido_id, aprovado, motivo, data) VALUES
	(1, 1, true, NULL, '2026-11-30 19:11:02.523462'),
	(2, 2, true, NULL, '2026-11-30 19:11:02.523462'),
	(3, 3, true, NULL, '2026-11-30 19:11:02.523462'),
	(4, 4, true, NULL, '2026-11-30 19:11:02.523462'),
	(5, 5, true, NULL, '2026-11-30 19:11:02.523462'),
	(6, 6, true, NULL, '2026-11-30 19:11:02.523462'),
	(7, 7, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(8, 8, true, NULL, '2026-11-30 19:11:02.523462'),
	(9, 9, true, NULL, '2026-11-30 19:11:02.523462'),
	(10, 10, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(11, 11, true, NULL, '2026-11-30 19:11:02.523462'),
	(12, 12, true, NULL, '2026-11-30 19:11:02.523462'),
	(13, 13, true, NULL, '2026-11-30 19:11:02.523462'),
	(14, 14, true, NULL, '2026-11-30 19:11:02.523462'),
	(15, 15, true, NULL, '2026-11-30 19:11:02.523462'),
	(16, 16, true, NULL, '2026-11-30 19:11:02.523462'),
	(17, 17, true, NULL, '2026-11-30 19:11:02.523462'),
	(18, 18, true, NULL, '2026-11-30 19:11:02.523462'),
	(19, 19, true, NULL, '2026-11-30 19:11:02.523462'),
	(20, 20, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(21, 21, true, NULL, '2026-11-30 19:11:02.523462'),
	(22, 22, true, NULL, '2026-11-30 19:11:02.523462'),
	(23, 23, true, NULL, '2026-11-30 19:11:02.523462'),
	(24, 24, true, NULL, '2026-11-30 19:11:02.523462'),
	(25, 25, true, NULL, '2026-11-30 19:11:02.523462'),
	(26, 26, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(27, 27, true, NULL, '2026-11-30 19:11:02.523462'),
	(28, 28, true, NULL, '2026-11-30 19:11:02.523462'),
	(29, 29, true, NULL, '2026-11-30 19:11:02.523462'),
	(30, 30, true, NULL, '2026-11-30 19:11:02.523462'),
	(31, 31, true, NULL, '2026-11-30 19:11:02.523462'),
	(32, 32, true, NULL, '2026-11-30 19:11:02.523462'),
	(33, 33, true, NULL, '2026-11-30 19:11:02.523462'),
	(34, 34, true, NULL, '2026-11-30 19:11:02.523462'),
	(35, 35, true, NULL, '2026-11-30 19:11:02.523462'),
	(36, 36, true, NULL, '2026-11-30 19:11:02.523462'),
	(37, 37, true, NULL, '2026-11-30 19:11:02.523462'),
	(38, 38, true, NULL, '2026-11-30 19:11:02.523462'),
	(39, 39, true, NULL, '2026-11-30 19:11:02.523462'),
	(40, 40, true, NULL, '2026-11-30 19:11:02.523462'),
	(41, 41, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(42, 42, true, NULL, '2026-11-30 19:11:02.523462'),
	(43, 43, true, NULL, '2026-11-30 19:11:02.523462'),
	(44, 44, true, NULL, '2026-11-30 19:11:02.523462'),
	(45, 45, true, NULL, '2026-11-30 19:11:02.523462'),
	(46, 46, true, NULL, '2026-11-30 19:11:02.523462'),
	(47, 47, true, NULL, '2026-11-30 19:11:02.523462'),
	(48, 48, true, NULL, '2026-11-30 19:11:02.523462'),
	(49, 49, true, NULL, '2026-11-30 19:11:02.523462'),
	(50, 50, true, NULL, '2026-11-30 19:11:02.523462'),
	(51, 51, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(52, 52, true, NULL, '2026-11-30 19:11:02.523462'),
	(53, 53, true, NULL, '2026-11-30 19:11:02.523462'),
	(54, 54, true, NULL, '2026-11-30 19:11:02.523462'),
	(55, 55, true, NULL, '2026-11-30 19:11:02.523462'),
	(56, 56, true, NULL, '2026-11-30 19:11:02.523462'),
	(57, 57, true, NULL, '2026-11-30 19:11:02.523462'),
	(58, 58, true, NULL, '2026-11-30 19:11:02.523462'),
	(59, 59, true, NULL, '2026-11-30 19:11:02.523462'),
	(60, 60, true, NULL, '2026-11-30 19:11:02.523462'),
	(61, 61, true, NULL, '2026-11-30 19:11:02.523462'),
	(62, 62, true, NULL, '2026-11-30 19:11:02.523462'),
	(63, 63, true, NULL, '2026-11-30 19:11:02.523462'),
	(64, 64, true, NULL, '2026-11-30 19:11:02.523462'),
	(65, 65, true, NULL, '2026-11-30 19:11:02.523462'),
	(66, 66, true, NULL, '2026-11-30 19:11:02.523462'),
	(67, 67, true, NULL, '2026-11-30 19:11:02.523462'),
	(68, 68, true, NULL, '2026-11-30 19:11:02.523462'),
	(69, 69, true, NULL, '2026-11-30 19:11:02.523462'),
	(70, 70, true, NULL, '2026-11-30 19:11:02.523462'),
	(71, 71, true, NULL, '2026-11-30 19:11:02.523462'),
	(72, 72, true, NULL, '2026-11-30 19:11:02.523462'),
	(73, 73, true, NULL, '2026-11-30 19:11:02.523462'),
	(74, 74, true, NULL, '2026-11-30 19:11:02.523462'),
	(75, 75, true, NULL, '2026-11-30 19:11:02.523462'),
	(76, 76, true, NULL, '2026-11-30 19:11:02.523462'),
	(77, 77, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(78, 78, true, NULL, '2026-11-30 19:11:02.523462'),
	(79, 79, true, NULL, '2026-11-30 19:11:02.523462'),
	(80, 80, true, NULL, '2026-11-30 19:11:02.523462'),
	(81, 81, true, NULL, '2026-11-30 19:11:02.523462'),
	(82, 82, true, NULL, '2026-11-30 19:11:02.523462'),
	(83, 83, true, NULL, '2026-11-30 19:11:02.523462'),
	(84, 84, true, NULL, '2026-11-30 19:11:02.523462'),
	(85, 85, true, NULL, '2026-11-30 19:11:02.523462'),
	(86, 86, true, NULL, '2026-11-30 19:11:02.523462'),
	(87, 87, true, NULL, '2026-11-30 19:11:02.523462'),
	(88, 88, true, NULL, '2026-11-30 19:11:02.523462'),
	(89, 89, true, NULL, '2026-11-30 19:11:02.523462'),
	(90, 90, true, NULL, '2026-11-30 19:11:02.523462'),
	(91, 91, true, NULL, '2026-11-30 19:11:02.523462'),
	(92, 92, true, NULL, '2026-11-30 19:11:02.523462'),
	(93, 93, true, NULL, '2026-11-30 19:11:02.523462'),
	(94, 94, true, NULL, '2026-11-30 19:11:02.523462'),
	(95, 95, true, NULL, '2026-11-30 19:11:02.523462'),
	(96, 96, true, NULL, '2026-11-30 19:11:02.523462'),
	(97, 97, true, NULL, '2026-11-30 19:11:02.523462'),
	(98, 98, true, NULL, '2026-11-30 19:11:02.523462'),
	(99, 99, true, NULL, '2026-11-30 19:11:02.523462'),
	(100, 100, true, NULL, '2026-11-30 19:11:02.523462');
INSERT INTO public.validacao_pagamento (id, pedido_id, aprovado, motivo, data) VALUES
	(101, 101, true, NULL, '2026-11-30 19:11:02.523462'),
	(102, 102, true, NULL, '2026-11-30 19:11:02.523462'),
	(103, 103, true, NULL, '2026-11-30 19:11:02.523462'),
	(104, 104, true, NULL, '2026-11-30 19:11:02.523462'),
	(105, 105, true, NULL, '2026-11-30 19:11:02.523462'),
	(106, 106, true, NULL, '2026-11-30 19:11:02.523462'),
	(107, 107, true, NULL, '2026-11-30 19:11:02.523462'),
	(108, 108, true, NULL, '2026-11-30 19:11:02.523462'),
	(109, 109, true, NULL, '2026-11-30 19:11:02.523462'),
	(110, 110, true, NULL, '2026-11-30 19:11:02.523462'),
	(111, 111, true, NULL, '2026-11-30 19:11:02.523462'),
	(112, 112, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(113, 113, true, NULL, '2026-11-30 19:11:02.523462'),
	(114, 114, true, NULL, '2026-11-30 19:11:02.523462'),
	(115, 115, true, NULL, '2026-11-30 19:11:02.523462'),
	(116, 116, true, NULL, '2026-11-30 19:11:02.523462'),
	(117, 117, true, NULL, '2026-11-30 19:11:02.523462'),
	(118, 118, true, NULL, '2026-11-30 19:11:02.523462'),
	(119, 119, true, NULL, '2026-11-30 19:11:02.523462'),
	(120, 120, true, NULL, '2026-11-30 19:11:02.523462'),
	(121, 121, true, NULL, '2026-11-30 19:11:02.523462'),
	(122, 122, true, NULL, '2026-11-30 19:11:02.523462'),
	(123, 123, true, NULL, '2026-11-30 19:11:02.523462'),
	(124, 124, true, NULL, '2026-11-30 19:11:02.523462'),
	(125, 125, true, NULL, '2026-11-30 19:11:02.523462'),
	(126, 126, true, NULL, '2026-11-30 19:11:02.523462'),
	(127, 127, true, NULL, '2026-11-30 19:11:02.523462'),
	(128, 128, true, NULL, '2026-11-30 19:11:02.523462'),
	(129, 129, true, NULL, '2026-11-30 19:11:02.523462'),
	(130, 130, true, NULL, '2026-11-30 19:11:02.523462'),
	(131, 131, true, NULL, '2026-11-30 19:11:02.523462'),
	(132, 132, true, NULL, '2026-11-30 19:11:02.523462'),
	(133, 133, true, NULL, '2026-11-30 19:11:02.523462'),
	(134, 134, true, NULL, '2026-11-30 19:11:02.523462'),
	(135, 135, true, NULL, '2026-11-30 19:11:02.523462'),
	(136, 136, true, NULL, '2026-11-30 19:11:02.523462'),
	(137, 137, true, NULL, '2026-11-30 19:11:02.523462'),
	(138, 138, true, NULL, '2026-11-30 19:11:02.523462'),
	(139, 139, true, NULL, '2026-11-30 19:11:02.523462'),
	(140, 140, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(141, 141, true, NULL, '2026-11-30 19:11:02.523462'),
	(142, 142, true, NULL, '2026-11-30 19:11:02.523462'),
	(143, 143, true, NULL, '2026-11-30 19:11:02.523462'),
	(144, 144, true, NULL, '2026-11-30 19:11:02.523462'),
	(145, 145, true, NULL, '2026-11-30 19:11:02.523462'),
	(146, 146, true, NULL, '2026-11-30 19:11:02.523462'),
	(147, 147, true, NULL, '2026-11-30 19:11:02.523462'),
	(148, 148, true, NULL, '2026-11-30 19:11:02.523462'),
	(149, 149, true, NULL, '2026-11-30 19:11:02.523462'),
	(150, 150, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(151, 151, true, NULL, '2026-11-30 19:11:02.523462'),
	(152, 152, true, NULL, '2026-11-30 19:11:02.523462'),
	(153, 153, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462'),
	(154, 154, true, NULL, '2026-11-30 19:11:02.523462'),
	(155, 155, true, NULL, '2026-11-30 19:11:02.523462'),
	(156, 156, true, NULL, '2026-11-30 19:11:02.523462'),
	(157, 157, true, NULL, '2026-11-30 19:11:02.523462'),
	(158, 158, true, NULL, '2026-11-30 19:11:02.523462'),
	(159, 159, true, NULL, '2026-11-30 19:11:02.523462'),
	(160, 160, true, NULL, '2026-11-30 19:11:02.523462'),
	(161, 161, true, NULL, '2026-11-30 19:11:02.523462'),
	(162, 162, true, NULL, '2026-11-30 19:11:02.523462'),
	(163, 163, true, NULL, '2026-11-30 19:11:02.523462'),
	(164, 164, true, NULL, '2026-11-30 19:11:02.523462'),
	(165, 165, true, NULL, '2026-11-30 19:11:02.523462'),
	(166, 166, true, NULL, '2026-11-30 19:11:02.523462'),
	(167, 167, true, NULL, '2026-11-30 19:11:02.523462'),
	(168, 168, true, NULL, '2026-11-30 19:11:02.523462'),
	(169, 169, true, NULL, '2026-11-30 19:11:02.523462'),
	(170, 170, true, NULL, '2026-11-30 19:11:02.523462'),
	(171, 171, true, NULL, '2026-11-30 19:11:02.523462'),
	(172, 172, true, NULL, '2026-11-30 19:11:02.523462'),
	(173, 173, true, NULL, '2026-11-30 19:11:02.523462'),
	(174, 174, true, NULL, '2026-11-30 19:11:02.523462'),
	(175, 175, true, NULL, '2026-11-30 19:11:02.523462'),
	(176, 176, true, NULL, '2026-11-30 19:11:02.523462'),
	(177, 177, false, 'A operadora recusou o cartão final 0002.', '2026-11-30 19:11:02.523462');


--
-- Name: administrador_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.administrador_id_seq', 1, true);


--
-- Name: artista_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.artista_id_seq', 50, true);


--
-- Name: bandeira_cartao_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.bandeira_cartao_id_seq', 6, true);


--
-- Name: carrinho_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.carrinho_item_id_seq', 1, false);


--
-- Name: cartao_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.cartao_id_seq', 10, true);


--
-- Name: categoria_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.categoria_id_seq', 70, true);


--
-- Name: categoria_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.categoria_status_id_seq', 11, true);


--
-- Name: cidade_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.cidade_id_seq', 12, true);


--
-- Name: cliente_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.cliente_id_seq', 12, true);


--
-- Name: cupom_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.cupom_id_seq', 10, true);


--
-- Name: disco_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.disco_id_seq', 69, true);


--
-- Name: edicao_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.edicao_id_seq', 5, true);


--
-- Name: endereco_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.endereco_id_seq', 14, true);


--
-- Name: entrada_estoque_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.entrada_estoque_id_seq', 91, true);


--
-- Name: estado_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.estado_id_seq', 27, true);


--
-- Name: formato_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.formato_id_seq', 5, true);


--
-- Name: fornecedor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.fornecedor_id_seq', 6, true);


--
-- Name: genero_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.genero_id_seq', 3, true);


--
-- Name: gravadora_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.gravadora_id_seq', 55, true);


--
-- Name: grupo_precificacao_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.grupo_precificacao_id_seq', 5, true);


--
-- Name: interacao_assistente_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.interacao_assistente_id_seq', 50, true);


--
-- Name: item_pedido_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.item_pedido_id_seq', 204, true);


--
-- Name: log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.log_id_seq', 1248, true);


--
-- Name: motivo_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.motivo_status_id_seq', 2, true);


--
-- Name: notificacao_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.notificacao_id_seq', 1, false);


--
-- Name: operacao_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.operacao_log_id_seq', 3, true);


--
-- Name: pagamento_cartao_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pagamento_cartao_id_seq', 177, true);


--
-- Name: pedido_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pedido_id_seq', 177, true);


--
-- Name: seq_codigo_cliente; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_codigo_cliente', 12, true);


--
-- Name: seq_codigo_disco; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_codigo_disco', 69, true);


--
-- Name: status_pedido_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.status_pedido_id_seq', 9, true);


--
-- Name: sugestao_assistente_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.sugestao_assistente_id_seq', 80, true);


--
-- Name: telefone_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.telefone_id_seq', 12, true);


--
-- Name: tipo_cupom_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.tipo_cupom_id_seq', 2, true);


--
-- Name: tipo_telefone_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.tipo_telefone_id_seq', 3, true);


--
-- Name: treinamento_modelo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.treinamento_modelo_id_seq', 1, true);


--
-- Name: troca_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.troca_id_seq', 1, false);


--
-- Name: troca_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.troca_item_id_seq', 1, false);


--
-- Name: validacao_pagamento_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.validacao_pagamento_id_seq', 177, true);


--
-- PostgreSQL database dump complete
--



COMMIT;
