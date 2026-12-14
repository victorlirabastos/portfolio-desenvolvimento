
-- ============================================================
-- TRABALHO AV2 - DESAFIO
-- QUESTÕES 1 A 5
-- ============================================================

-- Seleciona o banco de dados.
USE bd_vendas;


-- ============================================================
-- QUESTÃO 1
-- Qual cliente realizou o maior valor total em pedidos?
-- ============================================================

-- Soma os valores dos pedidos realizados por cada cliente.
SELECT
    c.idcliente AS IDCliente, -- Identificador do cliente.
    c.Nome AS Cliente,        -- Nome do cliente.

    -- Calcula o total gasto pelo cliente.
    SUM(p.ValorTotalpedido) AS TotalGasto

-- Começa pela tabela de clientes.
FROM cliente AS c

-- Relaciona cada cliente aos seus pedidos.
INNER JOIN pedido AS p
    -- Compara as chaves do relacionamento.
    ON c.idcliente = p.cliente_idcliente

-- Agrupa todos os pedidos do mesmo cliente.
GROUP BY c.idcliente, c.Nome

-- Organiza do maior valor gasto para o menor.
ORDER BY TotalGasto DESC

-- Retorna somente o primeiro cliente.
LIMIT 1;


-- ============================================================
-- QUESTÃO 2
-- Produto mais vendido de cada categoria.
-- Critério: quantidade total de unidades vendidas.
-- ============================================================

-- Calcula as vendas por produto e classifica por categoria.
WITH VendasPorProduto AS (
    -- Soma as quantidades vendidas de cada produto.
    SELECT
        p.idproduto,                 -- Identificador do produto.
        p.Nome AS Produto,           -- Nome do produto.
        c.idcategoria,               -- Identificador da categoria.
        c.Descricao AS Categoria,    -- Nome da categoria.

        -- Soma as unidades vendidas do produto.
        SUM(pp.Quantidade) AS TotalVendido

    -- Começa pelos produtos vendidos.
    FROM pedido_has_produto AS pp

    -- Relaciona cada item ao produto.
    INNER JOIN produto AS p
        ON pp.produto_idproduto = p.idproduto

    -- Recupera a categoria do produto.
    INNER JOIN categoria AS c
        ON p.categoria_idcategoria = c.idcategoria

    -- Agrupa as vendas de cada produto e categoria.
    GROUP BY
        p.idproduto,
        p.Nome,
        c.idcategoria,
        c.Descricao
),

-- Classifica os produtos dentro de cada categoria.
ProdutosClassificados AS (
    -- Seleciona os totais calculados anteriormente.
    SELECT
        v.*, -- Inclui os dados de vendas por produto.

        -- Atribui posição conforme as vendas em cada categoria.
        RANK() OVER (
            PARTITION BY v.idcategoria -- Separa por categoria.
            ORDER BY v.TotalVendido DESC -- Maior venda primeiro.
        ) AS Posicao

    -- Utiliza os totais calculados na primeira CTE.
    FROM VendasPorProduto AS v
)

-- Exibe os produtos mais vendidos de cada categoria.
SELECT
    Categoria,     -- Nome da categoria.
    Produto,       -- Nome do produto.
    TotalVendido   -- Quantidade total vendida.

-- Consulta os produtos classificados.
FROM ProdutosClassificados

-- Mantém somente a primeira posição de cada categoria.
WHERE Posicao = 1

-- Organiza por categoria e produto.
ORDER BY Categoria, Produto;


-- ============================================================
-- QUESTÃO 3
-- Clientes com mais de 2 pedidos e total superior a R$ 5.000.
-- ============================================================

-- Consulta a quantidade e o valor total dos pedidos por cliente.
SELECT
    c.idcliente AS IDCliente, -- Identificador do cliente.
    c.Nome AS Cliente,        -- Nome do cliente.

    -- Conta os pedidos realizados.
    COUNT(p.idpedido) AS QuantidadePedidos,

    -- Soma os valores dos pedidos.
    SUM(p.ValorTotalpedido) AS TotalGasto

-- Começa pela tabela de clientes.
FROM cliente AS c

-- Relaciona os clientes aos pedidos.
INNER JOIN pedido AS p
    ON c.idcliente = p.cliente_idcliente

-- Agrupa os pedidos de cada cliente.
GROUP BY c.idcliente, c.Nome

-- Filtra os grupos depois dos cálculos de agregação.
HAVING COUNT(p.idpedido) > 2
   AND SUM(p.ValorTotalpedido) > 5000

-- Organiza pelo maior valor gasto.
ORDER BY TotalGasto DESC;


-- ============================================================
-- QUESTÃO 4
-- Qual categoria gerou o maior valor total em vendas?
-- ============================================================

-- Calcula o valor das vendas por categoria.
SELECT
    c.idcategoria AS IDCategoria, -- Identificador da categoria.
    c.Descricao AS Categoria,     -- Nome da categoria.

    -- Calcula o valor vendido: quantidade vezes preço unitário.
    SUM(pp.Quantidade * pp.PrecoUnitario) AS TotalVendas

-- Começa pelos itens vendidos.
FROM pedido_has_produto AS pp

-- Relaciona os itens aos produtos.
INNER JOIN produto AS p
    ON pp.produto_idproduto = p.idproduto

-- Relaciona os produtos às categorias.
INNER JOIN categoria AS c
    ON p.categoria_idcategoria = c.idcategoria

-- Agrupa as vendas por categoria.
GROUP BY c.idcategoria, c.Descricao

-- Organiza da categoria com maior venda para a menor.
ORDER BY TotalVendas DESC

-- Retorna somente a categoria líder.
LIMIT 1;


-- ============================================================
-- QUESTÃO 5
-- Média de pedidos por cliente, agrupada pelo tipo de cliente.
-- Inclui clientes que não realizaram pedidos.
-- ============================================================

-- Calcula a média de pedidos dos clientes de cada tipo.
SELECT
    tc.idtipocliente AS IDTipo, -- Identificador do tipo.
    tc.Descricao AS TipoCliente, -- Descrição do tipo.

   -- Calcula a média incluindo zero para clientes sem pedidos.
ROUND(AVG(
    CASE
        WHEN c.idcliente IS NOT NULL
        THEN COALESCE(cp.QuantidadePedidos, 0)
        ELSE NULL
    END
), 2) AS MediaPedidos

-- Começa pela tabela de tipos de cliente.
FROM tipocliente AS tc

-- Relaciona cada tipo aos clientes cadastrados.
LEFT JOIN cliente AS c
    ON tc.idtipocliente = c.tipocliente_idtipocliente

-- Relaciona cada cliente ao total de pedidos que realizou.
LEFT JOIN (
    -- Conta os pedidos realizados por cada cliente.
    SELECT
        p.cliente_idcliente, -- Identificador do cliente.

        -- Calcula a quantidade de pedidos.
        COUNT(*) AS QuantidadePedidos

    -- Consulta a tabela de pedidos.
    FROM pedido AS p

    -- Agrupa os pedidos por cliente.
    GROUP BY p.cliente_idcliente
) AS cp
    -- Associa o total de pedidos ao cliente correspondente.
    ON c.idcliente = cp.cliente_idcliente

-- Agrupa os resultados por tipo de cliente.
GROUP BY tc.idtipocliente, tc.Descricao

-- Organiza pelo nome do tipo de cliente.
ORDER BY tc.Descricao;
