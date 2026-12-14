-- =====================================================================
-- Taller Ejercicio 2 - Biblioteca Campus
-- PARTE 3: DQL (Data Query Language)
-- Requiere haber ejecutado Parte_01_DDL y Parte_02_DML
-- =====================================================================

USE biblioteca_campus;


-- ---------------------------------------------------------------------
-- Q1. Libros publicados antes de 1980, del más antiguo al más reciente
-- Cláusulas: WHERE, ORDER BY ASC
-- Resultado esperado: 3 filas (1962, 1963, 1967)
-- ---------------------------------------------------------------------
SELECT id, titulo, genero, anio
FROM libro
WHERE anio < 1980
ORDER BY anio ASC;


-- ---------------------------------------------------------------------
-- Q2. Novelas publicadas en 1980 o después
-- Cláusulas: WHERE con AND
-- Resultado esperado: 4 filas
-- ---------------------------------------------------------------------
SELECT id, titulo, genero, anio
FROM libro
WHERE genero = 'Novela'
  AND anio >= 1980;


-- ---------------------------------------------------------------------
-- Q3. Libros que NO son novelas o que tienen 3 ejemplares o más
-- Cláusulas: NOT, OR
-- Resultado esperado: 4 filas
-- ---------------------------------------------------------------------
SELECT id, titulo, genero, ejemplares
FROM libro
WHERE NOT genero = 'Novela'
   OR ejemplares >= 3;


-- ---------------------------------------------------------------------
-- Q4. Préstamos pendientes por devolver
-- Cláusulas: WHERE ... IS NULL
-- Resultado esperado: 4 filas (préstamos 3, 8, 9 y 11)
-- ---------------------------------------------------------------------
SELECT id, id_libro, id_socio, fecha_prestamo, fecha_devolucion
FROM prestamo
WHERE fecha_devolucion IS NULL;
