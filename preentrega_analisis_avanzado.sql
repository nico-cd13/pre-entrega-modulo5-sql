-- Pre-Entrega 5: Análisis avanzado con Window Functions

-- Para ejecutar este script, conectarse a la base de datos mi_primera_db.
-- Se utilizan las tablas del esquema practica_m4, correspondiente al Módulo 4.

SET search_path TO practica_m4;

--CTE 1: Ventas mensuales por categoría

--Se agrupan las ventas por mes y categoría para analizar la evolución de los ingresos a lo largo del tiempo.
--Los ingresos se calculan a partir de las cantidades vendidas y el precio unitario de cada producto. 
--Se consideran únicamente los meses con ventas de cada categoría.

WITH ventas_mensuales AS (

SELECT DATE_TRUNC('month', v.fecha)::DATE AS mes,
	   c.categoria_id,
	   c.nombre_categoria,
	   SUM(v.cantidad * p.precio) AS total_ventas
	FROM ventas AS v
	INNER JOIN productos AS p
	ON v.producto_id = p.producto_id
	INNER JOIN categorias AS c
	ON p.id_categoria = c.categoria_id
	GROUP BY mes, c.categoria_id, c.nombre_categoria
),

--CTE 2: Indicadores de desempeño 

--Se busca identificar las categorías que lideran las ventas de cada mes, analizar la evolución de sus ingresos acumulados y evaluar su desempeño respecto de su promedio histórico de ventas.

metricas_ventana AS (
SELECT mes,
	   categoria_id,
	   nombre_categoria,
	   total_ventas,
	   RANK () OVER (
			PARTITION BY mes
			ORDER BY total_ventas DESC
	   ) AS ranking_ventas,
	   SUM (total_ventas) OVER (
		    PARTITION BY categoria_id
		    ORDER BY mes
	   ) AS ventas_acumuladas,
	   AVG (total_ventas) OVER (
			PARTITION BY categoria_id
	   ) AS promedio_historico
	   		
FROM ventas_mensuales
)

-- Reporte de desempeño comercial

--Se compara el rendimiento mensual de cada categoría con su promedio histórico para identificar los meses de mejor desempeño y aquellos que presentan oportunidades de mejora. 
--Se consideran exitosos los meses que alcanzan o superan dicho promedio.

SELECT mes,
	   nombre_categoria,
	   total_ventas,
	   ranking_ventas,
	   ventas_acumuladas,
CASE 
	WHEN (total_ventas >= promedio_historico) THEN 'Exitoso'
	ELSE 'Bajo el promedio'
END AS comparativa
FROM metricas_ventana
ORDER BY mes, ranking_ventas, categoria_id;


















