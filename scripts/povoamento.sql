USE BelaVoyage;

-- -----------------------------------------------------
-- Obter IDs máximos
-- -----------------------------------------------------
SET @ultimoUtilizadorId = (SELECT COALESCE(MAX(Id), 0) FROM Utilizador);
SET @ultimaMedalhaId   = (SELECT COALESCE(MAX(Id), 0) FROM Medalha);
SET @ultimaColecaoId   = (SELECT COALESCE(MAX(Id), 0) FROM Colecao);
SET @ultimaViagemId    = (SELECT COALESCE(MAX(Id), 0) FROM Viagem);
SET @ultimaPublicacaoId= (SELECT COALESCE(MAX(Id), 0) FROM Publicacao);
SET @ultimaFotografiaId= (SELECT COALESCE(MAX(Id), 0) FROM Fotografia);

-- -----------------------------------------------------
-- Inserir Utilizadores
-- -----------------------------------------------------
INSERT INTO Utilizador (Id, Nome, Email, Contacto, Funcao, Localidade, Rua, Codigo_Postal) VALUES
(@ultimoUtilizadorId + 1, 'Ana Silva', 'ana.silva@email.com', 912345678, 'Viajante', 'Lisboa', 'Rua das Flores', '1200-123'),
(@ultimoUtilizadorId + 2, 'João Santos', 'joao.santos@email.com', 923456789, 'Fotógrafo', 'Porto', 'Avenida Central', '4000-456'),
(@ultimoUtilizadorId + 3, 'Maria Costa', 'maria.costa@email.com', 934567890, 'Blogger', 'Coimbra', 'Rua Alta', '3000-789'),
(@ultimoUtilizadorId + 4, 'Pedro Oliveira', 'pedro.oliveira@email.com', 945678901, 'Aventureiro', 'Faro', 'Rua do Mar', '8000-012'),
(@ultimoUtilizadorId + 5, 'Sofia Rodrigues', 'sofia.rodrigues@email.com', 956789012, 'Viajante', 'Braga', 'Praça da República', '4700-345'),
(@ultimoUtilizadorId + 6, 'Carlos Ferreira', 'carlos.ferreira@email.com', 967890123, 'Explorador', 'Aveiro', 'Rua dos Canais', '3800-678'),
(@ultimoUtilizadorId + 7, 'Beatriz Almeida', 'beatriz.almeida@email.com', 978901234, 'Fotógrafa', 'Viseu', 'Rua Direita', '3500-901'),
(@ultimoUtilizadorId + 8, 'Miguel Pereira', 'miguel.pereira@email.com', 989012345, 'Viajante', 'Setúbal', 'Avenida Luísa Todi', '2900-234'),
(@ultimoUtilizadorId + 9, 'Inês Martins', 'ines.martins@email.com', 910123456, 'Blogger', 'Évora', 'Praça do Giraldo', '7000-567'),
(@ultimoUtilizadorId + 10,'Rui Carvalho','rui.carvalho@email.com',921234567,'Aventureiro','Funchal','Rua da Sé','9000-890');

-- -----------------------------------------------------
-- Inserir Medalhas (SIMPLIFICADAS – 5)
-- -----------------------------------------------------
INSERT INTO Medalha (Id, Nome, Descricao) VALUES
(@ultimaMedalhaId + 1, 'Primeira Viagem', 'Registou pelo menos 1 viagem'),
(@ultimaMedalhaId + 2, 'Viajante Ativo', 'Registou pelo menos 3 viagens'),
(@ultimaMedalhaId + 3, 'Fotógrafo', 'Publicou pelo menos 5 fotografias'),
(@ultimaMedalhaId + 4, 'Criador de Conteúdo', 'Publicou pelo menos 5 publicações'),
(@ultimaMedalhaId + 5, 'Influencer', 'Tem pelo menos 3 seguidores');

