-- Script SQL para crear las tablas del microservicio de ofertas
-- Base de datos: PostgreSQL

-- Crear la base de datos (ejecutar como superusuario)
-- CREATE DATABASE ofertas_db;

-- Conectarse a la base de datos
-- \c ofertas_db

-- Table: Categorias
CREATE TABLE IF NOT EXISTS categorias (
    id_categoria BIGSERIAL PRIMARY KEY,
    detalle VARCHAR(50)
);

-- Table: Ofertas
CREATE TABLE IF NOT EXISTS ofertas (
    id_ofertas BIGSERIAL PRIMARY KEY,
    proveedor_id BIGINT,
    titulo VARCHAR(150),
    id_categoria BIGINT,
    descripcion VARCHAR(400),
    precio_base DECIMAL(10,2),
    estado VARCHAR(20) DEFAULT 'borrador' CHECK (estado IN('borrador', 'publicado', 'archivado')),
    creado_en TIMESTAMP DEFAULT now(),
    actualizado_en TIMESTAMP DEFAULT now(),
    activo BOOLEAN DEFAULT true,
    CONSTRAINT fk_categoria FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

-- Table: OfertasMedia
CREATE TABLE IF NOT EXISTS ofertasmedia (
    id_media BIGSERIAL PRIMARY KEY,
    url TEXT,
    id_ofertas BIGINT,
    CONSTRAINT fk_oferta_media FOREIGN KEY (id_ofertas) REFERENCES ofertas(id_ofertas) ON DELETE CASCADE
);

-- Table: PreciosDescuentos
CREATE TABLE IF NOT EXISTS preciosdescuentos (
    id_descuento BIGSERIAL PRIMARY KEY,
    id_ofertas BIGINT,
    nombre VARCHAR(150),
    tipo_descuento VARCHAR(20) CHECK (tipo_descuento IN('porcentaje', 'monto')),
    fecha_inicio TIMESTAMP,
    fecha_fin TIMESTAMP,
    valor DECIMAL(10,2),
    CONSTRAINT fk_oferta_descuento FOREIGN KEY (id_ofertas) REFERENCES ofertas(id_ofertas) ON DELETE CASCADE
);

-- Table: Resenas
CREATE TABLE IF NOT EXISTS resenas (
    id_resena BIGSERIAL PRIMARY KEY,
    usuario_id BIGINT,
    calificacion SMALLINT CHECK (calificacion BETWEEN 1 AND 5),
    comentario VARCHAR(180),
    fecha TIMESTAMP DEFAULT now(),
    id_ofertas BIGINT,
    CONSTRAINT fk_oferta_resena FOREIGN KEY (id_ofertas) REFERENCES ofertas(id_ofertas) ON DELETE CASCADE
);

-- Índices para mejorar el rendimiento
CREATE INDEX IF NOT EXISTS idx_ofertas_categoria ON ofertas(id_categoria);
CREATE INDEX IF NOT EXISTS idx_ofertas_activo ON ofertas(activo);
CREATE INDEX IF NOT EXISTS idx_ofertas_estado ON ofertas(estado);
CREATE INDEX IF NOT EXISTS idx_ofertasmedia_oferta ON ofertasmedia(id_ofertas);
CREATE INDEX IF NOT EXISTS idx_descuentos_oferta ON preciosdescuentos(id_ofertas);
CREATE INDEX IF NOT EXISTS idx_resenas_oferta ON resenas(id_ofertas);

-- Datos de ejemplo (opcional)
-- Insertar categorías de ejemplo
INSERT INTO categorias (detalle) VALUES 
    ('Electrónica'),
    ('Ropa'),
    ('Hogar'),
    ('Deportes'),
    ('Libros')
ON CONFLICT DO NOTHING;

-- Insertar una oferta de ejemplo
INSERT INTO ofertas (proveedor_id, titulo, id_categoria, descripcion, precio_base, estado, activo)
VALUES 
    (1, 'Laptop HP i5 8GB RAM', 1, 'Laptop HP con procesador Intel i5, 8GB de RAM y 256GB SSD', 899.99, 'publicado', true),
    (2, 'Smartphone Samsung Galaxy', 1, 'Smartphone con pantalla AMOLED de 6.5 pulgadas', 599.99, 'publicado', true),
    (3, 'Camiseta Nike Deportiva', 2, 'Camiseta deportiva de alta calidad', 29.99, 'publicado', true)
ON CONFLICT DO NOTHING;

-- Verificar las tablas creadas
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
ORDER BY table_name;
