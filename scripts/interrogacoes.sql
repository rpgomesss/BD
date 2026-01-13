-- RM1
SELECT U.Nome, ROUND(AVG(R.Avaliacao), 1) AS MediaAvaliacao
FROM Utilizador U
JOIN Publicacao P ON U.Id = P.Utilizador_Id
LEFT JOIN Reage R ON P.Id = R.Publicacao_Id
GROUP BY U.Id
ORDER BY U.Nome ASC;

-- RM2
SELECT U.Nome,
(
(SELECT COUNT(*) FROM Viagem V WHERE V.Utilizador_Id = U.Id
AND YEAR(V.DataInicial) = 2025) +
(SELECT COUNT(*) FROM Publicacao P WHERE P.Utilizador_Id = U.Id​
AND YEAR(V.DataInicial) = 2025)
) AS ScoreInteracao
FROM Utilizador U
ORDER BY ScoreInteracao DESC
LIMIT 5;

-- RM3
SELECT Id, Titulo, DataInicial, Pais
FROM Viagem
WHERE Utilizador_Id = 1;

-- RM4
SELECT V.Titulo, V.Pais, V.DataInicial, U.Nome AS Criador
FROM Viagem V
JOIN Utilizador U ON V.Utilizador_Id = U.Id
WHERE YEAR(V.DataInicial) = 2024;

-- RM5
SELECT P.Descricao, P.Data, P.Cidade
FROM Publicacao P
JOIN Viagem V ON P.Viagem_Id = V.Id
WHERE V.Pais = ‘Portugal’
ORDER BY P.Data DESC;

-- RM6
SELECT U.Nome, COUNT(V.Id) AS TotalViagens
FROM Utilizador U
JOIN Viagem V ON U.Id = V.Utilizador_Id
GROUP BY U.Id
ORDER BY TotalViagens DESC​
LIMIT 10;

-- RM7
SELECT Pais, SUM(TotalViagens) AS ViagensNoPeriodo
FROM EstatisticaDestinosAnual
WHERE Ano BETWEEN 2023 AND 2025
GROUP BY Pais
ORDER BY ViagensNoPeriodo DESC
LIMIT 10;

-- RM8
SELECT U.Nome, COUNT(S.Seguidor_Id) AS NumeroSeguidores
FROM Utilizador U
JOIN Segue S ON U.Id = S.Utilizador_Id
GROUP BY U.Id
ORDER BY NumeroSeguidores DESC
LIMIT 3;

-- RM9
SELECT C.Titulo AS NomeColecao, COUNT(P.Viagem_Id) AS QtdViagens
FROM Colecao C
LEFT JOIN Possui P ON C.Id = P.Colecao_Id
WHERE C.Utilizador_Id = 1
GROUP BY C.Id;

-- RM10
SELECT M.Nome AS Medalha, M.Descricao, G.Codigo_Promocional
FROM Ganha G
JOIN Medalha M ON G.Medalha_Id = M.Id
WHERE G.Utilizador_Id = 1;