-- Script para crear la base de datos ofertas_db
-- Ejecutar en PostgreSQL como usuario postgres

-- Crear la base de datos si no existe
CREATE DATABASE ofertas_db
    WITH 
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'en_US.utf8'
    LC_CTYPE = 'en_US.utf8'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1;

-- Conectarse a la base de datos
\c ofertas_db

-- Mensaje de confirmación
SELECT 'Base de datos ofertas_db creada exitosamente' AS mensaje;
