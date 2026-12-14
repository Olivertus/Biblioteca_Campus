-- =====================================================================
-- Taller Ejercicio 2 - Biblioteca Campus
-- PARTE 1: DDL (Data Definition Language)
-- Motor: MySQL 8.x (MySQL Workbench)
-- Ejecutar primero este archivo, luego Parte_02_DML_biblioteca_campus.sql
-- y por último Parte_03_DQL_biblioteca_campus.sql
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1.1 Crear y seleccionar la base de datos
-- (DROP ... IF EXISTS permite volver a ejecutar el script completo)
-- ---------------------------------------------------------------------
DROP DATABASE IF EXISTS biblioteca_campus;

CREATE DATABASE biblioteca_campus
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE biblioteca_campus;


-- ---------------------------------------------------------------------
-- 1.2 Tablas autor y libro con PRIMARY KEY, tipos adecuados y FOREIGN KEY
-- Se crea autor primero porque libro depende de ella.
-- ---------------------------------------------------------------------
CREATE TABLE autor (
  id            INT           NOT NULL,
  nombre        VARCHAR(100)  NOT NULL,
  nacionalidad  VARCHAR(50),
  PRIMARY KEY (id)
);

CREATE TABLE libro (
  id          INT           NOT NULL,
  titulo      VARCHAR(150)  NOT NULL,
  genero      VARCHAR(50),
  anio        INT,
  id_autor    INT           NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_libro_autor
    FOREIGN KEY (id_autor) REFERENCES autor (id)
);


-- ---------------------------------------------------------------------
-- 1.3 Tabla socio SIN llave primaria y después ALTER TABLE ... ADD PRIMARY KEY
-- ---------------------------------------------------------------------
CREATE TABLE socio (
  id        INT           NOT NULL,
  nombre    VARCHAR(100)  NOT NULL,
  programa  VARCHAR(100),
  telefono  VARCHAR(10)
);

ALTER TABLE socio
  ADD PRIMARY KEY (id);


-- ---------------------------------------------------------------------
-- 1.4 Ampliar el teléfono a VARCHAR(15) para admitir el indicativo +57
-- ---------------------------------------------------------------------
ALTER TABLE socio
  MODIFY telefono VARCHAR(15);


-- ---------------------------------------------------------------------
-- 1.5 Agregar la columna ejemplares a libro (INT, por defecto 1)
-- ---------------------------------------------------------------------
ALTER TABLE libro
  ADD COLUMN ejemplares INT DEFAULT 1;


-- ---------------------------------------------------------------------
-- 1.6 Tabla prestamo: id autoincremental, fecha_devolucion admite NULL
-- y dos FOREIGN KEY (hacia libro y hacia socio)
-- Mientras el libro no se devuelva, fecha_devolucion queda en NULL.
-- ---------------------------------------------------------------------
CREATE TABLE prestamo (
  id                 INT   AUTO_INCREMENT PRIMARY KEY,
  id_libro           INT   NOT NULL,
  id_socio           INT   NOT NULL,
  fecha_prestamo     DATE  NOT NULL,
  fecha_devolucion   DATE  NULL,
  CONSTRAINT fk_prestamo_libro
    FOREIGN KEY (id_libro) REFERENCES libro (id),
  CONSTRAINT fk_prestamo_socio
    FOREIGN KEY (id_socio) REFERENCES socio (id)
);


-- ---------------------------------------------------------------------
-- Verificación de la estructura (evidencia para el criterio C3)
-- ---------------------------------------------------------------------
SHOW TABLES;
DESCRIBE autor;
DESCRIBE libro;
DESCRIBE socio;
DESCRIBE prestamo;
