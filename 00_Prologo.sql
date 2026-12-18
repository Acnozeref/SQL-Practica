CREATE TABLE empleados (
    id INTEGER,
    nombre VARCHAR(50),
    edad INTEGER,
    puesto VARCHAR(50),
    salario DECIMAL(10,2)
);

INSERT INTO empleados (id, nombre, edad, puesto, salario)
VALUES
(1, 'Carlos', 25, 'Desarrollador', 18000.00),
(2, 'Ana', 30, 'Analista', 22000.00),
(3, 'Luis', 22, 'Soporte', 14000.00),
(4, 'Maria', 28, 'Desarrollador', 20000.00),
(5, 'Pedro', 35, 'Administrador', 28000.00),
(6, 'Laura', 26, 'Analista', 19000.00);

-- Llegando al tema 04_LIMIT
-- Insertar 14 empleados adicionales

INSERT INTO empleados (id, nombre, edad, puesto, salario)
VALUES
(7, 'Sofia', 24, 'Analista', 17500.00),
(8, 'Javier', 32, 'Desarrollador', 26000.00),
(9, 'Daniela', 29, 'Diseñador', 21000.00),
(10, 'Roberto', 41, 'Administrador', 32000.00),
(11, 'Valeria', 27, 'Soporte', 16500.00),
(12, 'Miguel', 23, 'Desarrollador', 19000.00),
(13, 'Gabriela', 34, 'Analista', 24500.00),
(14, 'Fernando', 30, 'Diseñador', 23000.00),
(15, 'Camila', 26, 'Soporte', 18000.00),
(16, 'Andres', 38, 'Desarrollador', 30000.00),
(17, 'Patricia', 31, 'Contadora', 27000.00),
(18, 'Diego', 22, 'Soporte', 15000.00),
(19, 'Elena', 36, 'Contadora', 28500.00),
(20, 'Raul', 28, 'Diseñador', 22000.00);

-- Llegando al tema 14 14_NULL_NOTNULL
-- Insertar el siguiente comando

INSERT INTO empleados (id, nombre, edad, puesto, salario)
VALUES
(21, 'Roberto', 29, 'Soporte', NULL),
(22, 'Sofia', 24, NULL, 16000);
