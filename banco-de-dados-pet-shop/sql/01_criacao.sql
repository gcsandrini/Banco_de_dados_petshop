CREATE SCHEMA pet_shop;

USE pet_shop;

CREATE TABLE pessoa (
    id_pessoa INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    cpf_cnpj VARCHAR(14) UNIQUE,
    telefone VARCHAR(20) UNIQUE,
    email VARCHAR(120) UNIQUE
);

CREATE TABLE funcionario (
    id_funcionario INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_pessoa INTEGER NOT NULL UNIQUE,
    CONSTRAINT fk_funcionario_pessoa FOREIGN KEY (id_pessoa) REFERENCES pessoa(id_pessoa)
);

CREATE TABLE cliente (
    id_cliente INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_pessoa INTEGER NOT NULL UNIQUE,
    CONSTRAINT fk_cliente_pessoa FOREIGN KEY (id_pessoa) REFERENCES pessoa(id_pessoa)
);

CREATE TABLE fornecedor (
    id_fornecedor INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_pessoa INTEGER NOT NULL UNIQUE,
    CONSTRAINT fk_fornecedor_pessoa FOREIGN KEY (id_pessoa) REFERENCES pessoa(id_pessoa)
);

CREATE TABLE cargo (
    id_cargo INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_cargo VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE funcionario_cargo (
    id_funcionario INTEGER NOT NULL,
    id_cargo INTEGER NOT NULL,
    PRIMARY KEY (id_funcionario, id_cargo),
    CONSTRAINT fk_funcionario_cargo_func FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario),
    CONSTRAINT fk_funcionario_cargo_cargo FOREIGN KEY (id_cargo) REFERENCES cargo(id_cargo)
);

CREATE TABLE produto (
    id_produto INTEGER AUTO_INCREMENT PRIMARY KEY,
    codigo_barras VARCHAR(50) UNIQUE,
    preco NUMERIC(10,2) NOT NULL,
    nome VARCHAR(120) NOT NULL,
    quantidade_estoque INTEGER NOT NULL DEFAULT 0,
    estoque_minimo INTEGER NOT NULL DEFAULT 5
);

CREATE TABLE servico (
    id_servico INTEGER AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(150) NOT NULL,
    preco NUMERIC(10,2) NOT NULL,
    id_funcionario INTEGER,
    CONSTRAINT fk_servico_funcionario FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

CREATE TABLE pet (
    id_pet INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(20) NOT NULL,
    especie CHAR(1) NOT NULL,
    raca VARCHAR(25),
    porte VARCHAR(10),
    idade INTEGER,
    ficha_medica TEXT
);

CREATE TABLE agendamento (
    id_agendamento INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_pet INTEGER NOT NULL,
    data_agendamento DATE NOT NULL,
    horario TIME NOT NULL,
    status_agendamento ENUM('Agendado', 'Realizado', 'Cancelado') NOT NULL DEFAULT 'Agendado',
    CONSTRAINT fk_agendamento_pet FOREIGN KEY (id_pet) REFERENCES pet(id_pet)
);

CREATE TABLE fornecedor_produto (
    id_fornecedor INTEGER NOT NULL,
    id_produto INTEGER NOT NULL,
    PRIMARY KEY (id_fornecedor, id_produto),
    CONSTRAINT fk_fornecedor_produto_fornecedor FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor),
    CONSTRAINT fk_fornecedor_produto_produto FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

CREATE TABLE compra (
    id_compra INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    id_funcionario INTEGER NOT NULL,
    nota_fiscal VARCHAR(50) NOT NULL UNIQUE,
    data_compra DATETIME NOT NULL,
    status_pagamento ENUM('Pendente', 'Pago', 'Cancelado', 'Estornado') NOT NULL DEFAULT 'Pendente',
    valor NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_compra_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    CONSTRAINT fk_compra_funcionario FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

CREATE TABLE compra_produto (
    id_compra INTEGER NOT NULL,
    id_produto INTEGER NOT NULL,
    id_pet INTEGER NOT NULL,
    id_fornecedor INTEGER NOT NULL,
    quantidade INTEGER NOT NULL,
    preco_unitario NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (id_compra, id_produto, id_pet),
    CONSTRAINT fk_compra_produto_compra FOREIGN KEY (id_compra) REFERENCES compra(id_compra),
    CONSTRAINT fk_compra_produto_pet FOREIGN KEY (id_pet) REFERENCES pet(id_pet),
    CONSTRAINT fk_compra_produto_fornecedor_produto FOREIGN KEY (id_fornecedor, id_produto) REFERENCES fornecedor_produto(id_fornecedor, id_produto)
);

CREATE TABLE compra_servico (
    id_compra INTEGER NOT NULL,
    id_servico INTEGER NOT NULL,
    id_pet INTEGER NOT NULL,
    quantidade INTEGER NOT NULL DEFAULT 1,
    preco_unitario NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (id_compra, id_servico, id_pet),
    CONSTRAINT fk_compra_servico_compra FOREIGN KEY (id_compra) REFERENCES compra(id_compra),
    CONSTRAINT fk_compra_servico_servico FOREIGN KEY (id_servico) REFERENCES servico(id_servico),
    CONSTRAINT fk_compra_servico_pet FOREIGN KEY (id_pet) REFERENCES pet(id_pet)
);

CREATE TABLE agendamento_servico (
    id_agendamento INTEGER NOT NULL,
    id_servico INTEGER NOT NULL,
    id_funcionario INTEGER NOT NULL,
    status_servico ENUM('Agendado', 'Realizado', 'Cancelado') NOT NULL DEFAULT 'Agendado',
    data_realizacao DATE,
    preco_praticado NUMERIC(10,2) NOT NULL,
    avaliacao INTEGER,
    PRIMARY KEY (id_agendamento, id_servico),
    CONSTRAINT fk_agendamento_servico_agendamento FOREIGN KEY (id_agendamento) REFERENCES agendamento(id_agendamento),
    CONSTRAINT fk_agendamento_servico_servico FOREIGN KEY (id_servico) REFERENCES servico(id_servico),
    CONSTRAINT fk_agendamento_servico_funcionario FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

CREATE TABLE cliente_pet (
    id_cliente INTEGER NOT NULL,
    id_pet INTEGER NOT NULL,
    PRIMARY KEY (id_cliente, id_pet),
    CONSTRAINT fk_cliente_pet_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    CONSTRAINT fk_cliente_pet_pet FOREIGN KEY (id_pet) REFERENCES pet(id_pet)
);
