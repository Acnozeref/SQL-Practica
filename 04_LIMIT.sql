
/*
==================================================
TEMA 04: LIMIT
==================================================

Descripción:
LIMIT permite establecer la cantidad máxima de
registros que devuelve una consulta.

Sintaxis:

SELECT columnas
FROM tabla
LIMIT cantidad;

Objetivo:
Aprender a limitar resultados y combinar LIMIT
con WHERE y ORDER BY.

*/


-- ================================================
-- 1. LIMIT BÁSICO
-- ================================================

-- Mostrar solamente los primeros 5 registros.

SELECT *
FROM empleados
LIMIT 5;


-- ================================================
-- 2. LIMIT CON ORDER BY
-- ================================================

-- Obtener los 3 salarios más altos.

SELECT *
FROM empleados
ORDER BY salario DESC
LIMIT 3;


-- ================================================
-- 3. LIMIT CON WHERE
-- ================================================

-- Obtener 5 empleados mayores de 25 años.

SELECT *
FROM empleados
WHERE edad > 25
LIMIT 5;


-- ================================================
-- 4. COMBINACIÓN DE WHERE, ORDER BY Y LIMIT
-- ================================================

-- Filtrar empleados mayores de 25 años.
-- Ordenarlos por edad de menor a mayor.
-- Mostrar solamente los primeros 5.

SELECT *
FROM empleados
WHERE edad > 25
ORDER BY edad ASC
LIMIT 5;