-- -----------------------------------------------------
-- Inserir Ganha (REQUISITOS VERIFICADOS + CÓDIGO GERADO)
-- -----------------------------------------------------
INSERT INTO Ganha (Utilizador_Id, Medalha_Id, Codigo_Promocional) VALUES
-- Primeira Viagem
(@ultimoUtilizadorId + 1, @ultimaMedalhaId + 1, CONCAT('PRIMEIRA_VIAGEM_', FLOOR(1000 + RAND()*9000))),
(@ultimoUtilizadorId + 2, @ultimaMedalhaId + 1, CONCAT('PRIMEIRA_VIAGEM_', FLOOR(1000 + RAND()*9000))),
(@ultimoUtilizadorId + 3, @ultimaMedalhaId + 1, CONCAT('PRIMEIRA_VIAGEM_', FLOOR(1000 + RAND()*9000))),

-- Influencer (≥ 3 seguidores)
(@ultimoUtilizadorId + 1, @ultimaMedalhaId + 5, CONCAT('INFLUENCER_', FLOOR(1000 + RAND()*9000))),
(@ultimoUtilizadorId + 2, @ultimaMedalhaId + 5, CONCAT('INFLUENCER_', FLOOR(1000 + RAND()*9000)));

-- -----------------------------------------------------
-- Inserir Coleções
-- -----------------------------------------------------
INSERT INTO Colecao (Id, Titulo, Data, Utilizador_Id) VALUES
(@ultimaColecaoId + 1, 'Europa 2024', '2024-01-15 10:00:00', @ultimoUtilizadorId + 1),
(@ultimaColecaoId + 2, 'Praias Paradisíacas', '2024-02-20 14:30:00', @ultimoUtilizadorId + 2),
(@ultimaColecaoId + 3, 'Cidades Históricas', '2024-03-10 09:15:00', @ultimoUtilizadorId + 3),
(@ultimaColecaoId + 4, 'Aventuras na Ásia', '2024-04-05 16:45:00', @ultimoUtilizadorId + 4),
(@ultimaColecaoId + 5, 'Verão 2024', '2024-06-01 11:20:00', @ultimoUtilizadorId + 5),
(@ultimaColecaoId + 6, 'Roadtrip América', '2024-07-12 13:00:00', @ultimoUtilizadorId + 6),
(@ultimaColecaoId + 7, 'Gastronomia Mundial', '2024-08-22 15:30:00', @ultimoUtilizadorId + 7),
(@ultimaColecaoId + 8, 'Natureza Selvagem', '2024-09-14 08:45:00', @ultimoUtilizadorId + 8),
(@ultimaColecaoId + 9, 'Cultura e Arte', '2024-10-03 12:10:00', @ultimoUtilizadorId + 9),
(@ultimaColecaoId + 10, 'Inverno na Europa', '2024-11-18 17:20:00', @ultimoUtilizadorId + 10);

-- -----------------------------------------------------
-- Inserir Viagens
-- -----------------------------------------------------
INSERT INTO Viagem (Id, DataInicial, DataFinal, Titulo, Pais, Descricao, Utilizador_Id) VALUES
(@ultimaViagemId + 1, '2024-01-10 08:00:00', '2024-01-20 18:00:00', 'Paris Romântica', 'França', 'Descobrir a Cidade Luz', @ultimoUtilizadorId + 1),
(@ultimaViagemId + 2, '2024-02-15 10:00:00', '2024-02-25 20:00:00', 'Algarve Dourado', 'Portugal', 'Praias e sol português', @ultimoUtilizadorId + 2),
(@ultimaViagemId + 3, '2024-03-05 07:30:00', '2024-03-15 19:30:00', 'Roma Antiga', 'Itália', 'História e cultura italiana', @ultimoUtilizadorId + 3),
(@ultimaViagemId + 4, '2024-04-01 09:00:00', '2024-04-12 21:00:00', 'Tóquio Futurista', 'Japão', 'Tecnologia e tradição', @ultimoUtilizadorId + 4),
(@ultimaViagemId + 5, '2024-05-20 11:00:00', '2024-05-30 22:00:00', 'Barcelona Vibrante', 'Espanha', 'Arte e arquitetura de Gaudí', @ultimoUtilizadorId + 5),
(@ultimaViagemId + 6, '2024-06-10 06:00:00', '2024-06-25 18:00:00', 'Nova York', 'Estados Unidos', 'A cidade que nunca dorme', @ultimoUtilizadorId + 6),
(@ultimaViagemId + 7, '2024-07-15 08:30:00', '2024-07-28 20:30:00', 'Tailândia Exótica', 'Tailândia', 'Templos e praias paradisíacas', @ultimoUtilizadorId + 7),
(@ultimaViagemId + 8, '2024-08-05 10:00:00', '2024-08-18 19:00:00', 'Islândia Mágica', 'Islândia', 'Natureza deslumbrante', @ultimoUtilizadorId + 8),
(@ultimaViagemId + 9, '2024-09-01 09:30:00', '2024-09-14 21:30:00', 'Grécia Clássica', 'Grécia', 'Berço da civilização ocidental', @ultimoUtilizadorId + 9),
(@ultimaViagemId + 10, '2024-10-12 07:00:00', '2024-10-26 18:00:00', 'Marrocos Encantador', 'Marrocos', 'Cores e sabores do Norte de África', @ultimoUtilizadorId + 10);

