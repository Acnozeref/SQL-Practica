
/* ==================================================
   TEMA 08: AVG
   ==================================================

   Descripción:
   AVG() es una función de agregación que permite
   calcular el promedio de los valores numéricos
   de una columna.

   Sintaxis:
   SELECT AVG(columna)
   FROM tabla;

   Objetivo:
   Obtener la media aritmética de los valores
   numéricos de una columna.

   ================================================== */


/* ================================================
   1. AVG()
   ================================================

   AVG() calcula el promedio de todos los valores
   numéricos de una columna.

   Ejemplo:
   Calcular el salario promedio de los empleados.
*/

SELECT AVG(salario)
FROM empleados;


/* ================================================
   2. AVG CON WHERE
   ================================================

   AVG puede combinarse con WHERE para calcular
   el promedio de los registros que cumplan
   una condición.

   Ejemplo:
   Calcular la edad promedio de los analistas.
*/

SELECT AVG(edad)
FROM empleados
WHERE puesto = 'Analista';


/* ================================================
   3. AVG CON OPERADORES DE COMPARACIÓN
   ================================================

   Podemos utilizar operadores para filtrar
   los registros antes de calcular el promedio.

   Ejemplo:
   Calcular el salario promedio de empleados
   con edad menor o igual a 25.
*/

SELECT AVG(salario)
FROM empleados
WHERE edad <= 25;


/* ================================================
   4. AVG CON MÚLTIPLES CONDICIONES
   ================================================

   AVG puede combinarse con AND y OR para aplicar
   diferentes condiciones.

   Ejemplo:
   Calcular el salario promedio de empleados
   que ganan más de 18000 y tienen menos de 30 años.
*/

SELECT AVG(salario)
FROM empleados
WHERE salario > 18000 AND edad < 30;


/* ================================================
   5. CONSIDERACIONES IMPORTANTES
   ================================================

   - AVG calcula la media aritmética.
   - Trabaja con columnas numéricas.
   - Ignora los valores NULL.
   - No considera NULL como cero.
   - Devuelve NULL si no existen valores numéricos.
   - Puede combinarse con WHERE.
   - PostgreSQL puede devolver resultados decimales.

   ================================================== */

