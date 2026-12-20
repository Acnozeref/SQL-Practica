
/*
==========================================================
TEMA 16: INNER JOIN
==========================================================

DESCRIPCIÓN:
INNER JOIN permite combinar registros de dos o más tablas
relacionadas, mostrando únicamente aquellos que tienen
coincidencias entre ambas tablas.

En este tema relacionamos:

- empleados
- departamentos

La relación se realiza mediante:
empleados.departamento_id = departamentos.id


----------------------------------------------------------
1. SINTAXIS
----------------------------------------------------------
*/

SELECT columnas
FROM tabla1
INNER JOIN tabla2
ON tabla1.columna = tabla2.columna;

/*
----------------------------------------------------------
2. EJEMPLO BÁSICO

*/

SELECT
    empleados.nombre,
    departamentos.nombre
FROM empleados
INNER JOIN departamentos
ON empleados.departamento_id = departamentos.id;

/*
----------------------------------------------------------
3. USO DE ALIAS


Los alias permiten utilizar nombres cortos para
referenciar las tablas durante la consulta.
*/

SELECT
    e.nombre,
    d.nombre AS departamento
FROM empleados AS e
INNER JOIN departamentos AS d
ON e.departamento_id = d.id;


----------------------------------------------------------
4. SELECCIONAR Y ORDENAR RESULTADOS
*/

SELECT
    e.nombre AS empleado,
    e.puesto,
    d.nombre AS departamento
FROM empleados AS e
INNER JOIN departamentos AS d
ON e.departamento_id = d.id
ORDER BY e.nombre ASC;

/*
----------------------------------------------------------
5. CONSIDERACIONES


- INNER JOIN devuelve únicamente registros coincidentes.
- ON establece la condición que relaciona las tablas.
- Los alias (AS) facilitan la lectura de consultas.
- Es recomendable indicar la tabla al referenciar
  columnas, especialmente cuando tienen nombres iguales.
- Los registros sin coincidencia no aparecen en el resultado.

==========================================================
FIN DEL TEMA 16: INNER JOIN
==========================================================
*/