-- -----------------------------------------------------
-- Inserir Possui (Coleção possui Viagem)
-- -----------------------------------------------------
INSERT INTO Possui (Colecao_Id, Viagem_Id) VALUES
(@ultimaColecaoId + 1, @ultimaViagemId + 1),
(@ultimaColecaoId + 1, @ultimaViagemId + 3),
(@ultimaColecaoId + 1, @ultimaViagemId + 5),
(@ultimaColecaoId + 2, @ultimaViagemId + 2),
(@ultimaColecaoId + 2, @ultimaViagemId + 7),
(@ultimaColecaoId + 3, @ultimaViagemId + 3),
(@ultimaColecaoId + 3, @ultimaViagemId + 9),
(@ultimaColecaoId + 4, @ultimaViagemId + 4),
(@ultimaColecaoId + 4, @ultimaViagemId + 7),
(@ultimaColecaoId + 5, @ultimaViagemId + 2),
(@ultimaColecaoId + 5, @ultimaViagemId + 5),
(@ultimaColecaoId + 6, @ultimaViagemId + 6),
(@ultimaColecaoId + 7, @ultimaViagemId + 7),
(@ultimaColecaoId + 8, @ultimaViagemId + 8),
(@ultimaColecaoId + 9, @ultimaViagemId + 9),
(@ultimaColecaoId + 10, @ultimaViagemId + 1);

-- -----------------------------------------------------
-- Inserir Publicações
-- -----------------------------------------------------
INSERT INTO Publicacao (Id, Data, Descricao, Cidade, Localidade, Utilizador_Id, Viagem_Id) VALUES
(@ultimaPublicacaoId + 1, '2024-01-12 14:30:00', 'Torre Eiffel ao pôr do sol', 'Paris', 'Torre Eiffel', @ultimoUtilizadorId + 1, @ultimaViagemId + 1),
(@ultimaPublicacaoId + 2, '2024-01-14 16:20:00', 'Museu do Louvre', 'Paris', 'Louvre', @ultimoUtilizadorId + 1, @ultimaViagemId + 1),
(@ultimaPublicacaoId + 3, '2024-02-18 11:00:00', 'Praia da Marinha', 'Lagoa', 'Algarve', @ultimoUtilizadorId + 2, @ultimaViagemId + 2),
(@ultimaPublicacaoId + 4, '2024-03-08 09:45:00', 'Coliseu Romano', 'Roma', 'Centro Histórico', @ultimoUtilizadorId + 3, @ultimaViagemId + 3),
(@ultimaPublicacaoId + 5, '2024-04-05 18:30:00', 'Cruzamento de Shibuya', 'Tóquio', 'Shibuya', @ultimoUtilizadorId + 4, @ultimaViagemId + 4),
(@ultimaPublicacaoId + 6, '2024-05-23 13:15:00', 'Sagrada Família', 'Barcelona', 'Eixample', @ultimoUtilizadorId + 5, @ultimaViagemId + 5),
(@ultimaPublicacaoId + 7, '2024-06-15 08:00:00', 'Estátua da Liberdade', 'Nova York', 'Liberty Island', @ultimoUtilizadorId + 6, @ultimaViagemId + 6),
(@ultimaPublicacaoId + 8, '2024-07-20 17:45:00', 'Templo Wat Arun', 'Bangkok', 'Thonburi', @ultimoUtilizadorId + 7, @ultimaViagemId + 7),
(@ultimaPublicacaoId + 9, '2024-08-10 12:30:00', 'Cascata Seljalandsfoss', 'Vik', 'Sul da Islândia', @ultimoUtilizadorId + 8, @ultimaViagemId + 8),
(@ultimaPublicacaoId + 10, '2024-09-07 15:00:00', 'Acrópole de Atenas', 'Atenas', 'Centro Histórico', @ultimoUtilizadorId + 9, @ultimaViagemId + 9),
(@ultimaPublicacaoId + 11, '2024-10-15 10:20:00', 'Medina de Marrakech', 'Marrakech', 'Medina', @ultimoUtilizadorId + 10, @ultimaViagemId + 10),
(@ultimaPublicacaoId + 12, '2024-02-20 16:00:00', 'Pôr do sol em Benagil', 'Lagoa', 'Benagil', @ultimoUtilizadorId + 2, @ultimaViagemId + 2),
(@ultimaPublicacaoId + 13, '2024-03-11 11:30:00', 'Fontana di Trevi', 'Roma', 'Centro', @ultimoUtilizadorId + 3, @ultimaViagemId + 3),
(@ultimaPublicacaoId + 14, '2024-06-18 19:00:00', 'Times Square à noite', 'Nova York', 'Manhattan', @ultimoUtilizadorId + 6, @ultimaViagemId + 6),
(@ultimaPublicacaoId + 15, '2024-09-10 14:00:00', 'Santorini sunset', 'Santorini', 'Oia', @ultimoUtilizadorId + 9, @ultimaViagemId + 9);

