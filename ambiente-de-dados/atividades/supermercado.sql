-- Banco de dados: Supermercado
-- Modelo logico implementado para MySQL 8.0+

CREATE DATABASE IF NOT EXISTS supermercado_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE supermercado_db;

-- Entidade CLIENTE
CREATE TABLE cliente (
    id_cliente INT UNSIGNED AUTO_INCREMENT,
    primeiro_nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,

    CONSTRAINT pk_cliente PRIMARY KEY (id_cliente)
) ENGINE = InnoDB;

-- Atributo multivalorado de CLIENTE
CREATE TABLE telefone_cliente (
    id_cliente INT UNSIGNED NOT NULL,
    telefone VARCHAR(20) NOT NULL,

    CONSTRAINT pk_telefone_cliente
        PRIMARY KEY (id_cliente, telefone),

    CONSTRAINT fk_telefone_cliente_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE = InnoDB;

-- Entidade FUNCIONARIO
CREATE TABLE funcionario (
    id_funcionario INT UNSIGNED AUTO_INCREMENT,
    primeiro_nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    salario DECIMAL(10,2) NOT NULL,

    CONSTRAINT pk_funcionario PRIMARY KEY (id_funcionario),
    CONSTRAINT ck_funcionario_salario CHECK (salario >= 0)
) ENGINE = InnoDB;

-- Entidade PRODUTO
CREATE TABLE produto (
    id_produto INT UNSIGNED AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,

    CONSTRAINT pk_produto PRIMARY KEY (id_produto),
    CONSTRAINT ck_produto_preco CHECK (preco >= 0)
) ENGINE = InnoDB;

-- Atributo multivalorado de PRODUTO
CREATE TABLE codigo_barras_produto (
    id_produto INT UNSIGNED NOT NULL,
    codigo_barras VARCHAR(20) NOT NULL,

    CONSTRAINT pk_codigo_barras_produto
        PRIMARY KEY (id_produto, codigo_barras),

    CONSTRAINT uq_codigo_barras UNIQUE (codigo_barras),

    CONSTRAINT fk_codigo_barras_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE = InnoDB;

-- Entidade VENDA
CREATE TABLE venda (
    id_venda INT UNSIGNED AUTO_INCREMENT,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    forma_pagamento VARCHAR(30) NOT NULL,
    id_cliente INT UNSIGNED NULL,
    id_funcionario INT UNSIGNED NOT NULL,

    CONSTRAINT pk_venda PRIMARY KEY (id_venda),

    CONSTRAINT fk_venda_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente)
        ON UPDATE CASCADE
        ON DELETE SET NULL,

    CONSTRAINT fk_venda_funcionario
        FOREIGN KEY (id_funcionario)
        REFERENCES funcionario (id_funcionario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE = InnoDB;

-- Entidade fraca ITEM_VENDA
CREATE TABLE item_venda (
    id_venda INT UNSIGNED NOT NULL,
    numero_item INT UNSIGNED NOT NULL,
    id_produto INT UNSIGNED NOT NULL,
    quantidade INT UNSIGNED NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT pk_item_venda
        PRIMARY KEY (id_venda, numero_item),

    CONSTRAINT ck_item_venda_numero CHECK (numero_item > 0),
    CONSTRAINT ck_item_venda_quantidade CHECK (quantidade > 0),
    CONSTRAINT ck_item_venda_preco CHECK (preco_unitario >= 0),

    CONSTRAINT fk_item_venda_venda
        FOREIGN KEY (id_venda)
        REFERENCES venda (id_venda)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_item_venda_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE = InnoDB;

-- Indices auxiliares para as chaves estrangeiras mais consultadas
CREATE INDEX idx_venda_cliente ON venda (id_cliente);
CREATE INDEX idx_venda_funcionario ON venda (id_funcionario);
CREATE INDEX idx_item_venda_produto ON item_venda (id_produto);

-- ============================================================
-- DADOS DE TESTE
-- Execute esta secao apenas depois que as tabelas forem criadas.
-- ============================================================

INSERT INTO cliente
    (primeiro_nome, sobrenome, data_nascimento)
VALUES
    ('Pessoa', 'Teste A', '1998-04-12'),
    ('Pessoa', 'Teste B', '1989-09-23');

INSERT INTO telefone_cliente
    (id_cliente, telefone)
VALUES
    (1, '(00) 00000-0001'),
    (1, '(00) 00000-0002'),
    (2, '(00) 00000-0003');

INSERT INTO funcionario
    (primeiro_nome, sobrenome, data_nascimento, salario)
VALUES
    ('Pessoa', 'Teste C', '1995-06-17', 2200.00);

INSERT INTO produto
    (nome, preco)
VALUES
    ('Arroz 1 kg', 8.00),
    ('Feijao 1 kg', 7.00),
    ('Refrigerante 2 L', 10.00);

INSERT INTO codigo_barras_produto
    (id_produto, codigo_barras)
VALUES
    (1, '7890000000011'),
    (2, '7890000000028'),
    (3, '7890000000035');

-- Venda identificada: id_cliente recebe 1.
INSERT INTO venda
    (data_hora, forma_pagamento, id_cliente, id_funcionario)
VALUES
    ('2026-09-02 19:00:00', 'Cartao de credito', 1, 1);

INSERT INTO item_venda
    (id_venda, numero_item, id_produto, quantidade, preco_unitario)
VALUES
    (1, 1, 1, 2, 8.00),
    (1, 2, 2, 1, 7.00),
    (1, 3, 3, 2, 10.00);

-- Venda anonima: id_cliente recebe NULL.
INSERT INTO venda
    (forma_pagamento, id_cliente, id_funcionario)
VALUES
    ('PIX', NULL, 1);

INSERT INTO item_venda
    (id_venda, numero_item, id_produto, quantidade, preco_unitario)
VALUES
    (2, 1, 3, 1, 10.00);

-- ============================================================
-- CONSULTAS DE VALIDACAO
-- ============================================================

-- Confere as sete tabelas criadas.
SHOW TABLES;

-- Exibe as chaves estrangeiras e demais definicoes.
SHOW CREATE TABLE venda;
SHOW CREATE TABLE item_venda;

-- Lista cada venda, cliente, funcionario e valor total calculado.
SELECT
    v.id_venda,
    v.data_hora,
    COALESCE(CONCAT(c.primeiro_nome, ' ', c.sobrenome),
             'Cliente nao identificado') AS cliente,
    CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS funcionario,
    v.forma_pagamento,
    SUM(iv.quantidade * iv.preco_unitario) AS valor_total
FROM venda AS v
LEFT JOIN cliente AS c
    ON c.id_cliente = v.id_cliente
INNER JOIN funcionario AS f
    ON f.id_funcionario = v.id_funcionario
INNER JOIN item_venda AS iv
    ON iv.id_venda = v.id_venda
GROUP BY
    v.id_venda,
    v.data_hora,
    c.id_cliente,
    c.primeiro_nome,
    c.sobrenome,
    f.id_funcionario,
    f.primeiro_nome,
    f.sobrenome,
    v.forma_pagamento
ORDER BY v.id_venda;

-- Lista os itens detalhados de cada venda.
SELECT
    iv.id_venda,
    iv.numero_item,
    p.nome AS produto,
    iv.quantidade,
    iv.preco_unitario,
    iv.quantidade * iv.preco_unitario AS subtotal
FROM item_venda AS iv
INNER JOIN produto AS p
    ON p.id_produto = iv.id_produto
ORDER BY iv.id_venda, iv.numero_item;
