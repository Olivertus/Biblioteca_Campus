# Ejercicio 2: Biblioteca Campus (MySQL)

Solución al Ejercicio 2 del módulo MySQL 1 de Campuslands. El proyecto modela una biblioteca de campus con autores, libros, socios y préstamos, y se implementa en MySQL 8 con MySQL Workbench.

## Contenido del repositorio

| Archivo | Descripción |
|---|---|
| `01_DDL_biblioteca_campus.sql` | Parte 1 (DDL): crea la base de datos, las tablas, las llaves primarias y foráneas, y las modificaciones con `ALTER TABLE`. |
| `02_DML_biblioteca_campus.sql` | Parte 2 (DML): inserta los datos, actualiza préstamos, socios y libros, y elimina al socio 6 respetando la integridad referencial. |
| `03_DQL_biblioteca_campus.sql` | Parte 3 (DQL): cuatro consultas `SELECT` con `WHERE`, `ORDER BY`, `AND`, `OR`, `NOT` e `IS NULL`. |
| `Informe_evidencias_biblioteca_campus_con_pies.docx` | Informe con capturas de pantalla que verifican la estructura, los datos y los resultados de cada parte. |

## Requisitos

- MySQL 8.0 o superior
- MySQL Workbench (o cualquier cliente SQL compatible)

## Cómo ejecutarlo

Ejecuta los archivos en este orden, porque cada uno depende del anterior:

1. `01_DDL_biblioteca_campus.sql`
2. `02_DML_biblioteca_campus.sql`
3. `03_DQL_biblioteca_campus.sql`

El primer archivo usa `DROP DATABASE IF EXISTS`, así que borra la base `biblioteca_campus` si ya existe y la vuelve a crear. Esto permite reejecutar el proceso completo desde cero.

## Notas

- MySQL Workbench activa por defecto el modo **Safe Updates**, que bloquea `UPDATE` y `DELETE` sin llave primaria en el `WHERE`. El archivo 02 lo desactiva con `SET SQL_SAFE_UPDATES = 0;` para la actualización por género y lo vuelve a activar al final. Si Workbench sigue bloqueando la ejecución, desactívalo desde *Edit → Preferences → SQL Editor*.
- Los datos insertados en el archivo 02 son de ejemplo y están diseñados para que las consultas de la Parte 3 devuelvan los resultados esperados.
- La eliminación del socio 6 se hace en dos pasos: primero sus préstamos y después el socio. Borrar al socio primero provocaría un error de llave foránea (1451), porque la tabla `prestamo` depende de `socio`.

## Resultados esperados de la Parte 3

| Consulta | Descripción | Filas |
|---|---|---|
| Q1 | Libros publicados antes de 1980, ordenados por año | 3 |
| Q2 | Novelas publicadas en 1980 o después | 4 |
| Q3 | Libros que no son novelas o tienen 3 ejemplares o más | 4 |
| Q4 | Préstamos pendientes de devolución | 4 |