-- -----------------------------------------------------
-- Inserir Reações
-- -----------------------------------------------------
INSERT INTO Reage (Utilizador_Id, Publicacao_Id, Avaliacao, Comentario) VALUES
(@ultimoUtilizadorId + 2, @ultimaPublicacaoId + 1, 5, 'Linda fotografia!'),
(@ultimoUtilizadorId + 3, @ultimaPublicacaoId + 1, 5, 'Que vista incrível'),
(@ultimoUtilizadorId + 1, @ultimaPublicacaoId + 3, 5, 'Quero muito visitar!'),
(@ultimoUtilizadorId + 4, @ultimaPublicacaoId + 3, 4, 'Praia maravilhosa'),
(@ultimoUtilizadorId + 5, @ultimaPublicacaoId + 4, 5, 'História viva'),
(@ultimoUtilizadorId + 2, @ultimaPublicacaoId + 5, 5, 'Que experiência única'),
(@ultimoUtilizadorId + 7, @ultimaPublicacaoId + 6, 5, 'Gaudí é um génio'),
(@ultimoUtilizadorId + 8, @ultimaPublicacaoId + 7, 4, 'Icónico!'),
(@ultimoUtilizadorId + 9, @ultimaPublicacaoId + 8, 5, 'Que templo magnífico'),
(@ultimoUtilizadorId + 10, @ultimaPublicacaoId + 9, 5, 'Natureza selvagem'),
(@ultimoUtilizadorId + 1, @ultimaPublicacaoId + 10, 5, 'Berço da democracia'),
(@ultimoUtilizadorId + 3, @ultimaPublicacaoId + 11, 4, 'Cores vibrantes'),
(@ultimoUtilizadorId + 6, @ultimaPublicacaoId + 4, 5, 'Preciso ir a Roma'),
(@ultimoUtilizadorId + 4, @ultimaPublicacaoId + 7, 5, 'NYC é incrível'),
(@ultimoUtilizadorId + 5, @ultimaPublicacaoId + 9, 4, 'Paisagem de sonho');

