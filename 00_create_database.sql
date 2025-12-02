-- ============================================
-- 00_create_database.sql
-- Criação do banco de dados e schema ticketplus
-- ============================================

CREATE DATABASE ticketplus;

-- Conectar ao banco (no psql):
\c ticketplus;

-- No pgAdmin, basta selecionar o banco "ticketplus" e executar abaixo:

CREATE SCHEMA ticketplus;

-- Define o schema padrão desta sessão
SET search_path TO ticketplus;
