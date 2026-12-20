
-- ==========================================================
-- TEMA 17: LEFT JOIN
-- ==========================================================
--
-- DESCRIPCIÓN:
-- LEFT JOIN combina registros de dos tablas relacionadas,
-- conservando todos los registros de la tabla izquierda,
-- incluso cuando no existe una coincidencia en la derecha.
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
-- LEFT JOIN tabla_derecha
-- ON condicion;
--

SELECT
    e.nombre,
    d.nombre AS departamento
FROM empleados AS e
LEFT JOIN departamentos AS d
ON e.departamento_id = d.id;


-- ----------------------------------------------------------
-- 2. USO DE ALIAS
-- ----------------------------------------------------------
--
-- Los alias permiten utilizar nombres cortos para
-- referenciar las tablas durante la consulta.
--
-- e = empleados
-- d = departamentos
--

SELECT
    e.nombre AS empleado,
    d.nombre AS departamento
FROM empleados AS e
LEFT JOIN departamentos AS d
ON e.departamento_id = d.id;


-- ----------------------------------------------------------
-- 3. ORDENAR RESULTADOS
-- ----------------------------------------------------------
--
-- ORDER BY permite ordenar los resultados.
--
-- ASC: orden ascendente.
-- DESC: orden descendente.
--
-- En PostgreSQL, los valores NULL aparecen primero
-- cuando se utiliza ASC de forma predeterminada.
--

SELECT
    e.nombre AS empleado,
    d.nombre AS departamento
FROM empleados AS e
LEFT JOIN departamentos AS d
ON e.departamento_id = d.id
ORDER BY d.nombre ASC;


-- ----------------------------------------------------------
-- 4. USO DE WHERE CON LEFT JOIN
-- ----------------------------------------------------------
--
-- WHERE filtra los resultados después de realizar
-- la combinación entre las tablas.
--
-- IMPORTANTE:
-- Aunque LEFT JOIN conserva todos los registros de la
-- tabla izquierda, WHERE puede excluir aquellos que
-- no cumplen la condición.
--
-- Los empleados sin departamento tienen NULL en
-- la columna d.nombre.
--

SELECT
    e.nombre AS empleado,
    d.nombre AS departamento
FROM empleados AS e
LEFT JOIN departamentos AS d
ON e.departamento_id = d.id
WHERE d.nombre = 'Desarrollo';


-- ----------------------------------------------------------
-- 5. CONSIDERACIONES
-- ----------------------------------------------------------
--
-- - LEFT JOIN conserva todos los registros de la izquierda.
-- - Los registros sin coincidencia muestran NULL
--   en las columnas de la tabla derecha.
-- - ON establece la condición de relación.
-- - WHERE permite filtrar los resultados.
-- - Un filtro WHERE puede excluir registros que
--   originalmente fueron conservados por LEFT JOIN.
--
-- ==========================================================
-- FIN DEL TEMA 17: LEFT JOIN
-- ==========================================================

