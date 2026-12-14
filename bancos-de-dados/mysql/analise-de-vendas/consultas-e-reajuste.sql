# Reajuste de preços e consultas de vendas

USE bd_vendas;



UPDATE produto

SET Preco = Preco * 1.10;



SELECT
    s.idstatus AS IDStatus,
    s.Descricao AS StatusPedido,

    COUNT(p.idpedido) AS TotalPedidos

FROM status AS s

LEFT JOIN pedido AS p
    ON s.idstatus = p.status_idstatus

GROUP BY s.idstatus, s.Descricao

ORDER BY TotalPedidos DESC;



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
