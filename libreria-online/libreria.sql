-- ==========================================
-- FASE 1: DISEÑO Y CREACIÓN DE LA ESTRUCTURA
-- ==========================================

-- Tabla de libros: almacena el catálogo de la librería
CREATE TABLE libros (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    autor VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    precio NUMERIC(10, 2) NOT NULL CHECK (precio > 0),
    stock INTEGER DEFAULT 0 CHECK (stock >= 0)
);

-- Tabla de clientes: almacena los datos de quienes compran
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    direccion VARCHAR(255) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT NOW()
);

-- Tabla de pedidos: registra cada compra realizada
CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER REFERENCES clientes(id) ON DELETE SET NULL,
    fecha TIMESTAMP DEFAULT NOW(),
    total NUMERIC(10, 2) NOT NULL CHECK (total > 0)
);

-- Tabla intermedia detalle_pedidos: resuelve la relación N:M entre pedidos y libros
CREATE TABLE detalle_pedidos (
    id SERIAL PRIMARY KEY,
    pedido_id INTEGER NOT NULL REFERENCES pedidos(id) ON DELETE CASCADE,
    libro_id INTEGER NOT NULL REFERENCES libros(id) ON DELETE RESTRICT,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMERIC(10, 2) NOT NULL CHECK (precio_unitario > 0),
    UNIQUE (pedido_id, libro_id)
);

-- ==========================================
-- FASE 2: DATOS DE PRUEBA
-- ==========================================

-- 5 libros con precios variados ($10-$50) y distintos niveles de stock
INSERT INTO libros (titulo, autor, isbn, precio, stock) VALUES
    ('Cien años de soledad', 'Gabriel García Márquez', '978-0307474728', 25.00, 10),
    ('El amor en los tiempos del cólera', 'Gabriel García Márquez', '978-0307389732', 19.50, 3),
    ('Ficciones', 'Jorge Luis Borges', '978-0802130303', 15.00, 8),
    ('Pedro Páramo', 'Juan Rulfo', '978-0802133908', 12.00, 2),
    ('Rayuela', 'Julio Cortázar', '978-0394752846', 45.00, 0);

-- 4 clientes con emails únicos (el 4to tiene registro antiguo para probar eliminación)
INSERT INTO clientes (nombre, email, direccion, fecha_registro) VALUES
    ('Ana Pérez', 'ana.perez@mail.com', 'Av. Siempre Viva 123', DEFAULT),
    ('Bruno Silva', 'bruno.silva@mail.com', 'Calle Central 456', DEFAULT),
    ('Carla Soto', 'carla.soto@mail.com', 'Pasaje Norte 789', DEFAULT),
    ('Diego López', 'diego.lopez@mail.com', 'Ruta Sur 321', NOW() - INTERVAL '8 months');

-- 6 pedidos distribuidos entre Ana (1), Bruno (2) y Carla (3). Diego (4) queda sin pedidos.
INSERT INTO pedidos (cliente_id, fecha, total) VALUES
    (1, NOW() - INTERVAL '30 days', 44.50),
    (1, NOW() - INTERVAL '10 days', 25.00),
    (2, NOW() - INTERVAL '25 days', 30.00),
    (2, NOW() - INTERVAL '5 days', 39.00),
    (3, NOW() - INTERVAL '15 days', 24.00),
    (3, NOW() - INTERVAL '2 days', 50.00);

-- Detalles de pedidos: conecta cada pedido con los libros comprados
-- Nota: el libro 5 (Rayuela) no se incluye para probar la consulta de "libros nunca vendidos"
INSERT INTO detalle_pedidos (pedido_id, libro_id, cantidad, precio_unitario) VALUES
    (1, 1, 1, 25.00),
    (1, 2, 1, 19.50),
    (2, 1, 1, 25.00),
    (3, 3, 2, 15.00),
    (4, 2, 2, 19.50),
    (5, 4, 2, 12.00),
    (6, 1, 2, 25.00);

-- Verificación de registros cargados por tabla
SELECT 'libros' AS tabla, COUNT(*) FROM libros
UNION ALL
SELECT 'clientes', COUNT(*) FROM clientes
UNION ALL
SELECT 'pedidos', COUNT(*) FROM pedidos
UNION ALL
SELECT 'detalle_pedidos', COUNT(*) FROM detalle_pedidos;

-- ==========================================
-- FASE 3: CONSULTAS ESENCIALES
-- ==========================================

-- 1. Libros disponibles (stock > 0) ordenados por precio ascendente
SELECT titulo, autor, precio, stock
FROM libros
WHERE stock > 0
ORDER BY precio ASC;

-- 2. Pedidos de un cliente específico (cliente_id = 1) ordenados por fecha descendente
SELECT id, fecha, total
FROM pedidos
WHERE cliente_id = 1
ORDER BY fecha DESC;

-- 3. Detalle completo de un pedido (pedido_id = 1)
SELECT
    c.nombre AS cliente,
    p.fecha,
    l.titulo AS libro,
    dp.cantidad,
    dp.precio_unitario
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id
JOIN detalle_pedidos dp ON p.id = dp.pedido_id
JOIN libros l ON dp.libro_id = l.id
WHERE p.id = 1;


