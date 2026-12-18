
/* ==================================================
   TEMA 13: OPERADORES SQL
   ==================================================

   Descripción:
   Los operadores permiten comparar valores,
   combinar condiciones y controlar qué registros
   devuelve una consulta.

   Se utilizan principalmente dentro de WHERE.

   Objetivo:
   Construir condiciones para filtrar registros
   mediante comparaciones y operadores lógicos.

   ================================================== */


/* ================================================
   1. OPERADORES DE COMPARACIÓN
   ================================================

   Permiten comparar valores de una columna
   para determinar si cumplen una condición.

   Operadores:

   =   Igual a
   <>  Diferente de
   !=  Diferente de
   >   Mayor que
   <   Menor que
   >=  Mayor o igual que
   <=  Menor o igual que

   Ejemplo:
   Mostrar empleados con edad mayor o igual a 30.
*/

SELECT nombre, edad
FROM empleados
WHERE edad >= 30;


/* ================================================
   2. OPERADOR AND
   ================================================

   Permite combinar dos o más condiciones.

   Todas las condiciones deben cumplirse
   para que el registro sea seleccionado.

   Ejemplo:
   Mostrar empleados con salario menor a 20000
   y edad menor a 30.
*/

SELECT nombre, salario, edad
FROM empleados
WHERE salario < 20000
AND edad < 30;


/* ================================================
   3. OPERADOR OR
   ================================================

   Permite combinar dos o más condiciones.

   Al menos una de las condiciones debe cumplirse
   para que el registro sea seleccionado.

   Ejemplo:
   Mostrar empleados que sean Soporte
   o Administrador.
*/

SELECT nombre, puesto
FROM empleados
WHERE puesto = 'Soporte'
OR puesto = 'Administrador';


/* ================================================
   4. OPERADOR NOT
   ================================================

   Invierte el resultado de una condición.

   Si una condición es verdadera, NOT la convierte
   en falsa, y viceversa.

   Ejemplo:
   Mostrar empleados que no sean Desarrolladores.
*/

SELECT nombre, puesto
FROM empleados
WHERE NOT (puesto = 'Desarrollador');


/* ================================================
   5. COMBINACIÓN DE OPERADORES
   ================================================

   Podemos combinar operadores lógicos
   y de comparación dentro de una consulta.

   Ejemplo:
   Mostrar empleados que no sean Desarrolladores
   y tengan un salario mayor o igual a 18000.
*/

SELECT nombre, puesto, salario
FROM empleados
WHERE NOT (puesto = 'Desarrollador')
AND salario >= 18000;


/* ================================================
   6. PRIORIDAD DE OPERADORES
   ================================================

   SQL sigue un orden de prioridad al evaluar
   las condiciones:

   1. Paréntesis ()
   2. NOT
   3. AND
   4. OR

   Los paréntesis permiten controlar el orden
   en que se evalúan las condiciones.

   Ejemplo:
   Mostrar Analistas o empleados de Soporte
   que tengan una edad igual o superior a 25.
*/

SELECT nombre, puesto, edad
FROM empleados
WHERE (puesto = 'Analista' OR puesto = 'Soporte')
AND edad >= 25;


/* ================================================
   7. CONSIDERACIONES IMPORTANTES
   ================================================

   - Los operadores de comparación evalúan valores.
   - AND exige que todas las condiciones se cumplan.
   - OR permite que se cumpla al menos una condición.
   - NOT invierte el resultado de una condición.
   - Los paréntesis permiten controlar la prioridad.
   - Se pueden combinar varios operadores en WHERE.
   - <> y != representan diferente de en PostgreSQL.

   ================================================== */

