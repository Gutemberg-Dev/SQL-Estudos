--DESAFIO 17

--OBJETIVO: Qual cliente realizou a maior quantidade de compras?

--Conceitos utilizados: SELECT, FROM, JOIN, ON, COUNT, GROUP BY, HAVING, MAX e subconsulta.

SELECT c.nome AS nome_cliente,
       COUNT(v.id_venda) AS quantidade_de_compras
FROM clientes AS c
JOIN vendas AS v
  ON c.id_clientes = v.id_cliente
GROUP BY c.id_clientes, c.nome
HAVING COUNT(v.id_venda) = (
    SELECT MAX(total)
    FROM (
        SELECT COUNT(*) AS total
        FROM vendas
        GROUP BY id_cliente
    ) AS compras_por_cliente
);
