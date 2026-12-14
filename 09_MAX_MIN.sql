
/* ==================================================
   TEMA 09: MAX Y MIN
   ==================================================

   Descripción:
   MAX() y MIN() son funciones de agregación que
   permiten obtener el valor máximo y mínimo
   de una columna.

   Sintaxis:
   SELECT MAX(columna), MIN(columna)
   FROM tabla;

   Objetivo:
   Identificar los valores más altos y más bajos
   dentro de los registros de una tabla.

   ================================================== */


/* ================================================
   1. MAX()
   ================================================

   MAX() devuelve el valor más alto de una columna.

   Ejemplo:
   Obtener el salario más alto de los empleados.
*/

SELECT MAX(salario)
FROM empleados;


/* ================================================
   2. MIN()
   ================================================

   MIN() devuelve el valor más bajo de una columna.

   Ejemplo:
   Obtener el salario más bajo de los empleados.
*/

SELECT MIN(salario)
FROM empleados;


/* ================================================
   3. MAX Y MIN EN UNA MISMA CONSULTA
   ================================================

   Podemos utilizar ambas funciones dentro de un
   mismo SELECT para obtener diferentes resultados.

   Ejemplo:
   Obtener la edad máxima y mínima.
*/

SELECT MAX(edad), MIN(edad)
FROM empleados;


/* ================================================
   4. MAX CON WHERE
   ================================================

   MAX puede combinarse con WHERE para obtener
   el valor máximo de registros específicos.

   Ejemplo:
   Obtener el salario más alto de los analistas.
*/

SELECT MAX(salario)
FROM empleados
WHERE puesto = 'Analista';


/* ================================================
   5. MIN CON MÚLTIPLES CONDICIONES
   ================================================

   MIN puede combinarse con AND y OR para filtrar
   registros antes de obtener el valor mínimo.

   Ejemplo:
   Obtener el salario más bajo de empleados
   mayores de 25 años que ganen menos de 25000.
*/

SELECT MIN(salario)
FROM empleados
WHERE edad > 25 AND salario < 25000;


/* ================================================
   6. CONSIDERACIONES IMPORTANTES
   ================================================

   - MAX devuelve el valor máximo.
   - MIN devuelve el valor mínimo.
   - Ambas funciones ignoran los valores NULL.
   - Devuelven NULL si no existen valores disponibles.
   - Pueden trabajar con números, fechas y textos.
   - Pueden combinarse con WHERE.

   ================================================== */

