
/* ==================================================
   TEMA 14: NULL EN SQL
   ==================================================

   Descripción:
   NULL representa la ausencia de un valor o un
   valor desconocido dentro de una columna.

   No debe confundirse con:
   - 0: Valor numérico.
   - '': Cadena vacía.
   - ' ': Espacio en blanco.

   Objetivo:
   Identificar registros que contienen valores NULL
   y registros que sí contienen valores.

   ================================================== */


/* ================================================
   1. OPERADOR IS NULL
   ================================================

   Permite buscar registros donde una columna
   no contiene ningún valor (NULL).

   Ejemplo:
   Mostrar empleados que no tienen un salario
   registrado.
*/

SELECT nombre, salario
FROM empleados
WHERE salario IS NULL;


/* ================================================
   2. OPERADOR IS NOT NULL
   ================================================

   Permite buscar registros donde una columna
   sí contiene un valor diferente de NULL.

   Ejemplo:
   Mostrar empleados que tienen un salario
   registrado.
*/

SELECT nombre, salario
FROM empleados
WHERE salario IS NOT NULL;


/* ================================================
   3. COMBINACIÓN DE IS NULL E IS NOT NULL
   ================================================

   Podemos combinar ambos operadores utilizando
   operadores lógicos como AND y OR.

   Ejemplo:
   Mostrar empleados cuyo puesto no sea NULL
   y cuyo salario sea NULL.
*/

SELECT nombre, puesto, salario
FROM empleados
WHERE puesto IS NOT NULL
AND salario IS NULL;


/* ================================================
   4. CONSIDERACIONES IMPORTANTES
   ================================================

   - NULL representa la ausencia de un valor
     o un valor desconocido.
   - NULL no es igual a 0.
   - NULL no es igual a una cadena vacía ('').
   - NULL no es igual a un espacio en blanco (' ').
   - IS NULL permite identificar valores NULL.
   - IS NOT NULL permite identificar valores
     diferentes de NULL.
   - No debemos utilizar = NULL para comprobar
     valores nulos.
   - Tampoco debemos utilizar <> NULL.
   - Podemos combinar IS NULL e IS NOT NULL
     con operadores lógicos como AND y OR.

   ================================================== */


/* ================================================
   5. DATOS DE PRUEBA
   ================================================

   Registros utilizados durante la práctica:

   Roberto:
   - ID: 21
   - Puesto: Soporte
   - Salario: NULL

   Sofia:
   - ID: 22
   - Puesto: NULL
   - Salario: 16000.00

   Estos registros permiten practicar consultas
   con valores NULL.
*/

-- Inserción de registros de prueba

INSERT INTO empleados (id, nombre, edad, puesto, salario)
VALUES
(21, 'Roberto', 29, 'Soporte', NULL),
(22, 'Sofia', 24, NULL, 16000.00);


/* ==================================================
   FIN DEL TEMA 14
   ================================================== */

