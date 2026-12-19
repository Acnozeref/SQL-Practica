
/* ==================================================
   PREPARACIÓN PARA JOIN
   Archivo: 15_PRE_JOIN.sql
   ==================================================

   Objetivo:

   Preparar la base de datos para trabajar con
   múltiples tablas relacionadas mediante JOIN.

   Hasta ahora trabajábamos principalmente con
   una sola tabla: empleados.

   Para aprender JOIN necesitamos distribuir
   la información entre diferentes tablas y
   establecer relaciones entre ellas.

   ================================================== */


/* ================================================
   1. CREACIÓN DE LA TABLA DEPARTAMENTOS
   ================================================

   Creamos una nueva tabla para almacenar los
   departamentos de la empresa.

   ¿Por qué?

   Evitamos repetir la información de los
   departamentos dentro de cada empleado.

   id:
   Identificador único de cada departamento.

   PRIMARY KEY:
   Garantiza que cada departamento tenga un
   identificador único y no nulo.

   nombre:
   Almacena el nombre del departamento.

   NOT NULL:
   Impide crear departamentos sin nombre.
*/

CREATE TABLE departamentos (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);


/* ================================================
   2. INSERCIÓN DE DEPARTAMENTOS
   ================================================

   Insertamos los departamentos que utilizaremos
   durante los ejercicios de JOIN.

   Cada departamento tiene un identificador
   que permitirá relacionarlo con empleados.

*/

INSERT INTO departamentos (id, nombre)
VALUES
(1, 'Desarrollo'),
(2, 'Análisis'),
(3, 'Administración'),
(4, 'Soporte'),
(5, 'Diseño'),
(6, 'Contabilidad');


/* ================================================
   3. AGREGAR DEPARTAMENTO_ID A EMPLEADOS
   ================================================

   Incorporamos una nueva columna a la tabla
   empleados.

   ¿Por qué?

   Necesitamos almacenar a qué departamento
   pertenece cada empleado.

   departamento_id:
   Guardará el identificador del departamento
   correspondiente.

   INTEGER:
   Utilizamos el mismo tipo de dato que la
   columna departamentos.id.

   No establecemos NOT NULL porque un empleado
   puede no tener un departamento asignado.

*/

ALTER TABLE empleados
ADD COLUMN departamento_id INTEGER;


/* ================================================
   4. ASIGNACIÓN DE DEPARTAMENTOS
   ================================================

   Actualizamos los empleados existentes para
   asignarles su departamento correspondiente.

   UPDATE:
   Modifica registros que ya existen.

   SET:
   Establece el valor que queremos asignar.

   WHERE:
   Selecciona los empleados que cumplen
   la condición indicada.

*/

-- Desarrolladores pertenecen a Desarrollo.

UPDATE empleados
SET departamento_id = 1
WHERE puesto = 'Desarrollador';


-- Analistas pertenecen a Análisis.

UPDATE empleados
SET departamento_id = 2
WHERE puesto = 'Analista';


-- Administradores pertenecen a Administración.

UPDATE empleados
SET departamento_id = 3
WHERE puesto = 'Administrador';


-- Personal de Soporte pertenece a Soporte.

UPDATE empleados
SET departamento_id = 4
WHERE puesto = 'Soporte';


-- Diseñadores pertenecen a Diseño.

UPDATE empleados
SET departamento_id = 5
WHERE puesto = 'Diseñador';


-- Contadores pertenecen a Contabilidad.

UPDATE empleados
SET departamento_id = 6
WHERE puesto = 'Contadora';


/* ================================================
   5. CREACIÓN DE LA FOREIGN KEY
   ================================================

   Establecemos una relación entre empleados
   y departamentos.

   FOREIGN KEY:
   Define una columna como clave foránea.

   REFERENCES:
   Indica la tabla y columna a las que hace
   referencia la clave foránea.

   En este caso:

   empleados.departamento_id
   hace referencia a
   departamentos.id.

   ¿Por qué?

   Garantiza la integridad referencial:
   no podremos asignar a un empleado un
   departamento que no exista en departamentos.

   La columna permite NULL, por lo que un empleado
   puede permanecer sin departamento asignado.

*/

ALTER TABLE empleados
ADD CONSTRAINT fk_empleados_departamentos
FOREIGN KEY (departamento_id)
REFERENCES departamentos(id);


/* ================================================
   6. COMPROBACIÓN DE LAS TABLAS
   ================================================

   Consultamos los registros para verificar
   que las asignaciones se realizaron correctamente.

*/

SELECT id, nombre, puesto, departamento_id
FROM empleados
ORDER BY id ASC;


-- Consultamos los departamentos disponibles.

SELECT *
FROM departamentos
ORDER BY id ASC;


/* ================================================
   7. ESTRUCTURA DE LA RELACIÓN
   ================================================

   Tabla principal: departamentos

   id (PRIMARY KEY)
   nombre

   Tabla relacionada: empleados

   id (PRIMARY KEY)
   nombre
   edad
   puesto
   salario
   departamento_id (FOREIGN KEY)

   RELACIÓN:

   departamentos.id
          |
          |
          v
   empleados.departamento_id

   Un departamento puede tener varios empleados.

   Un empleado puede pertenecer a un departamento.

   La relación permite que un empleado no tenga
   departamento asignado (NULL).

   ================================================== */


/* ================================================
   8. CONSIDERACIONES IMPORTANTES
   ================================================

   - PRIMARY KEY identifica registros de forma única.
   - FOREIGN KEY establece relaciones entre tablas.
   - REFERENCES indica la tabla referenciada.
   - ALTER TABLE permite modificar una tabla existente.
   - UPDATE permite modificar registros existentes.
   - WHERE determina qué registros se actualizan.
   - NULL permite representar la ausencia de relación.
   - La FOREIGN KEY garantiza la integridad referencial.

   ================================================== */


/* ==================================================
   FIN DE LA PREPARACIÓN PARA JOIN

   Las tablas están preparadas para comenzar
   a trabajar con consultas JOIN.

   ================================================== */

