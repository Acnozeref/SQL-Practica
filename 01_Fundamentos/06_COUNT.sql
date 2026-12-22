
/* ==================================================
   TEMA 06: COUNT
   ==================================================

   Descripción:
   COUNT() es una función de agregación que permite
   contar registros o valores de una columna.

   Sintaxis:
   SELECT COUNT(*)
   FROM tabla;

   Objetivo:
   Contar registros de una tabla o resultados que
   cumplan determinadas condiciones.

   ================================================== */


/* ================================================
   1. COUNT(*)
   ================================================

   COUNT(*) cuenta todas las filas de una tabla,
   independientemente de si contienen valores NULL.

   Ejemplo:
   Contar todos los empleados registrados.
*/

SELECT COUNT(*)
FROM empleados;


/* ================================================
   2. COUNT(COLUMNA)
   ================================================

   COUNT(columna) cuenta los valores que no sean NULL
   dentro de una columna específica.

   Ejemplo:
   Contar los nombres registrados.
*/

SELECT COUNT(nombre)
FROM empleados;


/* ================================================
   3. COUNT CON WHERE
   ================================================

   COUNT puede combinarse con WHERE para contar
   únicamente los registros que cumplan una condición.

   Ejemplo:
   Contar empleados que sean desarrolladores.
*/

SELECT COUNT(*)
FROM empleados
WHERE puesto = 'Desarrollador';


/* ================================================
   4. COUNT CON OPERADORES DE COMPARACIÓN
   ================================================

   Podemos utilizar operadores como:
   =   Igual.
   <>  Diferente.
   >   Mayor que.
   <   Menor que.
   >=  Mayor o igual.
   <=  Menor o igual.

   Ejemplo:
   Contar empleados con edad menor o igual a 25.
*/

SELECT COUNT(*)
FROM empleados
WHERE edad <= 25;


/* ================================================
   5. COUNT CON DISTINCT
   ================================================

   COUNT(DISTINCT columna) cuenta los valores únicos
   de una columna, ignorando los valores NULL.

   Ejemplo:
   Contar cuántos puestos diferentes existen.
*/

SELECT COUNT(DISTINCT puesto)
FROM empleados;


/* ================================================
   6. CONSIDERACIONES IMPORTANTES
   ================================================

   - COUNT(*) cuenta todas las filas.
   - COUNT(columna) ignora los valores NULL.
   - COUNT puede combinarse con WHERE.
   - COUNT(DISTINCT columna) cuenta valores únicos.
   - COUNT devuelve un único resultado numérico.

   ================================================== */

