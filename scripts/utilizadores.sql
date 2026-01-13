DROP ROLE IF EXISTS 'Moderador';
CREATE ROLE 'Moderador';
DROP ROLE IF EXISTS 'Cliente';
CREATE ROLE 'Cliente';

GRANT INSERT, UPDATE ON BelaVoyage.Medalha TO 'Moderador';
GRANT INSERT ON BelaVoyage.Ganha TO 'Moderador';
GRANT DELETE ON BelaVoyage.Publicacao TO 'Moderador';
GRANT DELETE ON BelaVoyage.Viagem TO 'Moderador';
GRANT EXECUTE ON PROCEDURE BelaVoyage.AtribuirMedalha TO 'Moderador';
GRANT EXECUTE ON PROCEDURE BelaVoyage.EliminarConteudoInapropriado TO 'Moderador';

DROP USER IF EXISTS 'lucasferreira'@'localhost';
CREATE USER 'lucasferreira'@'localhost' IDENTIFIED BY 'Lucas#2025';
DROP USER IF EXISTS 'marisamota'@'localhost';
CREATE USER 'marisamota'@'localhost' IDENTIFIED BY 'Marisa#2025';
GRANT 'Moderador' TO 'lucasferreira'@'localhost';
GRANT 'Moderador' TO 'marisamota'@'localhost';

GRANT SELECT ON BelaVoyage.* TO 'Moderador';

GRANT INSERT ON BelaVoyage.Viagem TO 'Cliente';
GRANT INSERT ON BelaVoyage.Publicacao TO 'Cliente';
GRANT INSERT ON BelaVoyage.Fotografia TO 'Cliente';
GRANT INSERT ON BelaVoyage.Colecao TO 'Cliente';
GRANT INSERT ON BelaVoyage.Reage TO 'Cliente';
GRANT INSERT ON BelaVoyage.Segue TO 'Cliente';
GRANT EXECUTE ON PROCEDURE BelaVoyage.EditarMinhaPublicacao TO 'Cliente';
GRANT EXECUTE ON PROCEDURE BelaVoyage.RegistarViagem TO 'Cliente';
DROP USER IF EXISTS 'joaosantos'@'localhost';
CREATE USER 'joaosantos'@'localhost' IDENTIFIED BY 'JoaoSantos#2025';
DROP USER IF EXISTS 'anasilva'@'localhost';
CREATE USER 'anasilva'@'localhost' IDENTIFIED BY 'AnaSilva#2025';

GRANT SELECT ON BelaVoyage.Viagem TO 'Cliente';
GRANT SELECT ON BelaVoyage.Publicacao TO 'Cliente';
GRANT SELECT ON BelaVoyage.Fotografia TO 'Cliente';
GRANT SELECT ON BelaVoyage.Medalha TO 'Cliente';
GRANT SELECT ON BelaVoyage.Colecao TO 'Cliente';
GRANT SELECT ON BelaVoyage.Reage TO 'Cliente';

SET DEFAULT ROLE 'Moderador' TO 'lucasferreira'@'localhost';
SET DEFAULT ROLE 'Moderador' TO 'marisamota'@'localhost';
SET DEFAULT ROLE 'Cliente' TO 'joaosantos'@'localhost';
SET DEFAULT ROLE 'Cliente' TO 'anasilva'@'localhost';