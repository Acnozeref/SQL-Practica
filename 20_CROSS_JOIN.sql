
-- ==========================================================
-- TEMA 20: CROSS JOIN
-- ==========================================================
--
-- DESCRIPCIÓN:
-- CROSS JOIN combina cada registro de una tabla con todos
-- los registros de otra tabla.
--
-- Genera un producto cartesiano entre ambas tablas.
--
-- A diferencia de otros JOIN, no necesita una condición ON.
--
-- ----------------------------------------------------------
-- 1. SINTAXIS
-- ----------------------------------------------------------
--
-- SELECT columnas
-- FROM tabla_izquierda
-- CROSS JOIN tabla_derecha;
--


-- ----------------------------------------------------------
-- 2. CONSULTA BÁSICA
-- ----------------------------------------------------------
--
-- Combina todos los empleados con todos los departamentos.
--

SELECT
    e.nombre AS empleado,
    d.nombre AS departamento
FROM empleados AS e
CROSS JOIN departamentos AS d;


-- ----------------------------------------------------------
-- 3. ORDENAR RESULTADOS
-- ----------------------------------------------------------
--
-- ORDER BY permite ordenar las combinaciones obtenidas.
--
-- ASC: orden ascendente.
-- DESC: orden descendente.
--

SELECT
    e.nombre AS empleado,
    d.nombre AS departamento
FROM empleados AS e
CROSS JOIN departamentos AS d
ORDER BY e.nombre ASC;


-- ----------------------------------------------------------
-- 4. PRODUCTO CARTESIANO
-- ----------------------------------------------------------
--
-- CROSS JOIN multiplica la cantidad de registros
-- de ambas tablas.
--
-- Ejemplo de nuestra base de datos:
--
-- empleados: 22 registros.
-- departamentos: 7 registros.
--
-- Resultado:
-- 22 x 7 = 154 combinaciones.
--
-- Fórmula:
-- cantidad de filas = filas tabla 1 x filas tabla 2
--


-- ----------------------------------------------------------
-- 5. CONSIDERACIONES
-- ----------------------------------------------------------
--
-- - Genera todas las combinaciones posibles.
-- - No necesita una condición ON.
-- - No busca coincidencias entre las tablas.
-- - Puede generar una cantidad elevada de registros.
-- - Es útil para crear combinaciones de datos,
--   posibilidades y escenarios.
--
-- ==========================================================
-- COMPARACIÓN DE JOIN
-- ==========================================================
--
-- INNER JOIN: solamente coincidencias.
-- LEFT JOIN: conserva todos los registros de la izquierda.
-- RIGHT JOIN: conserva todos los registros de la derecha.
-- FULL OUTER JOIN: conserva todos los registros de ambas.
-- CROSS JOIN: genera todas las combinaciones posibles.
--
-- ==========================================================
-- FIN DEL TEMA 20: CROSS JOIN
-- ==========================================================

