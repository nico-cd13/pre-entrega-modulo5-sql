# Pre-entrega 5 - SQL Avanzado

**Curso:** SQL - Coderhouse  
**Alumno:** Nicolás Chares Daqua

## Objetivo

Analizar el desempeño comercial de las categorías de productos mediante sus ventas mensuales, ranking, ingresos acumulados y rendimiento respecto de su promedio histórico.

## Instrucciones de ejecución

1. Conectarse a la base de datos `mi_primera_db` desde pgAdmin 4.
2. Verificar que se encuentre disponible el esquema `practica_m4` con los datos del Módulo 4.
3. Ejecutar el archivo `preentrega_analisis_avanzado.sql`.

## Criterios de análisis

- Los ingresos se calculan a partir de las cantidades vendidas y el precio unitario registrado de cada producto.
- El promedio histórico contempla todos los meses con ventas de cada categoría, incluyendo el mes evaluado.
- Se consideran exitosos los meses que alcanzan o superan dicho promedio.

## Resultados

El reporte devuelve ocho registros correspondientes al período comprendido entre marzo y mayo de 2024, de los cuales tres presentan un desempeño exitoso y cinco se encuentran por debajo de su promedio histórico.

El script fue ejecutado y validado en pgAdmin 4.
