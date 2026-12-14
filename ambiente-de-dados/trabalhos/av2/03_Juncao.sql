
-- ============================================================
-- TRABALHO AV2 - JUNÇÃO
-- QUESTÕES 1 A 8
-- ============================================================

-- Seleciona o banco de dados utilizado no trabalho.
USE bd_vendas;


-- ============================================================
-- QUESTÃO 1
-- ============================================================

-- Seleciona as informações que queremos exibir.
SELECT
    c.Nome AS Cliente,       -- Nome do cliente.
    s.Descricao AS Status    -- Descrição do status do pedido.

-- Define a tabela pedido como origem da consulta.
FROM pedido AS p

-- Relaciona cada pedido ao cliente que o realizou.
INNER JOIN cliente AS c
    ON p.cliente_idcliente = c.idcliente

-- Relaciona cada pedido ao seu respectivo status.
INNER JOIN status AS s
    ON p.status_idstatus = s.idstatus;

-- ============================================================
-- QUESTÃO 2
-- ============================================================

-- Seleciona as informações que queremos visualizar.
SELECT
    p.Nome AS Produto,        -- Nome do produto.
    c.Descricao AS Categoria  -- Nome da categoria.

-- Define produto como a tabela principal (à esquerda).
FROM produto AS p

-- Relaciona os produtos às suas categorias.
-- Preserva todos os produtos, mesmo sem correspondência.
LEFT JOIN categoria AS c

    -- Estabelece a relação entre a FK e a PK.
    ON p.categoria_idcategoria = c.idcategoria;


-- ============================================================
-- QUESTÃO 3
-- ============================================================

-- Consulta todos os tipos e seus respectivos clientes.
SELECT
    tc.Descricao AS TipoCliente, -- Descrição do tipo.
    c.Nome AS Cliente            -- Nome do cliente associado.

-- Define os tipos de cliente como tabela principal.
FROM tipocliente AS tc

-- Mantém todos os tipos, mesmo sem clientes associados.
LEFT JOIN cliente AS c

    -- Relaciona a chave primária à chave estrangeira.
    ON tc.idtipocliente = c.tipocliente_idtipocliente

-- Organiza os resultados por tipo e nome do cliente.
ORDER BY tc.Descricao, c.Nome;


-- ============================================================
-- QUESTÃO 4
-- ============================================================

-- Exibe todas as combinações entre clientes e tipos de endereço.
SELECT
	c.idcliente AS IDCliente, 		-- Identificador do cliente.
	c.Nome AS Cliente,        		-- Nome do cliente.
    te.Descricao AS TipoEndereco 	-- Descrição do tipo de endereço

-- Define a primeira tabela da combinação.
FROM Cliente AS c

-- Combina cada cliente com todos os tipos de endereço.
CROSS JOIN tipoendereco AS te

-- Organiza os resultados por cliente e tipo de endereço.
ORDER BY c.idcliente, te.Descricao;


-- ============================================================
-- QUESTÃO 5
-- ============================================================

-- Seleciona o banco de dados.
USE bd_vendas;

-- Consulta os clientes, produtos e quantidades compradas.
SELECT
    c.Nome AS Cliente,         -- Nome do cliente.
    pr.Nome AS Produto,        -- Nome do produto comprado.
    pp.Quantidade AS Quantidade -- Quantidade comprada.

-- Começa pela tabela dos pedidos.
FROM pedido AS p

-- Relaciona cada pedido ao cliente responsável.
INNER JOIN cliente AS c
    ON p.cliente_idcliente = c.idcliente

-- Relaciona o pedido aos seus itens.
INNER JOIN pedido_has_produto AS pp
    ON p.idpedido = pp.pedido_idpedido

-- Relaciona cada item ao produto correspondente.
INNER JOIN produto AS pr
    ON pp.produto_idproduto = pr.idproduto

-- Organiza os resultados por cliente e produto.
ORDER BY c.Nome, pr.Nome;


-- ============================================================
-- QUESTÃO 6
-- Exibir os endereços padrão e os nomes dos clientes.
-- Incluir também clientes que não possuem endereços.
-- ============================================================

-- Seleciona os dados do cliente e do endereço.
SELECT
    c.idcliente AS IDCliente, -- Identificador do cliente.
    c.Nome AS Cliente,        -- Nome do cliente.
    e.Logradouro,             -- Rua ou avenida.
    e.Numero,                 -- Número do endereço.
    e.Bairro,                 -- Bairro.
    e.Cidade,                 -- Cidade.
    e.UF                      -- Estado.

-- Define cliente como tabela principal.
FROM cliente AS c

-- Mantém todos os clientes, mesmo sem endereço.
LEFT JOIN endereco AS e
    -- Relaciona o endereço ao cliente.
    ON c.idcliente = e.cliente_idcliente
    -- Associa somente endereços padrão.
    AND e.EnderecoPadrao = 1

-- Organiza pelo nome do cliente.
ORDER BY c.Nome;


-- ============================================================
-- QUESTÃO 7
-- Quantidade total vendida de cada produto.
-- Incluir produtos que nunca foram vendidos.
-- ============================================================

-- Seleciona os produtos e calcula as quantidades vendidas.
SELECT
    p.idproduto AS IDProduto, -- Identificador do produto.
    p.Nome AS Produto,        -- Nome do produto.

    -- Soma as quantidades e substitui NULL por zero.
    COALESCE(SUM(pp.Quantidade), 0) AS TotalVendido

-- Define produto como tabela principal.
FROM produto AS p

-- Mantém todos os produtos, inclusive os não vendidos.
LEFT JOIN pedido_has_produto AS pp
    -- Relaciona o produto aos itens dos pedidos.
    ON p.idproduto = pp.produto_idproduto

-- Agrupa os registros por produto.
GROUP BY p.idproduto, p.Nome

-- Organiza pela quantidade vendida, da maior para a menor.
ORDER BY TotalVendido DESC;


-- ============================================================
-- QUESTÃO 8
-- Listar os pedidos realizados pelo cliente de ID 1.
-- Exibir nome, data e valor total de cada pedido.
-- ============================================================

-- Seleciona as informações dos pedidos do cliente.
SELECT
    c.Nome AS Cliente,              -- Nome do cliente.
    p.idpedido AS Pedido,           -- Identificador do pedido.
    p.Datapedido AS DataPedido,     -- Data do pedido.
    p.ValorTotalpedido AS ValorTotal -- Valor total do pedido.

-- Define pedido como tabela principal.
FROM pedido AS p

-- Relaciona cada pedido ao cliente correspondente.
INNER JOIN cliente AS c
    -- Compara a chave estrangeira com a chave primária.
    ON p.cliente_idcliente = c.idcliente

-- Filtra somente os pedidos do cliente de ID 1.
WHERE c.idcliente = 1

-- Exibe os pedidos mais recentes primeiro.
ORDER BY p.Datapedido DESC;
