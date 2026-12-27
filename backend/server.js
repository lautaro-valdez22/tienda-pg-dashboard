import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import pg from "pg";

dotenv.config();

const app = express();
app.use(cors());

const pool = new pg.Pool();

app.get("/api/dashboard", async (req, res) => {
  try {
    const [kpisRes, pedidosRes, productosRes] = await Promise.all([
      pool.query(`
        SELECT
          (SELECT COUNT(*) FROM clientes)::int AS total_clientes,
          (SELECT COUNT(*) FROM pedidos WHERE estado <> 'cancelado')::int AS pedidos_activos,
          (SELECT COALESCE(SUM(dp.cantidad * dp.precio_unitario), 0)
           FROM detalle_pedidos dp
           JOIN pedidos p ON p.pedido_id = dp.pedido_id
           WHERE p.estado IN ('pagado', 'enviado'))::numeric AS ingresos_confirmados,
          (SELECT COUNT(*) FROM productos WHERE activo = TRUE AND stock <= 15)::int AS alertas_stock;
      `),
      pool.query(`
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
      `),
      pool.query(`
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
      `)
    ]);

    res.json({
      kpis: kpisRes.rows[0],
      pedidos: pedidosRes.rows,
      productos: productosRes.rows
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Error consultando PostgreSQL" });
  }
});

const port = process.env.PORT || 3000;
app.listen(port, () => {
  console.log(`API corriendo en http://localhost:${port}/api/dashboard`);
});