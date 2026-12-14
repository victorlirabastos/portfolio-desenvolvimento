-- ============================================================
-- TRABALHO AV2 - DML BÁSICO
-- QUESTÕES 1 A 8
-- ============================================================


-- Seleciona o banco de dados utilizado no trabalho.
USE bd_vendas;


-- ============================================================
-- QUESTÃO 1
-- ============================================================

-- Confirmando que a categoria 1 já está ocupada
SELECT *
FROM categoria
WHERE idcategoria = 1;

-- Verificando a ultima categoria ocupada para usar a próxima na questao 1
SELECT MAX(idcategoria) AS maior_id
FROM categoria;

-- Inserindo uma nova categoria
INSERT INTO categoria (idcategoria, Descricao)
VALUES (47, 'Eletrônicos');

-- Confirmando a nova categoria
SELECT *
FROM categoria
WHERE idcategoria = 47;


-- ============================================================
-- QUESTÃO 2
-- ============================================================

-- Verificando o ultimo index ocupado
SELECT MAX(idproduto) AS maior_id
FROM produto;

-- Inserindo o produto 'notebook' no próx index disponível
INSERT INTO produto
    (idproduto, Nome, Descricao, Preco, QuantEstoque, categoria_idcategoria)
VALUES
    (70010, 'Notebook', 'Notebook para estudos', 2500.00, 10, 1);

	-- Alterando a categoria do produto 'notebook' de 1 para 47

-- Atualiza as informações de um produto existente.
UPDATE produto

-- Altera a categoria do produto para 47 (Eletrônicos).
SET categoria_idcategoria = 47

-- Garante que somente o Notebook de ID 70010 seja alterado.
WHERE idproduto = 70010
  AND Nome = 'Notebook';

	-- Verificando se a correção ocorreu

-- Seleciona as informações que queremos exibir no resultado.
SELECT
    p.idproduto,
    p.Nome,
    p.Preco,
    p.QuantEstoque,
    c.Descricao AS Categoria   -- Descrição da categoria, exibida como "Categoria".

-- Define a tabela principal da consulta.
FROM produto AS p

-- Combina os registros de produto com os da tabela categoria.
INNER JOIN categoria AS c

-- Estabelece a condição que relaciona as duas tabelas.
    ON p.categoria_idcategoria = c.idcategoria

-- Filtra o resultado para retornar apenas o produto de ID 70010.
WHERE p.idproduto = 70010;


-- ============================================================
-- QUESTÃO 3
-- ============================================================

-- Define a tabela que receberá a alteração.
UPDATE produto

-- Altera o valor da coluna Preco para 2700.00.
SET Preco = 2700.00

-- Restringe a alteração ao produto de ID 70010.
WHERE idproduto = 70010;

-- Consulta o produto após a atualização.
SELECT
    idproduto,  -- Identificador do produto.
    Nome,       -- Nome do produto.
    Preco       -- Preço atualizado.
FROM produto    -- Tabela consultada.
WHERE idproduto = 70010; -- Filtra o Notebook.


-- ============================================================
-- QUESTÃO 4
-- ============================================================

-- Define as colunas que queremos visualizar.
SELECT
    Nome,   -- Nome do produto.
    Preco   -- Preço do produto.

-- Indica a tabela de onde os dados serão consultados.
FROM produto

-- Filtra somente os produtos da categoria 47.
WHERE categoria_idcategoria = 47;


-- ============================================================
-- QUESTÃO 5
-- ============================================================

-- Conta quantas referências ao Notebook existem nos pedidos.
SELECT
    COUNT(*) AS total_referencias
FROM pedido_has_produto
WHERE produto_idproduto = 70010;

-- Inicia uma transação para controlar as alterações.
START TRANSACTION;

-- Exclui o produto de ID 70010.
DELETE FROM produto
WHERE idproduto = 70010;

-- Verifica se o produto foi removido durante a transação.
SELECT *
FROM produto
WHERE idproduto = 70010;

-- Desfaz a exclusão e restaura o produto.
ROLLBACK;

-- Confirma que o Notebook voltou a aparecer.
SELECT *
FROM produto
WHERE idproduto = 70010;


-- ============================================================
-- QUESTÃO 6
-- ============================================================

-- Consulta todos os tipos de clientes cadastrados.
SELECT
    idtipocliente, -- Identificador do tipo de cliente.
    Descricao      -- Descrição do tipo de cliente.
FROM tipocliente   -- Tabela consultada.
ORDER BY idtipocliente; -- Organiza os registros pelo ID.

-- Insere novos registros na tabela tipocliente.
INSERT INTO tipocliente
    (idtipocliente, Descricao) -- Colunas que receberão valores.

-- Define os registros que serão inseridos.
VALUES
    (3, 'Regular'), -- Primeiro tipo de cliente.
    (4, 'VIP');     -- Segundo tipo de cliente.

-- Consulta os tipos de clientes recém-cadastrados.
SELECT
    idtipocliente, -- ID do tipo de cliente.
    Descricao      -- Nome do tipo de cliente.
FROM tipocliente
WHERE idtipocliente IN (3, 4); -- Filtra os dois IDs.


-- ============================================================
-- QUESTÃO 7
-- ============================================================

-- Seleciona as informações que queremos visualizar.
SELECT
    c.Nome AS Cliente,       -- Nome do cliente.
    tc.Descricao AS Tipo     -- Descrição do tipo de cliente.

-- Define a tabela cliente e cria o apelido "c".
FROM cliente AS c

-- Relaciona cliente com a tabela tipocliente.
INNER JOIN tipocliente AS tc

    -- Estabelece a correspondência entre a FK e a PK.
    ON c.tipocliente_idtipocliente = tc.idtipocliente;

-- Conta os clientes com um tipo correspondente.
SELECT
    COUNT(*) AS TotalClientes
FROM cliente AS c
INNER JOIN tipocliente AS tc
    ON c.tipocliente_idtipocliente = tc.idtipocliente;


-- ============================================================
-- QUESTÃO 8
-- ============================================================

-- Consulta os produtos e seus estoques atuais.
SELECT
    idproduto,    -- Identificador do produto.
    Nome,         -- Nome do produto.
    QuantEstoque  -- Quantidade atual em estoque.
FROM produto      -- Tabela consultada.
WHERE categoria_idcategoria = 47; -- Filtra a categoria Eletrônicos.

-- Atualiza os registros da tabela produto.
UPDATE produto

-- Acrescenta 5 unidades ao estoque atual de cada produto.
SET QuantEstoque = QuantEstoque + 5

-- Aplica a alteração somente aos produtos da categoria 47.
WHERE categoria_idcategoria = 47;

-- Verifica os estoques após a atualização.
SELECT
    idproduto,   -- Identificador do produto.
    Nome,        -- Nome do produto.
    QuantEstoque -- Quantidade após o acréscimo.
FROM produto
WHERE categoria_idcategoria = 47;
