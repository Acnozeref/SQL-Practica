
/*
==================================================
TEMA 03: ORDER BY
==================================================

Descripción:
ORDER BY permite ordenar los registros de una consulta
según una o varias columnas.

Sintaxis:

SELECT columnas
FROM tabla
ORDER BY columna ASC | DESC;

ASC  = Orden ascendente.
DESC = Orden descendente.

Objetivo:
Aprender a ordenar resultados y combinar ORDER BY
con otros comandos SQL.

*/


-- ================================================
-- 1. ORDEN ASCENDENTE (ASC)
-- ================================================

-- Ordena los valores de menor a mayor.
-- ASC es el orden predeterminado.

SELECT *
FROM empleados
ORDER BY salario ASC;

-- ASC puede omitirse porque es el orden por defecto.

SELECT *
FROM empleados
ORDER BY salario;


-- ================================================
-- 2. ORDEN DESCENDENTE (DESC)
-- ================================================

-- Ordena los valores de mayor a menor.

SELECT *
FROM empleados
ORDER BY salario DESC;


-- ================================================
-- 3. ORDENAMIENTO POR TEXTO
-- ================================================

-- Ordena los nombres alfabéticamente (A-Z).

SELECT *
FROM empleados
ORDER BY nombre ASC;

-- Ordena los nombres en orden inverso (Z-A).

SELECT *
FROM empleados
ORDER BY nombre DESC;


-- ================================================
-- 4. ORDENAMIENTO POR MÚLTIPLES COLUMNAS
-- ================================================

-- Primero ordena por puesto alfabéticamente.
-- Después ordena por edad de menor a mayor
-- dentro de cada puesto.

SELECT *
FROM empleados
ORDER BY puesto ASC, edad ASC;

-- También podemos utilizar diferentes direcciones
-- de ordenamiento para cada columna.

SELECT *
FROM empleados
ORDER BY puesto ASC, salario DESC;


-- ================================================
-- 5. COMBINACIÓN DE WHERE Y ORDER BY
-- ================================================

-- Primero filtra los empleados mayores de 25 años.
-- Después ordena los resultados por salario
-- de menor a mayor.

SELECT *
FROM empleados
WHERE edad > 25
ORDER BY salario ASC;


-- ================================================
-- 6. ORDENAMIENTO CON VARIAS CONDICIONES
-- ================================================

-- Filtra empleados con salario superior a 15000.
-- Ordena primero por puesto y después por salario.

SELECT *
FROM empleados
WHERE salario > 15000
ORDER BY puesto ASC, salario DESC;