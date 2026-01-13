-- PROCEDIMENTO: Seguir um utilizador
DELIMITER $$

CREATE PROCEDURE sp_seguir_utilizador(
    IN p_utilizador_id INT,
    IN p_seguidor_id INT
)
BEGIN
    DECLARE ja_segue INT;

    SELECT COUNT(*)
    INTO ja_segue
    FROM Segue
    WHERE Utilizador_Id = p_utilizador_id
      AND Seguidor_Id = p_seguidor_id;

    IF ja_segue > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Já está a seguir este utilizador';
    ELSE
        INSERT INTO Segue (Utilizador_Id, Seguidor_Id)
        VALUES (p_utilizador_id, p_seguidor_id);
    END IF;
END$$

DELIMITER ;

-- PROCEDIMENTO: Deixar de seguir um utilizador
DELIMITER $$

CREATE PROCEDURE sp_deixar_seguir_utilizador(
    IN p_utilizador_id INT,
    IN p_seguidor_id INT
)
BEGIN
    DELETE FROM Segue
    WHERE Utilizador_Id = p_utilizador_id
      AND Seguidor_Id = p_seguidor_id;
END$$

DELIMITER ;

-- PROCEDIMENTO: Eliminar uma coleção (assume-se validação de permissões ao nível da aplicação)
DELIMITER $$

CREATE PROCEDURE sp_eliminar_colecao(
    IN p_colecao_id INT
)
BEGIN
    DELETE FROM Possui
    WHERE Colecao_Id = p_colecao_id;

    DELETE FROM Colecao
    WHERE Id = p_colecao_id;
END$$

DELIMITER ;

-- PROCEDIMENTO: Atribuir medalha a um utilizador (executável apenas por moderadores)
DELIMITER $$

CREATE PROCEDURE sp_atribuir_medalha(
    IN p_utilizador_id INT,
    IN p_medalha_id INT
)
BEGIN
    DECLARE ja_possui INT;

    SELECT COUNT(*)
    INTO ja_possui
    FROM Ganha
    WHERE Utilizador_Id = p_utilizador_id
      AND Medalha_Id = p_medalha_id;

    IF ja_possui > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'O utilizador já possui esta medalha';
    ELSE
        INSERT INTO Ganha (Utilizador_Id, Medalha_Id, Codigo_Promocional)
        VALUES (p_utilizador_id, p_medalha_id, '');
    END IF;
END$$

DELIMITER ;