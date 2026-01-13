CREATE VIEW DetalhesPublicacao AS
SELECT p.Id AS PublicacaoID, p.Data, p.Descricao, p.Cidade,
u.Nome AS NomeAutor, v.Titulo AS TituloViagem
FROM Publicacao p
INNER JOIN Utilizador u ON p.Utilizador_Id = u.Id
INNER JOIN Viagem v ON p.Viagem_Id = v.Id

CREATE VIEW EstatisticaDestinosAnual AS
SELECT YEAR(DataInicial) AS Ano, Pais, COUNT(Id) AS TotalViagens
FROM Viagem
GROUP BY YEAR(DataInicial), Pais;

CREATE VIEW MinhasMedalhas AS
SELECT u.Id AS UtilizadorID, u.Nome AS Utilizador, m.Nome AS Medalha,
m.Descricao, g.Codigo_Promocional
FROM Ganha g
INNER JOIN Utilizador u ON g.Utilizador_Id = u.Id
INNER JOIN Medalha m ON g.Medalha_Id = m.Id