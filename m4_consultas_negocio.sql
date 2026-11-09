USE Ventas_Tech_DB; 
GO

--Consulta 1 — Resumen ejecutivo mensual--
SELECT 
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);
GO

--Consulta 2 — Ranking de productos--
SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_generado
FROM ventas
GROUP BY id_producto
ORDER BY total_generado DESC;
GO

--Consulta 3 — Clientes recurrentes--
SELECT 
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;
GO

--Consulta 4 — Productos por encima/por debajo del promedio--
WITH FacturacionPorProducto AS (
    SELECT 
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
),
PromedioGeneral AS (
    SELECT 
        AVG(total_facturado) AS promedio_facturacion
    FROM FacturacionPorProducto
)
SELECT 
    f.id_producto,
    f.total_facturado,
    CASE 
        WHEN f.total_facturado >= p.promedio_facturacion THEN 'Por encima'
        ELSE 'Por debajo'
    END AS clasificacion_promedio
FROM FacturacionPorProducto f
CROSS JOIN PromedioGeneral p
ORDER BY f.total_facturado DESC;
GO

--Bloque de cierre--
/*
1. Concentración de facturación en el Producto 1:
   El producto con id_producto = 1 generó $3.600 de los $6.444 totales, 
   concentrando el 55,86% de toda la facturación mensual con apenas 3 unidades vendidas.

2. El producto con id_producto = 2 lideró ampliamente,pero solo aportó $364 a los ingresos 
   (quedando 5° en facturación y por debajo del promedio).

3. El 100% de la cartera registrada (los 5 clientes) presentó recurrencia con exactamente 
   2 pedidos cada uno durante marzo. Sin embargo, el cliente 1 y el cliente 5 acumulan el 76% 
   del gasto total ($2.640 y $2.250 respectivamente), apalancados en compras de alto valor unitario.
*/