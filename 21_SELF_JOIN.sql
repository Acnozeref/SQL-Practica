
-- ==========================================================
-- TEMA 21: SELF JOIN
-- ==========================================================
--
-- DESCRIPCIÓN:
-- SELF JOIN es una técnica que permite relacionar una tabla
-- consigo misma utilizando alias para representar distintos
-- registros o roles de una misma tabla.
--
-- EJEMPLO:
-- Relacionar empleados con sus respectivos supervisores.
--
-- En este caso, la tabla empleados se utiliza dos veces:
-- empleado  = persona supervisada.
-- supervisor = persona que ejerce de supervisor.
--
-- 1. PREPARACIÓN
--
-- Agregamos una columna para almacenar el ID del supervisor.
-- Este ID corresponde a otro registro de la misma tabla.
--
-- 2. ASIGNACIÓN DE SUPERVISORES
--
-- Carlos (ID 1) supervisa a Ana y Luis.
-- Ana (ID 2) supervisa a Maria.
-- Luis (ID 3) supervisa a Pedro.
--
-- 3. SINTAXIS
--
-- SELECT columnas
-- FROM tabla AS alias1
-- JOIN tabla AS alias2
-- ON alias1.columna = alias2.columna;
--
-- 4. INNER JOIN
--
-- Muestra únicamente empleados que tienen un supervisor
-- correspondiente.
--
-- ON relaciona los registros mediante sus IDs.
-- SELECT obtiene el nombre del supervisor.
--
-- 5. LEFT JOIN
--
-- Conserva todos los empleados, incluso aquellos que no
-- tienen supervisor.
--
-- Si no existe coincidencia, los datos del supervisor
-- aparecerán como NULL.
--
-- 6. CONCEPTOS IMPORTANTES
--
-- - SELF JOIN no es un tipo de JOIN independiente.
-- - Se utiliza la misma tabla con diferentes alias.
-- - Los alias permiten distinguir los roles de cada registro.
-- - ON establece la relación entre ambos registros.
-- - SELECT determina qué columnas queremos visualizar.
--
-- ==========================================================
-- CONSULTAS
-- ==========================================================

-- 1. Agregar columna de supervisor
ALTER TABLE empleados
ADD COLUMN supervisor_id INTEGER;

-- 2. Asignar supervisores
UPDATE empleados
SET supervisor_id = 1
WHERE id IN (2, 3);

UPDATE empleados
SET supervisor_id = 2
WHERE id = 4;

UPDATE empleados
SET supervisor_id = 3
WHERE id = 5;

-- 3. Verificar asignaciones
SELECT id, nombre, supervisor_id
FROM empleados
WHERE supervisor_id IS NOT NULL;

-- 4. SELF JOIN con INNER JOIN
SELECT
    empleado.nombre AS empleado,
    supervisor.nombre AS supervisor
FROM empleados AS empleado
INNER JOIN empleados AS supervisor
ON empleado.supervisor_id = supervisor.id;

-- 5. SELF JOIN con LEFT JOIN
SELECT
    empleado.nombre AS empleado,
    supervisor.nombre AS supervisor
FROM empleados AS empleado
LEFT JOIN empleados AS supervisor
ON empleado.supervisor_id = supervisor.id;

-- 6. SELF JOIN mostrando más información
SELECT
    empleado.nombre AS empleado,
    empleado.puesto,
    supervisor.nombre AS supervisor
FROM empleados AS empleado
LEFT JOIN empleados AS supervisor
ON empleado.supervisor_id = supervisor.id
ORDER BY empleado ASC;

-- ==========================================================
-- FIN DEL TEMA 21
-- ==========================================================

