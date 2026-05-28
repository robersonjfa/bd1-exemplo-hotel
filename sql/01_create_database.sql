-- =============================================================
-- BANCO DE DADOS I — Hotel Paraíso
-- Script 01: Criação do banco de dados
-- =============================================================

-- Remove o banco se já existir (uso em ambiente de desenvolvimento)
DROP DATABASE IF EXISTS hotel_paraiso;

-- Cria o banco de dados com suporte a acentuação
CREATE DATABASE hotel_paraiso
    WITH
    ENCODING    = 'UTF8'
    LC_COLLATE  = 'pt_BR.UTF-8'
    LC_CTYPE    = 'pt_BR.UTF-8'
    TEMPLATE    = template0;

COMMENT ON DATABASE hotel_paraiso IS 'Sistema de gerenciamento hoteleiro — Hotel Paraíso';
