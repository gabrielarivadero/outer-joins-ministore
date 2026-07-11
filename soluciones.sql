/*══════════════════════════════════════════
MiniStore — Soluciones con Outer JOINs
Autor: Gabriela Rivadero
══════════════════════════════════════════*/
USE MiniStore_DB;

-- Consulta de ejemplo — ventas con el nombre y el total de cada producto:
SELECT v.venta_id,
       p.nombre,
       p.categoria,
       v.cantidad,
       (v.cantidad * p.precio) AS total
FROM ventas v
INNER JOIN productos p ON v.producto_id = p.producto_id
ORDER BY v.venta_id;

/* CONSULTA 1 Productos que nunca fueron vendidos LEFT JOIN */

SELECT
    p.producto_id,
    p.nombre,
    p.categoria,
    p.precio,
    v.venta_id,
    v.cliente_id,
    v.cantidad,
    v.fecha_venta
FROM productos p
LEFT JOIN ventas v
       ON p.producto_id = v.producto_id
ORDER BY p.producto_id;

/*
CONSULTA 2 Ventas con productos inexistentes RIGHT JOIN */

SELECT
    v.venta_id,
    v.producto_id,
    v.cliente_id,
    v.cantidad,
    v.fecha_venta,
    p.nombre,
    p.categoria
FROM productos p
RIGHT JOIN ventas v
       ON p.producto_id = v.producto_id
WHERE p.producto_id IS NULL;

/* CONSULTA 3 Auditoría completa FULL OUTER JOIN */

/*══════════════════════════════════════════
CONSULTA 3
Vista completa de auditoría
FULL OUTER JOIN
══════════════════════════════════════════*/

SELECT
    p.producto_id,
    p.nombre,
    p.categoria,
    p.precio,
    v.venta_id,
    v.cliente_id,
    v.cantidad,
    v.fecha_venta
FROM productos p
FULL OUTER JOIN ventas v
       ON p.producto_id = v.producto_id
ORDER BY ISNULL(p.producto_id, v.producto_id);