CREATE DATABASE IF NOT EXISTS imobiliaria;

USE imobiliaria;

CREATE TABLE cliente (
	id_cliente INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,

    PRIMARY KEY (id_cliente)
);

CREATE TABLE telefone_cliente (
	id_cliente INT NOT NULL,
    telefone VARCHAR(15) NOT NULL,

    PRIMARY KEY (id_cliente, telefone),

    CONSTRAINT fk_telefone_cliente_cliente
		FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente)
);

CREATE TABLE corretor(
	id_corretor INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    creci VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,

    PRIMARY KEY (id_corretor),

    CONSTRAINT uq_corretor_creci
		UNIQUE (creci)
);

CREATE TABLE proprietario(
	id_proprietario INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    telefone VARCHAR(15) NOT NULL,

    PRIMARY KEY (id_proprietario),

    CONSTRAINT uq_proprietario_cpf
        UNIQUE (cpf)
);

CREATE TABLE imovel (
    id_imovel INT NOT NULL AUTO_INCREMENT,
    logradouro VARCHAR(100) NOT NULL,
    numero VARCHAR(10),
    bairro VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    area_m2 DECIMAL(10,2) NOT NULL,
    valor_anuncio DECIMAL(15,2) NOT NULL,
    id_proprietario INT NOT NULL,

    PRIMARY KEY (id_imovel),

    CONSTRAINT fk_imovel_proprietario
        FOREIGN KEY (id_proprietario)
        REFERENCES proprietario (id_proprietario)
);

CREATE TABLE corretor_imovel (
    id_corretor INT NOT NULL,
    id_imovel INT NOT NULL,

    PRIMARY KEY (id_corretor, id_imovel),

    CONSTRAINT fk_corretor_imovel_corretor
        FOREIGN KEY (id_corretor)
        REFERENCES corretor (id_corretor),

    CONSTRAINT fk_corretor_imovel_imovel
        FOREIGN KEY (id_imovel)
        REFERENCES imovel (id_imovel)
);

CREATE TABLE visita (
    id_visita INT NOT NULL AUTO_INCREMENT,
    data_hora DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    observacao VARCHAR(255),

    id_cliente INT NOT NULL,
    id_imovel INT NOT NULL,
    id_corretor INT NOT NULL,

    PRIMARY KEY (id_visita),

    CONSTRAINT fk_visita_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente),

    CONSTRAINT fk_visita_imovel
        FOREIGN KEY (id_imovel)
        REFERENCES imovel (id_imovel),

    CONSTRAINT fk_visita_corretor
        FOREIGN KEY (id_corretor)
        REFERENCES corretor (id_corretor)
);

CREATE TABLE venda (
    id_venda INT NOT NULL AUTO_INCREMENT,
    data_venda DATE NOT NULL,
    valor_venda DECIMAL(15,2) NOT NULL,
    forma_pagamento VARCHAR(30) NOT NULL,

    id_cliente INT NOT NULL,
    id_corretor INT NOT NULL,
    id_imovel INT NOT NULL,

    PRIMARY KEY (id_venda),

    CONSTRAINT uq_venda_imovel
        UNIQUE (id_imovel),

    CONSTRAINT fk_venda_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente),

    CONSTRAINT fk_venda_corretor
        FOREIGN KEY (id_corretor)
        REFERENCES corretor (id_corretor),

    CONSTRAINT fk_venda_imovel
        FOREIGN KEY (id_imovel)
        REFERENCES imovel (id_imovel)
);

CREATE TABLE comissao (
    id_venda INT NOT NULL,
    percentual DECIMAL(5,2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    data_pagamento DATE,

    PRIMARY KEY (id_venda),

    CONSTRAINT fk_comissao_venda
        FOREIGN KEY (id_venda)
        REFERENCES venda (id_venda)
);


# Verificações

# SHOW DATABASES;
# SHOW TABLES;
# DESCRIBE cliente;
# SHOW CREATE TABLE cliente;
# DESCRIBE telefone_cliente;



# Teste de integridade com cadastro válido.

INSERT INTO cliente (nome, data_nascimento)
VALUES ('Pessoa Teste', '2000-05-20');

SET @cliente_teste_id = LAST_INSERT_ID();

INSERT INTO telefone_cliente (id_cliente, telefone)
VALUES (@cliente_teste_id, '00000000000');

SELECT c.id_cliente, c.nome, t.telefone
FROM cliente AS c
JOIN telefone_cliente AS t ON t.id_cliente = c.id_cliente
WHERE c.id_cliente = @cliente_teste_id;

# Testes negativos opcionais. Execute separadamente na mesma sessão.
# Cliente inexistente em uma base limpa: erro 1452 (chave estrangeira).
# INSERT INTO telefone_cliente (id_cliente, telefone) VALUES (999, '00000000000');

# Telefone já cadastrado para o mesmo cliente: erro 1062 (chave duplicada).
# INSERT INTO telefone_cliente (id_cliente, telefone) VALUES (@cliente_teste_id, '00000000000');
