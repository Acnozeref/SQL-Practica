
-- ==========================================================
-- TEMA 22: SUBCONSULTAS (SUBQUERIES)
-- ==========================================================
--
-- DESCRIPCIÓN:
-- Una subconsulta es una consulta SQL dentro de otra consulta.
-- Su resultado puede utilizarse para filtrar, comparar o
-- proporcionar información a la consulta principal.
--
-- ==========================================================
-- 1. SUBCONSULTAS ESCALARES
-- ==========================================================
--
-- Devuelven un único valor.
-- Se pueden utilizar con operadores como:
-- =, >, <, >=, <=, <>
--
-- EJEMPLO:
-- Encontrar empleados cuyo salario supera el promedio general.
--
SELECT nombre, salario
FROM empleados
WHERE salario > (
    SELECT AVG(salario)
    FROM empleados
);

-- Comparar con el salario de un empleado específico.
SELECT nombre, salario
FROM empleados
WHERE salario > (
    SELECT salario
    FROM empleados
    WHERE nombre = 'Pedro'
);

-- ==========================================================
-- 2. IN Y NOT IN
-- ==========================================================
--
-- IN:
-- Comprueba si un valor coincide con alguno de los valores
-- devueltos por la subconsulta.
--
-- NOT IN:
-- Comprueba si un valor no coincide con ninguno.
--
-- EJEMPLO:
-- Empleados pertenecientes a departamentos donde trabajan
-- analistas.
--
SELECT nombre, departamento_id
FROM empleados
WHERE departamento_id IN (
    SELECT departamento_id
    FROM empleados
    WHERE puesto = 'Analista'
);

-- Empleados pertenecientes a departamentos donde no trabajan
-- analistas.
SELECT nombre, departamento_id
FROM empleados
WHERE departamento_id NOT IN (
    SELECT departamento_id
    FROM empleados
    WHERE puesto = 'Analista'
);

-- IMPORTANTE:
-- NOT IN puede producir resultados inesperados si la
-- subconsulta devuelve algún NULL.

-- ==========================================================
-- 3. EXISTS Y NOT EXISTS
-- ==========================================================
--
-- EXISTS:
-- Comprueba si la subconsulta devuelve al menos una fila.
--
-- NOT EXISTS:
-- Comprueba que la subconsulta no devuelva ninguna fila.
--
-- SELECT 1 se utiliza porque solo interesa comprobar
-- la existencia de registros, no recuperar sus columnas.
--
-- EJEMPLO:
-- Empleados que tienen un departamento existente.
--
SELECT nombre, departamento_id
FROM empleados e
WHERE EXISTS (
    SELECT 1
    FROM departamentos d
    WHERE d.id = e.departamento_id
);

-- Empleados que no tienen un departamento existente.
SELECT nombre, departamento_id
FROM empleados e
WHERE NOT EXISTS (
    SELECT 1
    FROM departamentos d
    WHERE d.id = e.departamento_id
);

-- ==========================================================
-- 4. SUBCONSULTAS CORRELACIONADAS
-- ==========================================================
--
-- Son subconsultas que dependen de un valor de la consulta
-- externa.
--
-- En el ejemplo anterior:
-- e.departamento_id pertenece a la consulta externa.
-- d.id pertenece a la consulta interna.
--
-- La subconsulta utiliza el departamento del empleado
-- que está evaluando la consulta externa.
--
-- ==========================================================
-- 5. ANY Y ALL
-- ==========================================================
--
-- ANY:
-- La comparación debe cumplirse con al menos un resultado.
--
-- ALL:
-- La comparación debe cumplirse con todos los resultados.
--
-- EJEMPLO ANY:
-- Empleados que ganan más que al menos un analista.
--
SELECT nombre, salario
FROM empleados
WHERE salario > ANY (
    SELECT salario
    FROM empleados
    WHERE puesto = 'Analista'
);

-- EJEMPLO ALL:
-- Empleados que ganan más que todos los analistas.
--
SELECT nombre, salario
FROM empleados
WHERE salario > ALL (
    SELECT salario
    FROM empleados
    WHERE puesto = 'Analista'
);

-- Empleados que ganan menos que todos los empleados
-- del departamento de Desarrollo.
--
SELECT nombre, salario
FROM empleados
WHERE salario < ALL (
    SELECT salario
    FROM empleados
    WHERE departamento_id = 1
);

-- Empleados que ganan menos que al menos un empleado
-- del departamento de Desarrollo.
--
SELECT nombre, salario
FROM empleados
WHERE salario < ANY (
    SELECT salario
    FROM empleados
    WHERE departamento_id = 1
);

-- ==========================================================
-- 6. SUBCONSULTAS EN FROM (DERIVED TABLES)
-- ==========================================================
--
-- Permiten utilizar el resultado de una subconsulta
-- como una tabla dentro de la consulta principal.
--
-- Es obligatorio asignar un alias a la tabla derivada.
--
-- EJEMPLO:
-- Calcular el promedio salarial de cada departamento
-- y mostrar aquellos cuyo promedio supera 20000.
--
SELECT *
FROM (
    SELECT
        departamento_id,
        AVG(salario) AS promedio
    FROM empleados
    GROUP BY departamento_id
) AS resumen
WHERE promedio > 20000;

-- ==========================================================
-- 7. EJERCICIO PENDIENTE
-- ==========================================================
--
-- OBJETIVO:
-- Encontrar empleados cuyo salario sea superior al promedio
-- salarial de su propio departamento.
--
-- CONDICIONES:
-- 1. La subconsulta en FROM debe calcular el promedio
--    salarial de cada departamento.
--
-- 2. La consulta externa debe relacionar ese resultado
--    con la tabla empleados.
--
-- 3. Utilizar JOIN para relacionar ambas consultas.
--
-- 4. Mostrar:
--    - nombre del empleado.
--    - salario del empleado.
--    - promedio salarial del departamento.
--
-- PISTA:
-- Necesitarás disponer del departamento_id y del promedio
-- salarial en la tabla derivada.
--
-- ESCRIBE AQUÍ TU SOLUCIÓN:

-- ==========================================================
-- CONCEPTOS IMPORTANTES
-- ==========================================================
--
-- SUBCONSULTA ESCALAR:
-- Devuelve un único valor.
--
-- IN / NOT IN:
-- Comprueban pertenencia a un conjunto de resultados.
--
-- EXISTS / NOT EXISTS:
-- Comprueban la existencia de registros.
--
-- SUBCONSULTA CORRELACIONADA:
-- Depende de valores de la consulta externa.
--
-- ANY:
-- La comparación se cumple con al menos un resultado.
--
-- ALL:
-- La comparación se cumple con todos los resultados.
--
-- DERIVED TABLE:
-- Utiliza una subconsulta como tabla dentro de FROM.
--
-- ==========================================================
-- FIN DEL TEMA 22
-- ==========================================================

