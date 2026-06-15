USE estudiantes_cursos;

INSERT INTO estudiantes (nombre, edad)
VALUES
('Adam Rebolledo', 20),
('Susana Pereira', 22),
('Catalina Rojas', 19),
('Adolfo Rojas', 21),
('Bailey Rojas', 23);


INSERT INTO cursos (nombre, duracion)
VALUES
('Base de Datos', 40),
('Programacion Web', 60),
('Ingles Basico', 30),
('Excel Intermedio', 25);


INSERT INTO inscripciones (id_estudiante, id_curso)
VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 3),
(3, 2),
(3, 4),
(4, 3),
(4, 4);


SELECT
    estudiantes.id,
    estudiantes.nombre AS estudiante,
    cursos.nombre AS curso
FROM estudiantes
INNER JOIN inscripciones
ON estudiantes.id = inscripciones.id_estudiante
INNER JOIN cursos
ON cursos.id = inscripciones.id_curso;


SELECT
    estudiantes.id,
    estudiantes.nombre AS estudiante,
    cursos.nombre AS curso
FROM estudiantes
INNER JOIN inscripciones
ON estudiantes.id = inscripciones.id_estudiante
INNER JOIN cursos
ON cursos.id = inscripciones.id_curso
WHERE cursos.nombre = 'Base de Datos';


SELECT
    estudiantes.nombre AS estudiante,
    cursos.id,
    cursos.nombre AS curso,
    cursos.duracion
FROM estudiantes
INNER JOIN inscripciones
ON estudiantes.id = inscripciones.id_estudiante
INNER JOIN cursos
ON cursos.id = inscripciones.id_curso
WHERE estudiantes.nombre = 'Adam Rebolledo';


SELECT
    cursos.nombre AS curso,
    COUNT(inscripciones.id_estudiante) AS cantidad_estudiantes
FROM cursos
LEFT JOIN inscripciones
ON cursos.id = inscripciones.id_curso
GROUP BY cursos.id, cursos.nombre;


SELECT
    estudiantes.id,
    estudiantes.nombre,
    estudiantes.edad
FROM estudiantes
LEFT JOIN inscripciones
ON estudiantes.id = inscripciones.id_estudiante
WHERE inscripciones.id_estudiante IS NULL;