-- -----------------------------------------------------
-- Inserir Fotografias
-- -----------------------------------------------------
INSERT INTO Fotografia (Id, Publicacao_Id, Fotografia) VALUES
(@ultimaFotografiaId + 1, @ultimaPublicacaoId + 1, 'torre_eiffel_01.jpg'),
(@ultimaFotografiaId + 2, @ultimaPublicacaoId + 1, 'torre_eiffel_02.jpg'),
(@ultimaFotografiaId + 3, @ultimaPublicacaoId + 2, 'louvre_01.jpg'),
(@ultimaFotografiaId + 4, @ultimaPublicacaoId + 3, 'praia_marinha_01.jpg'),
(@ultimaFotografiaId + 5, @ultimaPublicacaoId + 3, 'praia_marinha_02.jpg'),
(@ultimaFotografiaId + 6, @ultimaPublicacaoId + 3, 'praia_marinha_03.jpg'),
(@ultimaFotografiaId + 7, @ultimaPublicacaoId + 4, 'coliseu_01.jpg'),
(@ultimaFotografiaId + 8, @ultimaPublicacaoId + 5, 'shibuya_01.jpg'),
(@ultimaFotografiaId + 9, @ultimaPublicacaoId + 6, 'sagrada_familia_01.jpg'),
(@ultimaFotografiaId + 10, @ultimaPublicacaoId + 6, 'sagrada_familia_02.jpg'),
(@ultimaFotografiaId + 11, @ultimaPublicacaoId + 7, 'estatua_liberdade_01.jpg'),
(@ultimaFotografiaId + 12, @ultimaPublicacaoId + 8, 'wat_arun_01.jpg'),
(@ultimaFotografiaId + 13, @ultimaPublicacaoId + 9, 'seljalandsfoss_01.jpg'),
(@ultimaFotografiaId + 14, @ultimaPublicacaoId + 9, 'seljalandsfoss_02.jpg'),
(@ultimaFotografiaId + 15, @ultimaPublicacaoId + 10, 'acropole_01.jpg'),
(@ultimaFotografiaId + 16, @ultimaPublicacaoId + 11, 'marrakech_01.jpg'),
(@ultimaFotografiaId + 17, @ultimaPublicacaoId + 12, 'benagil_01.jpg'),
(@ultimaFotografiaId + 18, @ultimaPublicacaoId + 13, 'trevi_01.jpg'),
(@ultimaFotografiaId + 19, @ultimaPublicacaoId + 14, 'times_square_01.jpg'),
(@ultimaFotografiaId + 20, @ultimaPublicacaoId + 15, 'santorini_01.jpg');

-- -----------------------------------------------------
-- Inserir Seguidores
-- -----------------------------------------------------
INSERT INTO Segue (Utilizador_Id, Seguidor_Id) VALUES
(@ultimoUtilizadorId + 1, @ultimoUtilizadorId + 2),
(@ultimoUtilizadorId + 1, @ultimoUtilizadorId + 3),
(@ultimoUtilizadorId + 1, @ultimoUtilizadorId + 4),
(@ultimoUtilizadorId + 2, @ultimoUtilizadorId + 1),
(@ultimoUtilizadorId + 2, @ultimoUtilizadorId + 5),
(@ultimoUtilizadorId + 3, @ultimoUtilizadorId + 1),
(@ultimoUtilizadorId + 3, @ultimoUtilizadorId + 6),
(@ultimoUtilizadorId + 4, @ultimoUtilizadorId + 1),
(@ultimoUtilizadorId + 4, @ultimoUtilizadorId + 7),
(@ultimoUtilizadorId + 5, @ultimoUtilizadorId + 2),
(@ultimoUtilizadorId + 5, @ultimoUtilizadorId + 8),
(@ultimoUtilizadorId + 6, @ultimoUtilizadorId + 3),
(@ultimoUtilizadorId + 6, @ultimoUtilizadorId + 9),
(@ultimoUtilizadorId + 7, @ultimoUtilizadorId + 4),
(@ultimoUtilizadorId + 7, @ultimoUtilizadorId + 10),
(@ultimoUtilizadorId + 8, @ultimoUtilizadorId + 5),
(@ultimoUtilizadorId + 9, @ultimoUtilizadorId + 6),
(@ultimoUtilizadorId + 10, @ultimoUtilizadorId + 7),
(@ultimoUtilizadorId + 1, @ultimoUtilizadorId + 8),
(@ultimoUtilizadorId + 2, @ultimoUtilizadorId + 9);