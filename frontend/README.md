# tienda-pg-dashboard

Proyecto de práctica y portafolio con **PostgreSQL (administrado en pgAdmin)**, una API REST en **Node.js + Express** y un panel web en **HTML/CSS/JS**.

## Estructura
- `database/01_schema.sql`: modelo relacional (`clientes`, `categorias`, `productos`, `pedidos`, `detalle_pedidos`), claves foráneas y restricciones `CHECK`.
- `database/02_seed.sql`: datos iniciales de prueba.
- `database/03_queries.sql`: consultas de KPIs, catálogo e historial de pedidos.
- `backend/`: servidor Express (`GET /api/dashboard`) conectado a PostgreSQL mediante `pg`.
- `frontend/index.html`: tablero con KPIs, búsqueda y filtro por estado.

## Puesta en marcha
1. En **pgAdmin**, crea la base `tienda_pg` y ejecuta `database/01_schema.sql` y luego `database/02_seed.sql` en el Query Tool.
2. Copia `backend/.env.example` a `backend/.env` y completa tus credenciales.
3. Instala dependencias y arranca la API:
   ```bash
   cd backend
   npm install express pg cors dotenv
   npm start