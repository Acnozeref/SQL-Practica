
/* ==================================================
   TEMA 12: ALIAS (AS)
   ==================================================

   Descripción:
   AS permite asignar nombres temporales a columnas
   y tablas dentro de una consulta SQL.

   Sintaxis:

   Alias de columna:
   SELECT columna AS nuevo_nombre
   FROM tabla;

   Alias de tabla:
   SELECT alias.columna
   FROM tabla AS alias;

   Objetivo:
   Mejorar la legibilidad de las consultas,
   simplificar referencias y personalizar
   los nombres de las columnas en los resultados.

   ================================================== */


/* ================================================
   1. ALIAS DE COLUMNA
   ================================================

   Permite asignar un nombre temporal a una columna
   en el resultado de una consulta.

   Ejemplo:
   Mostrar el nombre de los empleados bajo el alias
   empleado.
*/

SELECT nombre AS empleado
FROM empleados;


/* ================================================
   2. ALIAS DE COLUMNA CON VARIAS COLUMNAS
   ================================================

   Podemos asignar alias a diferentes columnas
   dentro de una misma consulta.

   Ejemplo:
   Mostrar nombre y salario con nombres diferentes.
*/

SELECT nombre, salario AS sueldo
FROM empleados;


/* ================================================
   3. ALIAS CON FUNCIONES DE AGREGACIÓN
   ================================================

   Podemos utilizar alias para asignar nombres
   descriptivos a los resultados de funciones
   de agregación.

   Ejemplo:
   Calcular el salario promedio.
*/

SELECT AVG(salario) AS promedio_salarial
FROM empleados;


/* ================================================
   4. ALIAS CON GROUP BY
   ================================================

   Los alias permiten identificar fácilmente
   los resultados de consultas agrupadas.

   Ejemplo:
   Calcular la nómina total por puesto.
*/

SELECT puesto, SUM(salario) AS nomina_total
FROM empleados
GROUP BY puesto;


/* ================================================
   5. ALIAS DE TABLA
   ================================================

   Permite asignar un nombre temporal a una tabla
   para simplificar la referencia a sus columnas.

   Ejemplo:
   Utilizar e como alias de empleados.
*/

SELECT e.nombre, e.edad
FROM empleados AS e;


/* ================================================
   6. CONSIDERACIONES IMPORTANTES
   ================================================

   - AS permite crear alias temporales.
   - Los alias no modifican los nombres originales.
   - Pueden utilizarse en columnas y tablas.
   - Los alias de tablas simplifican las consultas.
   - AS es opcional en la sintaxis de alias.
   - Los alias de columna pueden utilizarse para
     mejorar la presentación de los resultados.

   ================================================== */

