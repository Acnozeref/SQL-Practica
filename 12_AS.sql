```sql
/*
==================================================
TEMA 12: AS (ALIAS)
==================================================

DESCRIPCIÓN:
AS permite asignar nombres temporales (alias) a
columnas y tablas dentro de una consulta SQL.

Los alias facilitan la lectura de los resultados
y permiten utilizar nombres más descriptivos.

SINTAXIS:

-- Alias en columnas
SELECT columna AS nuevo_nombre
FROM tabla;

-- Alias en tablas
SELECT alias.columna
FROM tabla AS alias;

OBJETIVO:
Aprender a utilizar AS para renombrar columnas,
resultados de funciones y tablas temporalmente.


==================================================
1. ALIAS EN COLUMNAS
==================================================

Permite cambiar el nombre que aparece en el
encabezado de una columna en los resultados.

*/

SELECT nombre AS empleado
FROM empleados;


/*
==================================================
2. ALIAS EN VARIAS COLUMNAS
==================================================

Se pueden asignar alias a diferentes columnas
dentro de una misma consulta.
*/

SELECT nombre, salario AS sueldo
FROM empleados;


/*
==================================================
3. ALIAS EN FUNCIONES DE AGREGACIÓN
==================================================

AS permite asignar nombres descriptivos a los
resultados de funciones como COUNT, SUM, AVG,
MAX y MIN.
*/

SELECT AVG(salario) AS promedio_salarial
FROM empleados;


/*
==================================================
4. ALIAS CON GROUP BY
==================================================

Los alias permiten identificar mejor los
resultados de las agrupaciones y funciones
de agregación.
*/

SELECT puesto, SUM(salario) AS nomina_total
FROM empleados
GROUP BY puesto;


/*
==================================================
5. ALIAS EN TABLAS
==================================================

Permite asignar un nombre corto a una tabla
para referenciar sus columnas.

Es especialmente útil cuando se trabaja con
consultas que utilizan varias tablas.
*/

SELECT e.nombre, e.edad
FROM empleados AS e;


/*
==================================================
CONSIDERACIONES IMPORTANTES
==================================================

1. AS es opcional en PostgreSQL.

   Ejemplo:
   SELECT nombre empleado
   FROM empleados;

2. Los alias de columnas solo modifican el
   nombre mostrado en los resultados.
   No modifican la estructura de la tabla.

3. Los alias de tablas permiten abreviar el
   nombre de una tabla dentro de la consulta.

4. Los alias sin comillas dobles se convierten
   a minúsculas en PostgreSQL.

5. Los alias pueden utilizarse junto con
   funciones de agregación y GROUP BY.

==================================================
FIN DEL TEMA 12: AS
==================================================
*/
```
