-- ══════════════════════════════════════════
-- MiniStore — Schema y datos de prueba
-- ══════════════════════════════════════════

-- DDL

CREATE DATABASE MiniStore;
USE MiniStore;

DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;

-- Tabla de catálogo de productos
CREATE TABLE productos (
    producto_id INT IDENTITY(101,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10,2)
);

-- Tabla de transacciones de ventas
CREATE TABLE ventas (
    venta_id INT IDENTITY(1,1) PRIMARY KEY,
    producto_id INT,
    cliente_id INT,
    cantidad INT NOT NULL,
    fecha_venta DATE NOT NULL
);

-- DML

-- Datos: productos del catálogo (incluye productos nunca vendidos)
INSERT INTO productos VALUES 
('Laptop Pro 15', 'Computación', 1200.00),
('Mouse Inalámbrico', 'Accesorios', 28.00),
('Monitor 4K 27"', 'Computación', 450.00),
('Teclado Mecánico', 'Accesorios', 95.00),
('Auriculares BT Pro', 'Audio', 120.00),
('SSD Externo 1TB', 'Almacenamiento', 130.00),
('Webcam HD 1080p', 'Accesorios', 85.00),
-- Estos dos productos NUNCA fueron vendidos (importantes para el LEFT JOIN)
('Hub USB-C 7p', 'Accesorios', 45.00),
('Parlante Bluetooth', 'Audio',  60.00);

-- Datos: ventas (incluye un producto_id inexistente en el catálogo)
INSERT INTO ventas VALUES 
(101, 201, 2, '2024-01-05'),
(102, 202, 5, '2024-01-08'),
(103, 203, 1, '2024-01-12'),
(101, 201, 1, '2024-02-03'),
(104, 204, 3, '2024-02-10'),
(105, 202, 2, '2024-02-18'),
(106, 205, 3, '2024-03-05'),
(102, 203, 8, '2024-03-12'),
(107, 204, 2, '2024-03-20'),
-- Esta venta tiene un producto_id que NO existe en el catálogo (importante para el RIGHT JOIN)
(999, 205, 1, '2024-03-25');