
/* ==================================================
   TEMA 07: SUM
   ==================================================

   Descripción:
   SUM() es una función de agregación que permite
   sumar los valores numéricos de una columna.

   Sintaxis:
   SELECT SUM(columna)
   FROM tabla;

   Objetivo:
   Calcular la suma total de valores numéricos
   de una columna.

   ================================================== */


/* ================================================
   1. SUM()
   ================================================

   SUM() calcula la suma de todos los valores
   numéricos de una columna.

   Ejemplo:
   Calcular la suma de todos los salarios.
*/

SELECT SUM(salario)
FROM empleados;


/* ================================================
   2. SUM CON WHERE
   ================================================

   SUM puede combinarse con WHERE para sumar
   únicamente los valores que cumplan una condición.

   Ejemplo:
   Sumar los salarios de los analistas.
*/

SELECT SUM(salario)
FROM empleados
WHERE puesto = 'Analista';


/* ================================================
   3. SUM CON OPERADORES DE COMPARACIÓN
   ================================================

   Podemos utilizar operadores para filtrar
   los registros antes de realizar la suma.

   Ejemplo:
   Sumar salarios de empleados con edad <= 25.
*/

SELECT SUM(salario)
FROM empleados
WHERE edad <= 25;


/* ================================================
   4. SUM CON MÚLTIPLES CONDICIONES
   ================================================

   SUM puede combinarse con AND y OR para aplicar
   diferentes condiciones.

   Ejemplo:
   Sumar salarios superiores a 18000 de empleados
   menores de 30 años.
*/

SELECT SUM(salario)
FROM empleados
WHERE salario > 18000 AND edad < 30;


/* ================================================
   5. CONSIDERACIONES IMPORTANTES
   ================================================

   - SUM trabaja con columnas numéricas.
   - Ignora los valores NULL.
   - Devuelve NULL si no existen valores que sumar.
   - Puede combinarse con WHERE.
   - Devuelve un único resultado numérico.

   ================================================== */

