-- =====================================================================
-- Taller Ejercicio 2 - Biblioteca Campus
-- PARTE 2: DML (Data Manipulation Language)
-- Requiere haber ejecutado antes Parte_01_DDL_biblioteca_campus.sql
-- =====================================================================

USE biblioteca_campus;

-- MySQL Workbench trae activado "Safe Updates", que bloquea UPDATE y
-- DELETE que no usan una clave en el WHERE. Se desactiva solo para
-- esta sesión, para poder ejecutar la actualización por género (2.4).
SET SQL_SAFE_UPDATES = 0;


-- ---------------------------------------------------------------------
-- 2.1 INSERT de 5 autores, 9 libros, 6 socios y 12 préstamos
-- Orden obligatorio: autor -> libro -> socio -> prestamo
-- (libro depende de autor, prestamo depende de libro y de socio)
-- ---------------------------------------------------------------------
INSERT INTO autor (id, nombre, nacionalidad) VALUES
  (1, 'Julio Cortázar',         'Argentina'),
  (2, 'Gabriel García Márquez', 'Colombia'),
  (3, 'Ana María Rojas',        'Colombia'),
  (4, 'Elena Vargas',           'España'),
  (5, 'Diego Herrera',          'Argentina');

INSERT INTO libro (id, titulo, genero, anio, id_autor, ejemplares) VALUES
  (101, 'Rayuela',                      'Novela',     1963, 1, 1),
  (102, 'Cien años de soledad',         'Novela',     1967, 2, 2),
  (103, 'Historia breve de Colombia',   'Ensayo',     1962, 3, 1),
  (104, 'La casa de los vientos',       'Novela',     1985, 4, 1),
  (105, 'Ecos del río',                 'Novela',     1990, 4, 3),
  (106, 'El último tren',               'Novela',     2001, 5, 1),
  (107, 'Silencio en la ciudad',        'Novela',     1980, 5, 1),
  (108, 'Fundamentos de bases de datos','Tecnología', 2008, 5, 4),
  (109, 'Introducción a Python',        'Tecnología', 2015, 5, 2);

INSERT INTO socio (id, nombre, programa, telefono) VALUES
  (1, 'Carlos Gómez',      'Ingeniería de Sistemas',  '3001112233'),
  (2, 'María Paula Ruiz',  'Diseño Digital',          '3012223344'),
  (3, 'Sofía Torres',      'Administración',          '3023334455'),
  (4, 'Jorge Martínez',    'Ingeniería de Sistemas',  '3034445566'),
  (5, 'Laura Díaz',        'Psicología',              '3045556677'),
  (6, 'Andrés Castro',     'Ingeniería Industrial',   '3056667788');

-- id de prestamo es AUTO_INCREMENT: se asigna solo, de 1 a 12 en orden.
INSERT INTO prestamo (id_libro, id_socio, fecha_prestamo, fecha_devolucion) VALUES
  (102, 2, '2026-09-01', '2026-09-15'),  -- 1
  (104, 3, '2026-09-03', '2026-09-20'),  -- 2
  (108, 1, '2026-10-01', NULL),          -- 3  pendiente
  (103, 4, '2026-10-05', '2026-10-19'),  -- 4
  (101, 1, '2026-10-10', NULL),          -- 5  pendiente (Carlos, Rayuela)
  (105, 5, '2026-10-12', '2026-10-26'),  -- 6
  (109, 2, '2026-10-15', '2026-10-29'),  -- 7
  (106, 4, '2026-11-02', NULL),          -- 8  pendiente
  (107, 3, '2026-11-05', NULL),          -- 9  pendiente
  (104, 6, '2026-08-20', '2026-09-05'),  -- 10 (Andrés)
  (102, 5, '2026-11-10', NULL),          -- 11 pendiente
  (105, 6, '2026-08-25', '2026-09-10');  -- 12 (Andrés)


-- ---------------------------------------------------------------------
-- 2.2 Carlos devolvió "Rayuela" el 2026-11-16: actualizar préstamo 5
-- El WHERE usa la clave primaria, así se toca exactamente un registro.
-- ---------------------------------------------------------------------
UPDATE prestamo
SET fecha_devolucion = '2026-11-16'
WHERE id = 5;


-- ---------------------------------------------------------------------
-- 2.3 Jorge registró su teléfono +573186665544
-- Funciona porque en 1.4 el campo ya se amplió a VARCHAR(15).
-- ---------------------------------------------------------------------
UPDATE socio
SET telefono = '+573186665544'
WHERE id = 4;


-- ---------------------------------------------------------------------
-- 2.4 Se compró un ejemplar más de cada libro de Tecnología
-- Una sola sentencia para todos los libros del género.
-- Resultado esperado: libro 108 pasa de 4 a 5 y libro 109 de 2 a 3.
-- ---------------------------------------------------------------------
UPDATE libro
SET ejemplares = ejemplares + 1
WHERE genero = 'Tecnología';


-- ---------------------------------------------------------------------
-- 2.5 Andrés (socio 6) se retira: primero sus préstamos, luego el socio
--
-- EXPLICACIÓN DEL ORDEN:
-- La tabla prestamo tiene una FOREIGN KEY (fk_prestamo_socio) que
-- referencia socio(id). Esa FK garantiza la integridad referencial:
-- no puede existir un préstamo que apunte a un socio inexistente.
-- Por eso, si intentamos borrar primero al socio mientras tiene
-- préstamos, MySQL rechaza la operación (error 1451: Cannot delete or
-- update a parent row: a foreign key constraint fails).
-- Al borrar primero los préstamos del socio, ya no quedan filas hijas
-- que dependan de él, y entonces sí se puede borrar el socio.
-- ---------------------------------------------------------------------
DELETE FROM prestamo
WHERE id_socio = 6;

DELETE FROM socio
WHERE id = 6;


-- ---------------------------------------------------------------------
-- Verificación de los datos (evidencia para el criterio C3)
-- ---------------------------------------------------------------------
SELECT * FROM autor;
SELECT * FROM libro;
SELECT * FROM socio;
SELECT * FROM prestamo;

-- Restablecer el modo seguro de Workbench al terminar
SET SQL_SAFE_UPDATES = 1;
