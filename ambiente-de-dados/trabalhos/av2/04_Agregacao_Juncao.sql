
-- ============================================================
-- TRABALHO AV2 - AGREGAÇÃO E JUNÇÃO
-- QUESTÕES 1 A 4
-- ============================================================

-- Seleciona o banco de dados.
USE bd_vendas;


-- ============================================================
-- QUESTÃO 1
-- Quantos produtos existem em cada categoria?
-- ============================================================

-- Conta os produtos associados a cada categoria.
SELECT
    c.idcategoria AS IDCategoria, -- Identificador da categoria.
    c.Descricao AS Categoria,     -- Descrição da categoria.

    -- Conta somente os produtos associados.
    COUNT(p.idproduto) AS TotalProdutos

-- Começa pela tabela de categorias.
FROM categoria AS c

-- Preserva categorias que não possuem produtos.
LEFT JOIN produto AS p
    -- Relaciona produto e categoria.
    ON c.idcategoria = p.categoria_idcategoria

-- Agrupa os registros por categoria.
GROUP BY c.idcategoria, c.Descricao

-- Organiza pelo maior número de produtos.
ORDER BY TotalProdutos DESC;


-- ============================================================
-- QUESTÃO 2
-- Quantidade total de produtos em estoque por categoria.
-- ============================================================

-- Calcula o estoque total de cada categoria.
SELECT
    c.idcategoria AS IDCategoria, -- Identificador da categoria.
    c.Descricao AS Categoria,     -- Nome da categoria.

    -- Soma o estoque dos produtos de cada categoria.
    COALESCE(SUM(p.QuantEstoque), 0) AS TotalEstoque

-- Define categoria como tabela principal.
FROM categoria AS c

-- Inclui categorias que não possuem produtos.
LEFT JOIN produto AS p
    -- Relaciona os produtos às categorias.
    ON c.idcategoria = p.categoria_idcategoria

-- Agrupa os registros por categoria.
GROUP BY c.idcategoria, c.Descricao

-- Organiza pelo maior estoque.
ORDER BY TotalEstoque DESC;


-- ============================================================
-- QUESTÃO 3
-- Quantos pedidos existem para cada status?
-- ============================================================

-- Conta os pedidos agrupados por status.
SELECT
    s.idstatus AS IDStatus,      -- Identificador do status.
    s.Descricao AS StatusPedido, -- Descrição do status.

    -- Conta os pedidos associados a cada status.
    COUNT(p.idpedido) AS TotalPedidos

-- Começa pela tabela de status.
FROM status AS s

-- Preserva status que não possuem pedidos.
LEFT JOIN pedido AS p
    -- Relaciona o pedido ao respectivo status.
    ON s.idstatus = p.status_idstatus

-- Agrupa os pedidos por status.
GROUP BY s.idstatus, s.Descricao

-- Organiza pela quantidade de pedidos.
ORDER BY TotalPedidos DESC;


-- ============================================================
-- QUESTÃO 4
-- Quantos clientes pertencem a cada tipo de cliente?
-- ============================================================

-- Conta os clientes de cada tipo.
SELECT
    tc.idtipocliente AS IDTipo, -- Identificador do tipo.
    tc.Descricao AS TipoCliente, -- Descrição do tipo.

    -- Conta os clientes associados a cada tipo.
    COUNT(c.idcliente) AS TotalClientes

-- Define tipo de cliente como tabela principal.
FROM tipocliente AS tc

-- Inclui tipos que não possuem clientes.
LEFT JOIN cliente AS c
    -- Relaciona cada cliente ao seu tipo.
    ON tc.idtipocliente = c.tipocliente_idtipocliente

-- Agrupa os registros por tipo de cliente.
GROUP BY tc.idtipocliente, tc.Descricao

-- Organiza pela quantidade de clientes.
ORDER BY TotalClientes DESC;
