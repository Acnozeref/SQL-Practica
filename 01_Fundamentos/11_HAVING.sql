
/* ==================================================
   TEMA 11: HAVING
   ==================================================

   Descripción:
   HAVING permite filtrar grupos de registros
   después de utilizar GROUP BY.

   Sintaxis:
   SELECT columna, FUNCION_AGREGACION(columna)
   FROM tabla
   GROUP BY columna
   HAVING condicion;

   Objetivo:
   Aplicar condiciones sobre grupos utilizando
   funciones de agregación.

   ================================================== */


/* ================================================
   1. HAVING CON COUNT
   ================================================

   Permite filtrar grupos según la cantidad
   de registros que contienen.

   Ejemplo:
   Mostrar puestos con más de 3 empleados.
*/

SELECT puesto, COUNT(*)
FROM empleados
GROUP BY puesto
HAVING COUNT(*) > 3;


/* ================================================
   2. HAVING CON AVG
   ================================================

   Permite filtrar grupos según su promedio.

   Ejemplo:
   Mostrar puestos cuyo salario promedio
   sea superior a 19000.
*/

SELECT puesto, AVG(salario)
FROM empleados
GROUP BY puesto
HAVING AVG(salario) > 19000;


/* ================================================
   3. HAVING CON SUM
   ================================================

   Permite filtrar grupos según la suma
   de sus valores numéricos.

   Ejemplo:
   Mostrar puestos cuya suma salarial
   sea superior a 50000.
*/

SELECT puesto, SUM(salario)
FROM empleados
GROUP BY puesto
HAVING SUM(salario) > 50000;


/* ================================================
   4. HAVING CON MAX Y MIN
   ================================================

   Permite filtrar grupos utilizando valores
   máximos o mínimos.

   Ejemplo:
   Mostrar puestos cuyo salario máximo
   sea superior a 25000.
*/

SELECT puesto, MAX(salario)
FROM empleados
GROUP BY puesto
HAVING MAX(salario) > 25000;


/* ================================================
   5. HAVING COMBINADO CON WHERE
   ================================================

   WHERE filtra registros antes de agrupar.
   HAVING filtra los grupos después de agrupar.

   Ejemplo:
   Calcular el salario promedio por puesto,
   considerando empleados mayores de 25 años
   y mostrando grupos cuyo promedio supere 20000.
*/

SELECT puesto, AVG(salario)
FROM empleados
WHERE edad > 25
GROUP BY puesto
HAVING AVG(salario) > 20000;


/* ================================================
   6. CONSIDERACIONES IMPORTANTES
   ================================================

   - HAVING permite filtrar grupos.
   - Se utiliza junto con GROUP BY.
   - Puede utilizar funciones de agregación.
   - WHERE filtra registros individuales.
   - HAVING filtra resultados agrupados.
   - Ambos pueden utilizarse en una misma consulta.

   ================================================== */

