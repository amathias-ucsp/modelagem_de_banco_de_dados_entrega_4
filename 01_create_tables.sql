-- ============================================
-- 01_create_tables.sql
-- Criação das tabelas no schema ticketplus
-- ============================================

SET search_path TO ticketplus;

-- USUÁRIO
CREATE TABLE ticketplus.usuario (
    id_usuario      SERIAL PRIMARY KEY,
    nome            VARCHAR(120) NOT NULL,
    email           VARCHAR(120) UNIQUE NOT NULL,
    telefone        VARCHAR(20),
    cpf             VARCHAR(14),
    tipo            VARCHAR(20) NOT NULL CHECK (tipo IN ('COMPRADOR','ORGANIZADOR','ADMIN'))
);

-- LOCAL DO EVENTO
CREATE TABLE ticketplus.local_evento (
    id_local     SERIAL PRIMARY KEY,
    nome         VARCHAR(120),
    endereco     VARCHAR(255),
    cidade       VARCHAR(80),
    uf           CHAR(2),
    tipo_local   VARCHAR(20) NOT NULL CHECK (tipo_local IN ('PRESENCIAL','ONLINE')),
    url_stream   VARCHAR(255)
);

-- EVENTO
CREATE TABLE ticketplus.evento (
    id_evento        SERIAL PRIMARY KEY,
    id_organizador   INT NOT NULL REFERENCES ticketplus.usuario(id_usuario),
    id_local         INT NOT NULL REFERENCES ticketplus.local_evento(id_local),
    titulo           VARCHAR(150) NOT NULL,
    descricao        TEXT,
    inicio           TIMESTAMP NOT NULL,
    fim              TIMESTAMP NOT NULL,
    capacidade_total INT NOT NULL,
    status           VARCHAR(20) NOT NULL CHECK (status IN ('ABERTO','ENCERRADO','CANCELADO'))
);

-- CATEGORIA DE INGRESSO
CREATE TABLE ticketplus.categoria_ingresso (
    id_categoria   SERIAL PRIMARY KEY,
    nome           VARCHAR(80) NOT NULL,
    descricao      TEXT,
    regras         TEXT
);

-- LOTE
CREATE TABLE ticketplus.lote (
    id_lote         SERIAL PRIMARY KEY,
    id_evento       INT NOT NULL REFERENCES ticketplus.evento(id_evento),
    id_categoria    INT NOT NULL REFERENCES ticketplus.categoria_ingresso(id_categoria),
    nome_lote       VARCHAR(120) NOT NULL,
    preco           NUMERIC(10,2) NOT NULL,
    qtd_total       INT NOT NULL,
    qtd_disponivel  INT NOT NULL,
    ini_venda       TIMESTAMP NOT NULL,
    fim_venda       TIMESTAMP NOT NULL
);

-- VENDA
CREATE TABLE ticketplus.venda (
    id_venda       SERIAL PRIMARY KEY,
    id_comprador   INT NOT NULL REFERENCES ticketplus.usuario(id_usuario),
    data_hora      TIMESTAMP NOT NULL,
    canal          VARCHAR(20) NOT NULL CHECK (canal IN ('WEB','APP','PRESENCIAL')),
    valor_total    NUMERIC(10,2) NOT NULL,
    status         VARCHAR(20) NOT NULL CHECK (status IN ('PAGO','PENDENTE','CANCELADO'))
);

-- PAGAMENTO (1:1 com VENDA)
CREATE TABLE ticketplus.pagamento (
    id_pagamento  SERIAL PRIMARY KEY,
    id_venda      INT NOT NULL UNIQUE REFERENCES ticketplus.venda(id_venda),
    meio          VARCHAR(20) NOT NULL CHECK (meio IN ('PIX','CARTAO')),
    valor         NUMERIC(10,2) NOT NULL,
    data_hora     TIMESTAMP NOT NULL,
    status_tx     VARCHAR(20) NOT NULL CHECK (status_tx IN ('APROVADO','RECUSADO','PENDENTE')),
    nsu           VARCHAR(40)
);

-- INGRESSO
CREATE TABLE ticketplus.ingresso (
    id_ingresso   SERIAL PRIMARY KEY,
    id_venda      INT NOT NULL REFERENCES ticketplus.venda(id_venda),
    id_evento     INT NOT NULL REFERENCES ticketplus.evento(id_evento),
    id_lote       INT NOT NULL REFERENCES ticketplus.lote(id_lote),
    codigo_qr     VARCHAR(80) UNIQUE NOT NULL,
    preco_venda   NUMERIC(10,2) NOT NULL,
    status        VARCHAR(20) NOT NULL CHECK (status IN ('EMITIDO','CANCELADO'))
);

-- VALIDAÇÃO DE ACESSO
CREATE TABLE ticketplus.validacao_acesso (
    id_validacao  SERIAL PRIMARY KEY,
    id_ingresso   INT NOT NULL UNIQUE REFERENCES ticketplus.ingresso(id_ingresso),
    data_hora     TIMESTAMP NOT NULL,
    portaria      VARCHAR(80),
    dispositivo   VARCHAR(80),
    valido        BOOLEAN NOT NULL
);
