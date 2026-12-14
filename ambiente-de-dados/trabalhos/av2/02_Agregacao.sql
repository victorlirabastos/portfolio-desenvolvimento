-- ============================================================
-- TRABALHO AV2 - AGREGAÇÃO
-- QUESTÕES 1 A 5
-- ============================================================


-- Seleciona o banco de dados utilizado no trabalho.
USE bd_vendas;


-- ============================================================
-- QUESTÃO 1
-- ============================================================

-- Calcula a soma das quantidades em estoque.
SELECT
    SUM(QuantEstoque) AS TotalEstoque -- Soma todos os estoques e nomeia o resultado.

-- Define a tabela que contém as quantidades.
FROM produto;


-- ============================================================
-- QUESTÃO 2
-- ============================================================

-- Calcula a média dos preços com duas casas decimais.
SELECT
    ROUND(
        AVG(Preco),  -- Calcula a média dos preços.
        2            -- Arredonda o resultado para duas casas decimais.
    ) AS PrecoMedio  -- Define o nome da coluna.
FROM produto;        -- Considera todos os produtos.

-- Calcula o preço médio somente dos produtos da categoria 47.
SELECT
    ROUND(AVG(Preco), 2) AS PrecoMedioEletronicos
FROM produto
WHERE categoria_idcategoria = 47;


-- ============================================================
-- QUESTÃO 3
-- ============================================================

-- Conta quantos clientes estão cadastrados.
SELECT
    COUNT(*) AS TotalClientes -- Conta as linhas e nomeia o resultado.

-- Define a tabela que será consultada.
FROM cliente;

-- Conta quantos clientes existem em cada tipo.
SELECT
    tipocliente_idtipocliente, -- Identifica o tipo de cliente.
    COUNT(*) AS TotalClientes  -- Conta os clientes de cada tipo.

FROM cliente                   -- Tabela consultada.

-- Agrupa os registros pelo tipo de cliente.
GROUP BY tipocliente_idtipocliente;


-- ============================================================
-- QUESTÃO 4
-- ============================================================

-- Consulta o maior preço cadastrado.
SELECT
    MAX(Preco) AS MaiorPreco -- Retorna o maior valor da coluna Preco.

-- Define a tabela que contém os preços.
FROM produto;

-- Seleciona as informações do produto.
SELECT
    idproduto, -- Identificador do produto.
    Nome,      -- Nome do produto.
    Preco      -- Preço cadastrado.

-- Define a tabela consultada.
FROM produto

-- Organiza os produtos do maior preço para o menor.
ORDER BY Preco DESC

-- Retorna somente o primeiro registro.
LIMIT 1;


-- ============================================================
-- QUESTÃO 5
-- ============================================================

-- Calcula a quantidade total de unidades em cada pedido.
SELECT
    pedido_idpedido,               -- Identificador do pedido.
    SUM(Quantidade) AS TotalItens  -- Soma as quantidades do pedido.

-- Consulta os produtos associados aos pedidos.
FROM pedido_has_produto

-- Agrupa os registros pertencentes ao mesmo pedido.
GROUP BY pedido_idpedido;

-- Calcula a média das quantidades totais por pedido.
SELECT
    ROUND(AVG(TotalItens), 2) AS MediaItensPorPedido

-- Utiliza o resultado de outra consulta como tabela temporária.
FROM (
    -- Calcula o total de unidades em cada pedido.
    SELECT
        pedido_idpedido,               -- ID do pedido.
        SUM(Quantidade) AS TotalItens  -- Soma as unidades.

    FROM pedido_has_produto            -- Tabela de itens.
    GROUP BY pedido_idpedido           -- Agrupa por pedido.
) AS TotaisPorPedido;                   -- Apelido da subconsulta.
