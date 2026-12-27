INSERT INTO categorias (nombre) VALUES
    ('Remeras'),
    ('Buzos'),
    ('Pantalones'),
    ('Accesorios');

INSERT INTO clientes (nombre, email, ciudad, fecha_registro) VALUES
    ('Lucía Gómez', 'lucia.gomez@ejemplo.com', 'Tucumán', '2025-11-10'),
    ('Mateo Pérez', 'mateo.perez@ejemplo.com', 'Córdoba', '2026-01-18'),
    ('Sofía Ruiz', 'sofia.ruiz@ejemplo.com', 'Buenos Aires', '2026-02-05'),
    ('Julián Díaz', 'julian.diaz@ejemplo.com', 'Rosario', '2026-03-22'),
    ('Camila Sosa', 'camila.sosa@ejemplo.com', 'Tucumán', '2026-06-14');

INSERT INTO productos (categoria_id, nombre, precio, stock, activo) VALUES
    (1, 'Remera Oversize Negra', 24500.00, 35, TRUE),
    (1, 'Remera Básica Blanca', 19000.00, 50, TRUE),
    (2, 'Buzo Canguro Gris', 48000.00, 14, TRUE),
    (2, 'Campera Rompevientos', 72000.00, 0, FALSE),
    (3, 'Jean Recto Azul', 56000.00, 22, TRUE),
    (4, 'Gorra Trucker', 16500.00, 40, TRUE);

INSERT INTO pedidos (cliente_id, fecha_pedido, estado) VALUES
    (1, '2026-04-02 15:20:00-03', 'enviado'),
    (1, '2026-07-19 11:05:00-03', 'pagado'),
    (2, '2026-05-12 19:45:00-03', 'enviado'),
    (3, '2026-08-01 09:30:00-03', 'pendiente'),
    (4, '2026-09-10 17:10:00-03', 'cancelado');

INSERT INTO detalle_pedidos (pedido_id, producto_id, cantidad, precio_unitario) VALUES
    (1, 1, 2, 24500.00),
    (1, 6, 1, 16500.00),
    (2, 3, 1, 48000.00),
    (3, 5, 1, 56000.00),
    (3, 2, 2, 19000.00),
    (4, 1, 1, 24500.00),
    (5, 3, 1, 48000.00);