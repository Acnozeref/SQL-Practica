
-- ==========================================================
-- TEMA 18: RIGHT JOIN
-- ==========================================================
--
-- DESCRIPCIÓN:
-- RIGHT JOIN combina registros de dos tablas relacionadas,
-- conservando todos los registros de la tabla derecha,
-- incluso cuando no existen coincidencias en la izquierda.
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
-- RIGHT JOIN tabla_derecha
-- ON condicion;
--


-- ----------------------------------------------------------
-- 2. CONSULTA BÁSICA
-- ----------------------------------------------------------
--
-- Muestra los empleados y sus departamentos.
-- Conserva todos los departamentos, tengan empleados o no.
--

SELECT
    e.nombre AS empleado,
    d.nombre AS departamento
FROM empleados AS e
RIGHT JOIN departamentos AS d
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

SELECT
    d.nombre AS departamento,
    e.nombre AS empleado
FROM empleados AS e
RIGHT JOIN departamentos AS d
ON e.departamento_id = d.id
ORDER BY d.nombre ASC;


-- ----------------------------------------------------------
-- 4. REGISTROS SIN COINCIDENCIA
-- ----------------------------------------------------------
--
-- Si un departamento no tiene empleados relacionados,
-- sus columnas correspondientes a empleados mostrarán NULL.
--
-- Ejemplo:
-- Recursos Humanos fue agregado sin empleados asignados.
--
-- El departamento aparece en el resultado porque RIGHT JOIN
-- conserva todos los registros de la tabla derecha.
--


-- ----------------------------------------------------------
-- 5. CONSIDERACIONES
-- ----------------------------------------------------------
--
-- - RIGHT JOIN conserva todos los registros de la derecha.
-- - Los registros sin coincidencia muestran NULL
--   en las columnas de la tabla izquierda.
-- - ON establece la condición de relación.
-- - WHERE puede filtrar los resultados obtenidos.
-- - RIGHT JOIN es equivalente a invertir las tablas
--   y utilizar LEFT JOIN.
--
-- ==========================================================
-- COMPARACIÓN DE JOIN
-- ==========================================================
--
-- INNER JOIN: solamente coincidencias.
-- LEFT JOIN: conserva todos los registros de la izquierda.
-- RIGHT JOIN: conserva todos los registros de la derecha.
--
-- ==========================================================
-- FIN DEL TEMA 18: RIGHT JOIN
-- ==========================================================

