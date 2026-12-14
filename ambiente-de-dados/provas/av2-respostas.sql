# Soluções registradas na prova de AV2

USE bd_vendas;


# Questao 01

UPDATE produto

SET Preco = Preco * 1.10;


# Questao 2 - OK

SELECT
    s.idstatus AS IDStatus,
    s.Descricao AS StatusPedido,

    COUNT(p.idpedido) AS TotalPedidos

FROM status AS s

LEFT JOIN pedido AS p
    ON s.idstatus = p.status_idstatus

GROUP BY s.idstatus, s.Descricao

ORDER BY TotalPedidos DESC;


# Questao 3 - OK

SELECT
    c.Nome AS Cliente,
    pr.Nome AS Produto,
    pp.Quantidade AS Quantidade

FROM pedido AS p

INNER JOIN cliente AS c
    ON p.cliente_idcliente = c.idcliente

INNER JOIN pedido_has_produto AS pp
    ON p.idpedido = pp.pedido_idpedido

INNER JOIN produto AS pr
    ON pp.produto_idproduto = pr.idproduto

ORDER BY c.Nome, pr.Nome;


# Questao 4


# Questao 5 - OK

SELECT DISTINCT
    c.idcliente AS IDCliente,
    c.Nome AS Cliente

FROM cliente AS c

INNER JOIN pedido AS p
    ON c.idcliente = p.cliente_idcliente

WHERE p.ValorTotalpedido > (

    SELECT AVG(ValorTotalpedido)

    FROM pedido
)

ORDER BY c.Nome;
