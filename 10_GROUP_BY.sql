
/* ==================================================
   TEMA 10: GROUP BY
   ==================================================

   Descripción:
   GROUP BY permite agrupar registros que comparten
   valores en una o varias columnas.

   Sintaxis:
   SELECT columna, FUNCION_AGREGACION(columna)
   FROM tabla
   GROUP BY columna;

   Objetivo:
   Agrupar registros para realizar cálculos mediante
   funciones de agregación.

   ================================================== */


/* ================================================
   1. GROUP BY CON COUNT
   ================================================

   Permite contar cuántos registros existen dentro
   de cada grupo.

   Ejemplo:
   Contar cuántos empleados existen por puesto.
*/

SELECT puesto, COUNT(*)
FROM empleados
GROUP BY puesto;


/* ================================================
   2. GROUP BY CON AVG
   ================================================

   Permite calcular el promedio de cada grupo.

   Ejemplo:
   Calcular el salario promedio por puesto.
*/

SELECT puesto, AVG(salario)
FROM empleados
GROUP BY puesto;


/* ================================================
   3. GROUP BY CON SUM
   ================================================

   Permite sumar los valores de cada grupo.

   Ejemplo:
   Calcular la suma total de salarios por puesto.
*/

SELECT puesto, SUM(salario)
FROM empleados
GROUP BY puesto;


/* ================================================
   4. GROUP BY CON MAX Y MIN
   ================================================

   Permite obtener los valores máximos y mínimos
   dentro de cada grupo.

   Ejemplo:
   Obtener el salario máximo y mínimo por puesto.
*/

SELECT puesto, MAX(salario), MIN(salario)
FROM empleados
GROUP BY puesto;


/* ================================================
   5. GROUP BY CON WHERE
   ================================================

   WHERE permite filtrar los registros antes
   de realizar la agrupación.

   Ejemplo:
   Calcular el salario promedio por puesto,
   considerando empleados mayores de 25 años.
*/

SELECT puesto, AVG(salario)
FROM empleados
WHERE edad > 25
GROUP BY puesto;


/* ================================================
   6. CONSIDERACIONES IMPORTANTES
   ================================================

   - GROUP BY agrupa registros con valores iguales.
   - Puede utilizarse con funciones de agregación.
   - Puede agrupar por una o varias columnas.
   - WHERE filtra registros antes de agrupar.
   - Las columnas del SELECT que no utilizan
     funciones de agregación deben incluirse
     en GROUP BY.

   ================================================== */

