
/* ==================================================
   TEMA 05: DISTINCT
   ==================================================

   Descripción:
   DISTINCT permite obtener registros únicos,
   eliminando las filas duplicadas del resultado.

   Sintaxis:
   SELECT DISTINCT columnas
   FROM tabla;

   Objetivo:
   Obtener valores únicos de una o varias columnas,
   evitando resultados duplicados.

   ================================================== */


/* ================================================
   1. DISTINCT
   ================================================

   DISTINCT elimina los registros duplicados del
   resultado de una consulta.

   Se utiliza inmediatamente después de SELECT.

   Ejemplo:
   Obtener todos los puestos sin repetir.
*/

SELECT DISTINCT puesto
FROM empleados;


/* ================================================
   2. DISTINCT CON DIFERENTES COLUMNAS
   ================================================

   DISTINCT también permite trabajar con diferentes
   columnas dentro de una misma consulta.

   Ejemplo:
   Obtener todas las edades diferentes.
*/

SELECT DISTINCT edad
FROM empleados;


/* ================================================
   3. DISTINCT CON ORDER BY
   ================================================

   DISTINCT puede combinarse con ORDER BY para
   ordenar los resultados únicos.

   ASC  = Orden ascendente.
   DESC = Orden descendente.

   Ejemplo:
   Obtener puestos únicos ordenados alfabéticamente.
*/

SELECT DISTINCT puesto
FROM empleados
ORDER BY puesto ASC;


/* ================================================
   4. DISTINCT CON VARIAS COLUMNAS
   ================================================

   Cuando DISTINCT se utiliza con varias columnas,
   PostgreSQL evalúa la combinación de todas ellas.

   Dos filas se consideran duplicadas cuando todos
   los valores de las columnas seleccionadas coinciden.

   Ejemplo:
   Obtener combinaciones únicas de puesto y edad.
*/

SELECT DISTINCT puesto, edad
FROM empleados;


/* ================================================
   5. CONSIDERACIONES IMPORTANTES
   ================================================

   - DISTINCT elimina filas duplicadas del resultado.
   - Se coloca inmediatamente después de SELECT.
   - Puede utilizarse con una o varias columnas.
   - Con varias columnas evalúa la combinación
     completa de sus valores.
   - No modifica ni elimina registros de la tabla.

   ================================================== */

