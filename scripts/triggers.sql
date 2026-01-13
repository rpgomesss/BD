-- TRIGGER: Impedir que um utilizador se siga a si próprio
DELIMITER $$

CREATE TRIGGER tr_impedir_auto_seguimento
BEFORE INSERT ON Segue
FOR EACH ROW
BEGIN
    IF NEW.Utilizador_Id = NEW.Seguidor_Id THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Um utilizador não pode seguir-se a si próprio';
    END IF;
END$$

DELIMITER ;

-- TRIGGER: Geração automática de código promocional quando um utilizador ganha uma medalha
DELIMITER $$

CREATE TRIGGER tr_gerar_codigo_promocional
BEFORE INSERT ON Ganha
FOR EACH ROW
BEGIN
    DECLARE codigo VARCHAR(45);
    DECLARE nome_medalha VARCHAR(45);

    SELECT Nome
    INTO nome_medalha
    FROM Medalha
    WHERE Id = NEW.Medalha_Id;

    SET codigo = CONCAT(
        UPPER(SUBSTRING(REPLACE(nome_medalha, ' ', ''), 1, 5)),
        '_',
        NEW.Utilizador_Id,
        '_',
        UNIX_TIMESTAMP()
    );

    SET NEW.Codigo_Promocional = codigo;
END$$

DELIMITER ;
