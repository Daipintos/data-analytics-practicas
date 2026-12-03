# RetailPro (TechStore) — Data Analytics & BI Project

Proyecto de modelado de datos, consultas SQL y visualización en Power BI desarrollado a lo largo de la carrera de Data Analytics, orientado al análisis de ventas, clientes, productos y rendimiento comercial sobre la base **`Ventas_Tech_DB`**.

## Herramientas utilizadas
* **SQL Server / T-SQL (SSMS):** Creación del esquema relacional (`categorias`, `clientes`, `productos`, `ventas`) y consultas analíticas de negocio.
* **Power BI Desktop / Power Query:** Transformación ETL (`Pipeline_ETL_Dataset.xlsx`), modelado dimensional estrella (`dim_clientes`, `dim_productos`, `dim_categorias`, `fact_ventas`) y métricas DAX.
* **Git / GitHub:** Control de versiones y documentación del proyecto.

## Archivos principales del repositorio
* `ventas_tech_db.sql` — Script de creación de la base `Ventas_Tech_DB`, tablas e inserción de registros de prueba.
* `m4_consultas_negocio.sql` — Consultas de resumen ejecutivo mensual y ranking de productos.
* `m5_consultas_joins.sql` — Vista base con `INNER JOIN` combinando ventas y dimensiones para análisis en BI.

## Cómo ejecutar los scripts SQL
1. Abrí **SQL Server Management Studio (SSMS)** y conectate a tu instancia local (`SQLEXPRESS`).
2. Ejecutá primero `ventas_tech_db.sql` para crear la base `Ventas_Tech_DB` y cargar las 4 tablas con sus datos de ejemplo.
3. Asegurate de tener seleccionada la base `Ventas_Tech_DB` (o ejecutá `USE Ventas_Tech_DB;`).
4. Corré los scripts de análisis (`m4_consultas_negocio.sql` y `m5_consultas_joins.sql`) para validar los resultados.

> **Nota** Los datos cargados corresponden a un dataset de práctica acotado con fines académicos.
