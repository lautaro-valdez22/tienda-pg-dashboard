-- KPIs del panel
SELECT
    (SELECT COUNT(*) FROM clientes)::int AS total_clientes,
    (SELECT COUNT(*) FROM pedidos WHERE estado <> 'cancelado')::int AS pedidos_activos,
    (SELECT COALESCE(SUM(dp.cantidad * dp.precio_unitario), 0)
     FROM detalle_pedidos dp
     JOIN pedidos p ON p.pedido_id = dp.pedido_id
     WHERE p.estado IN ('pagado', 'enviado'))::numeric AS ingresos_confirmados,
    (SELECT COUNT(*) FROM productos WHERE activo = TRUE AND stock <= 15)::int AS alertas_stock;

-- Catálogo de productos
SELECT
    pr.producto_id,
    pr.nombre AS producto,
    ca.nombre AS categoria,
    pr.precio::numeric,
    pr.stock,
    pr.activo
FROM productos pr
JOIN categorias ca ON ca.categoria_id = pr.categoria_id
ORDER BY ca.nombre, pr.nombre;

-- Historial de pedidos con total
SELECT
    p.pedido_id,
    c.nombre AS cliente,
    c.ciudad,
    TO_CHAR(p.fecha_pedido, 'YYYY-MM-DD') AS fecha_pedido,
    p.estado,
    COALESCE(SUM(dp.cantidad * dp.precio_unitario), 0)::numeric AS total_pedido
FROM pedidos p
JOIN clientes c ON c.cliente_id = p.cliente_id
LEFT JOIN detalle_pedidos dp ON dp.pedido_id = p.pedido_id
GROUP BY p.pedido_id, c.nombre, c.ciudad, p.fecha_pedido, p.estado
ORDER BY p.fecha_pedido DESC;