-- FUNÇÃO: Avaliação geral das publicações de um utilizador
DELIMITER $$

CREATE FUNCTION fn_avaliacao_geral_utilizador(
    p_utilizador_id INT
)
RETURNS DECIMAL(3,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE media DECIMAL(3,2);

    SELECT AVG(r.Avaliacao)
    INTO media
    FROM Reage r
    INNER JOIN Publicacao p
        ON r.Publicacao_Id = p.Id
    WHERE p.Utilizador_Id = p_utilizador_id;

    RETURN IFNULL(media, 0.00);
END$$

DELIMITER ;

-- FUNÇÃO: Número de publicações de uma viagem
DELIMITER $$

CREATE FUNCTION fn_num_publicacoes_viagem(
    p_viagem_id INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM Publicacao
    WHERE Viagem_Id = p_viagem_id;

    RETURN total;
END$$

DELIMITER ;

-- FUNÇÃO: Número de viagens de um utilizador
DELIMITER $$

CREATE FUNCTION fn_num_viagens_utilizador(
    p_utilizador_id INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM Viagem
    WHERE Utilizador_Id = p_utilizador_id;

    RETURN total;
END$$

DELIMITER ;

-- FUNÇÃO: Número de seguidores de um utilizador
DELIMITER $$

CREATE FUNCTION fn_num_seguidores_utilizador(
    p_utilizador_id INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM Segue
    WHERE Utilizador_Id = p_utilizador_id;

    RETURN total;
END$$

DELIMITER ;
