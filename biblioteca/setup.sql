IF DB_ID('bilfxgqshkbd5cakrful') IS NULL
  CREATE DATABASE [bilfxgqshkbd5cakrful];
GO
USE [bilfxgqshkbd5cakrful];

-- Tabla autores
CREATE TABLE autores (
  id INT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL
);

INSERT INTO autores (id, nombre) VALUES
  (6, 'homero');

-- Tabla estudiantes
CREATE TABLE estudiantes (
  id INT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL
);

INSERT INTO estudiantes (id, nombre) VALUES
  (34, 'liliam');

-- Tabla libros
CREATE TABLE libros (
  id INT PRIMARY KEY,
  titulo VARCHAR(150) NOT NULL,
  autorId INT NOT NULL,
  CONSTRAINT fk_libros_autor FOREIGN KEY (autorId) REFERENCES autores(id) ON DELETE CASCADE
);

-- example: ensure the autorId references an existing autor (6)
INSERT INTO libros (id, titulo, autorId) VALUES
  (43, 'don quijote de la mancha', 6);

-- Tabla perfiles_autor
CREATE TABLE perfiles_autor (
  id INT PRIMARY KEY,
  autorId INT UNIQUE,
  biografia TEXT,
  CONSTRAINT fk_perfiles_autor_autor FOREIGN KEY (autorId) REFERENCES autores(id)
);

INSERT INTO perfiles_autor (id, autorId, biografia) VALUES
  (8, 6, 'libro 231');

-- Tabla prestamos
CREATE TABLE prestamos (
  libroId INT NOT NULL,
  estudianteId INT NOT NULL,
  fecha_prestamo DATE,
  PRIMARY KEY (libroId, estudianteId),
  CONSTRAINT fk_prestamos_libro FOREIGN KEY (libroId) REFERENCES libros(id) ON DELETE CASCADE,
  CONSTRAINT fk_prestamos_estudiante FOREIGN KEY (estudianteId) REFERENCES estudiantes(id) ON DELETE CASCADE
);

-- example: use existing libro and estudiante ids to avoid FK violations
INSERT INTO prestamos (libroId, estudianteId, fecha_prestamo) VALUES
  (43, 34, '2025-09-23'),
  (43, 34, '2025-09-10'),
  (43, 34, '2025-09-10');
