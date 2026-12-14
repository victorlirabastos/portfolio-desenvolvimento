
USE bd_vendas;

# 1. VERIFICANDO OS REGISTROS EM CADA TABELA

SELECT 'categoria' AS tabela, COUNT(*) AS registros FROM categoria
UNION ALL
SELECT 'cliente', COUNT(*) FROM cliente
UNION ALL
SELECT 'endereco', COUNT(*) FROM endereco
UNION ALL
SELECT 'pedido', COUNT(*) FROM pedido
UNION ALL
SELECT 'pedido_has_produto', COUNT(*) FROM pedido_has_produto
UNION ALL
SELECT 'produto', COUNT(*) FROM produto
UNION ALL
SELECT 'status', COUNT(*) FROM status
UNION ALL
SELECT 'telefone', COUNT(*) FROM telefone
UNION ALL
SELECT 'tipocliente', COUNT(*) FROM tipocliente
UNION ALL
SELECT 'tipoendereco', COUNT(*) FROM tipoendereco;

# 2. VERIFICANDO INTEGRIDADE DOS RELACIONAMENTOS

	# TESTANDO ASSOCIAÇÃO ENTRE PEDIDOS E PRODUTOS
SELECT
    COUNT(*) AS total_associacoes,
    COUNT(DISTINCT Pedido_idPedido) AS pedidos_distintos,
    COUNT(DISTINCT Produto_idProduto) AS produtos_distintos
FROM pedido_has_produto;

	# PROCURANDO ASSOCIAÇÕES SEM UM PEDIDO OU PRODUTO CORRESPONDENTE
SELECT COUNT(*) AS associacoes_invalidas
FROM pedido_has_produto AS pp
LEFT JOIN pedido AS p
    ON pp.Pedido_idPedido = p.idPedido
LEFT JOIN produto AS pr
    ON pp.Produto_idProduto = pr.idProduto
WHERE p.idPedido IS NULL
   OR pr.idProduto IS NULL;

# 3. CONSULTA COM DADOS REAIS

SELECT
    pp.Pedido_idPedido AS pedido,
    pr.Nome AS produto,
    pp.Quantidade AS quantidade,
    pp.PrecoUnitario AS preco_unitario
FROM pedido_has_produto AS pp
INNER JOIN produto AS pr
    ON pp.Produto_idProduto = pr.idProduto
LIMIT 10;


-- Seleciona o banco de dados.
USE bd_vendas;

-- Confere a quantidade de registros das tabelas principais.
SELECT
    (SELECT COUNT(*) FROM cliente) AS Clientes, -- Total de clientes.
    (SELECT COUNT(*) FROM produto) AS Produtos, -- Total de produtos.
    (SELECT COUNT(*) FROM categoria) AS Categorias, -- Total de categorias.
    (SELECT COUNT(*) FROM pedido) AS Pedidos, -- Total de pedidos.
    (SELECT COUNT(*) FROM pedido_has_produto) AS ItensPedidos; -- Total de itens.
