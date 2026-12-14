
-- ============================================================
-- TRABALHO AV2 - SUBCONSULTAS
-- QUESTÕES 1 A 4
-- ============================================================

-- Seleciona o banco de dados.
USE bd_vendas;


-- ============================================================
-- QUESTÃO 1
-- Produtos com preço acima da média de todos os produtos.
-- ============================================================

-- Seleciona os produtos com preço superior à média.
SELECT
    p.idproduto AS IDProduto, -- Identificador do produto.
    p.Nome AS Produto,        -- Nome do produto.
    p.Preco AS Preco          -- Preço do produto.

-- Consulta a tabela de produtos.
FROM produto AS p

-- Compara o preço com a média geral.
WHERE p.Preco > (
    -- Calcula a média dos preços cadastrados.
    SELECT AVG(Preco)
    FROM produto
)

-- Organiza do produto mais caro para o mais barato.
ORDER BY p.Preco DESC;


-- ============================================================
-- QUESTÃO 2
-- Listar os clientes que realizaram pelo menos um pedido.
-- ============================================================

-- Seleciona os clientes que possuem pedidos.
SELECT
    c.idcliente AS IDCliente, -- Identificador do cliente.
    c.Nome AS Cliente         -- Nome do cliente.

-- Consulta a tabela de clientes.
FROM cliente AS c

-- Verifica se existe pelo menos um pedido do cliente.
WHERE EXISTS (
    -- Procura um pedido associado ao cliente atual.
    SELECT 1
    FROM pedido AS p
    -- Relaciona o pedido ao cliente da consulta externa.
    WHERE p.cliente_idcliente = c.idcliente
)

-- Organiza os clientes em ordem alfabética.
ORDER BY c.Nome;


-- ============================================================
-- QUESTÃO 3
-- Número de cada pedido e produto mais caro vendido nele.
-- ============================================================

-- Seleciona o pedido e o produto de maior preço unitário.
SELECT
    pp.pedido_idpedido AS Pedido, -- Identificador do pedido.
    pr.Nome AS ProdutoMaisCaro,  -- Nome do produto.
    pp.PrecoUnitario AS PrecoVenda -- Preço registrado na venda.

-- Começa pelos itens dos pedidos.
FROM pedido_has_produto AS pp

-- Recupera o nome do produto correspondente.
INNER JOIN produto AS pr
    -- Relaciona o item ao produto.
    ON pp.produto_idproduto = pr.idproduto

-- Calcula o maior preço uma vez por pedido e mantém todos os itens empatados.
INNER JOIN (
    SELECT pedido_idpedido, MAX(PrecoUnitario) AS MaiorPreco
    FROM pedido_has_produto
    GROUP BY pedido_idpedido
) AS maiores_precos
    ON maiores_precos.pedido_idpedido = pp.pedido_idpedido
   AND maiores_precos.MaiorPreco = pp.PrecoUnitario

-- Organiza pelo identificador do pedido.
ORDER BY pp.pedido_idpedido;


-- ============================================================
-- QUESTÃO 4
-- Clientes com pedidos acima do valor médio dos pedidos.
-- ============================================================

-- Seleciona os clientes que possuem pedidos acima da média.
SELECT DISTINCT
    c.idcliente AS IDCliente, -- Identificador do cliente.
    c.Nome AS Cliente         -- Nome do cliente.

-- Consulta a tabela de clientes.
FROM cliente AS c

-- Relaciona os clientes aos seus pedidos.
INNER JOIN pedido AS p
    -- Identifica o cliente responsável por cada pedido.
    ON c.idcliente = p.cliente_idcliente

-- Seleciona pedidos com valor superior à média geral.
WHERE p.ValorTotalpedido > (
    -- Calcula a média dos valores totais dos pedidos.
    SELECT AVG(ValorTotalpedido)
    FROM pedido
)

-- Organiza os clientes em ordem alfabética.
ORDER BY c.Nome;
