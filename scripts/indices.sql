-- Utilizado em: RM1
CREATE INDEX idx_utilizador_nome ON Utilizador (Nome);
-- Utilizado em: RM1, RM2
CREATE INDEX idx_publicacao_utilizador ON Publicacao (Utilizador_Id);
-- Utilizado em: RM1
CREATE INDEX idx_reage_publicacao ON Reage (Publicacao_Id);
-- Utilizado em: RM2, RM3, RM6
CREATE INDEX idx_viagem_utilizador ON Viagem (Utilizador_Id);
-- Utilizado em: RM4, RM7
CREATE INDEX idx_viagem_data ON Viagem (DataInicial);
-- Utilizado em: RM7
CREATE INDEX idx_viagem_pais_data ON Viagem (Pais, DataInicial);
-- Utilizado em: RM5
CREATE INDEX idx_publicacao_local_data ON Publicacao (Localidade, Data);
-- Utilizado em: RM8
CREATE INDEX idx_segue_utilizador ON Segue (Utilizador_Id);
-- Utilizado em: RM9
CREATE INDEX idx_colecao_utilizador ON Colecao (Utilizador_Id);
-- Utilizado em: RM9
CREATE INDEX idx_possui_colecao ON Possui (Colecao_Id);
-- Utilizado em: RM10
CREATE INDEX idx_ganha_utilizador_medalha ON Ganha (Utilizador_Id, Medalha_Id);
