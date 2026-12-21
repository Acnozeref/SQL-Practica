
-- ==========================================================
-- TEMA 19: FULL OUTER JOIN
-- ==========================================================
--
-- DESCRIPCIÓN:
-- FULL OUTER JOIN combina registros de dos tablas,
-- conservando todos los registros de ambas, incluso
-- cuando no existen coincidencias entre ellas.
--
-- En este tema relacionamos:
-- empleados y departamentos.
--
-- La relación se realiza mediante:
-- empleados.departamento_id = departamentos.id
--
-- ----------------------------------------------------------
-- 1. SINTAXIS
-- ----------------------------------------------------------
--
-- SELECT columnas
-- FROM tabla_izquierda
-- FULL OUTER JOIN tabla_derecha
-- ON condicion;
--


-- ----------------------------------------------------------
-- 2. CONSULTA BÁSICA
-- ----------------------------------------------------------
--
-- Muestra los empleados y sus departamentos.
-- Conserva todos los registros de ambas tablas.
--

SELECT
    e.nombre AS empleado,
    d.nombre AS departamento
FROM empleados AS e
FULL OUTER JOIN departamentos AS d
ON e.departamento_id = d.id;


-- ----------------------------------------------------------
-- 3. SELECCIONAR MÁS COLUMNAS
-- ----------------------------------------------------------
--
-- Podemos seleccionar columnas adicionales de ambas tablas.
--

SELECT
    e.nombre AS empleado,
    e.puesto,
    d.nombre AS departamento
FROM empleados AS e
FULL OUTER JOIN departamentos AS d
ON e.departamento_id = d.id;


-- ----------------------------------------------------------
-- 4. ORDENAR RESULTADOS
-- ----------------------------------------------------------
--
-- ORDER BY permite ordenar los resultados.
--
-- ASC: orden ascendente.
-- DESC: orden descendente.
--
-- NULLS LAST permite colocar los valores NULL al final.
--

SELECT
    e.nombre AS empleado,
    e.puesto,
    d.nombre AS departamento
FROM empleados AS e
FULL OUTER JOIN departamentos AS d
ON e.departamento_id = d.id
ORDER BY d.nombre ASC NULLS LAST;


-- ----------------------------------------------------------
-- 5. REGISTROS SIN COINCIDENCIA
-- ----------------------------------------------------------
--
-- FULL OUTER JOIN conserva los registros sin coincidencia
-- de ambas tablas.
--
-- Ejemplos de nuestra base de datos:
--
-- - Sofia aparece sin departamento asignado.
-- - Recursos Humanos aparece sin empleados asignados.
--
-- Las columnas de la tabla que no tiene coincidencia
-- mostrarán NULL.
--


-- ----------------------------------------------------------
-- 6. CONSIDERACIONES
-- ----------------------------------------------------------
--
-- - Conserva todos los registros de ambas tablas.
-- - ON establece la condición de relación.
-- - Los registros sin coincidencia muestran NULL.
-- - Se puede combinar con ORDER BY para ordenar resultados.
-- - Es útil para detectar registros sin correspondencia
--   entre dos tablas.
--
-- ==========================================================
-- COMPARACIÓN DE JOIN
-- ==========================================================
--
-- INNER JOIN: solamente coincidencias.
-- LEFT JOIN: conserva todos los registros de la izquierda.
-- RIGHT JOIN: conserva todos los registros de la derecha.
-- FULL OUTER JOIN: conserva todos los registros de ambas.
--
-- ==========================================================
-- FIN DEL TEMA 19: FULL OUTER JOIN
-- ==========================================================

