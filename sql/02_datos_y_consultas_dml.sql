-- =====================================================================
-- SICA-ADSO | Archivo: 02_datos_y_consultas_dml.sql
-- DML: datos de prueba (ficticios, contexto CEET) y consultas SQL requeridas
-- Ejecutar DESPUÉS de 01_estructura_ddl.sql
-- =====================================================================
USE bd_control_asistencia;

-- ---------------------------------------------------------------------
-- A. INSERT: datos de prueba
-- ---------------------------------------------------------------------
INSERT INTO roles (nombre_rol, descripcion) VALUES
('Administrador','Coordinación / apoyo: gestión completa, auditoría y reportes globales'),
('Instructor','Crea sesiones, toma asistencia, valida excusas y consulta reportes de sus fichas'),
('Aprendiz','Consulta de solo lectura de su historial y porcentaje de asistencia');

INSERT INTO programas (codigo_programa, nombre_programa, nivel_formacion) VALUES
('228118','Análisis y Desarrollo de Software','Tecnólogo'),
('228106','Gestión de Redes de Datos','Tecnólogo');

INSERT INTO fichas (codigo_ficha, id_programa, jornada, estado, fecha_inicio, fecha_fin) VALUES
('2977101',1,'Mañana','En ejecución','2026-01-19','2027-12-17'),
('2977102',1,'Tarde','En ejecución','2026-01-19','2027-12-17'),
('2899005',2,'Noche','Finalizada','2024-02-05','2026-02-06');

INSERT INTO usuarios (id_rol, id_ficha, tipo_documento, numero_documento, nombres, apellidos, correo_institucional, clave_hash) VALUES
(1,NULL,'CC','52100001','Marcela','Rincón Ospina','mrincon@sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(2,NULL,'CC','79200002','Hernán','Cortés Bernal','hcortes@sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(2,NULL,'CC','80300003','Luz Dary','Pardo Gil','ldpardo@sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(2,NULL,'CC','51400004','Jorge Iván','Salcedo Mora','jisalcedo@sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000100','Juan Camilo','Acosta Vargas','juan.acosta@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000107','Laura Sofía','Barrera Duque','laura.barrera@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000114','Andrés Felipe','Cárdenas Rojas','andres.cardenas@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000121','Valentina','Díaz Montoya','valentina.diaz@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000128','Santiago','Escobar Peña','santiago.escobar@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000135','María Fernanda','Fonseca Lara','maria.fonseca@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000142','Daniel Esteban','Gómez Quintero','daniel.gomez@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000149','Natalia','Herrera Sierra','natalia.herrera@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000156','Sebastián','Isaza Mejía','sebastian.isaza@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,1,'CC','1001000163','Karen Dayana','Jiménez Cruz','karen.jimenez@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,2,'CC','1001000170','Kevin Stiven','Leal Torres','kevin.leal@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,2,'CC','1001000177','Paula Andrea','Moreno Ríos','paula.moreno@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,2,'CC','1001000184','Cristian David','Nieto Parra','cristian.nieto@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,2,'CC','1001000191','Mariana','Ortiz Salazar','mariana.ortiz@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,2,'CC','1001000198','Esteban','Pineda Ruiz','esteban.pineda@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,2,'CC','1001000205','Gabriela','Quiroga Soto','gabriela.quiroga@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,2,'CC','1001000212','Julián Mauricio','Ramírez Ávila','julian.ramirez@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas'),
(3,2,'CC','1001000219','Tatiana','Suárez Beltrán','tatiana.suarez@soy.sena.edu.co','$2y$10$DEMO.hash.solo.para.practicas.academicas');

-- Asignación de instructores a fichas (N:M)
INSERT INTO fichas_instructores (id_ficha, id_instructor, fecha_asignacion) VALUES
(1,2,'2026-01-19'),(1,3,'2026-01-19'),(2,3,'2026-01-19'),(2,4,'2026-01-19'),(3,2,'2024-02-05');

INSERT INTO competencias (codigo_competencia, nombre_competencia) VALUES
('220501094','Analizar los requisitos del cliente para construir el sistema de información'),
('220501092','Diseñar el sistema de acuerdo con los requisitos del cliente'),
('220501093','Construir el sistema que cumpla con los requisitos de la solución informática'),
('220501096','Implementar la solución de software de acuerdo con los requisitos del cliente');

-- Sesiones de formación (ids 1-6 ficha 2977101, ids 7-10 ficha 2977102)
INSERT INTO sesiones_formacion (id_ficha, id_instructor, id_competencia, fecha_sesion, hora_inicio, hora_fin, ambiente) VALUES
(1,2,1,'2026-11-02','06:00:00','12:00:00','Ambiente 301 - Sistemas'),
(1,3,2,'2026-11-03','06:00:00','12:00:00','Ambiente 302 - Sistemas'),
(1,2,2,'2026-11-04','06:00:00','12:00:00','Ambiente 301 - Sistemas'),
(1,3,3,'2026-11-05','06:00:00','12:00:00','Ambiente 302 - Sistemas'),
(1,2,3,'2026-11-06','06:00:00','12:00:00','Ambiente 301 - Sistemas'),
(1,3,4,'2026-11-09','06:00:00','12:00:00','Ambiente 302 - Sistemas'),
(2,3,2,'2026-11-02','12:30:00','18:30:00','Ambiente 303 - Sistemas'),
(2,4,3,'2026-11-03','12:30:00','18:30:00','Ambiente 303 - Sistemas'),
(2,3,3,'2026-11-04','12:30:00','18:30:00','Ambiente 304 - Sistemas'),
(2,4,4,'2026-11-05','12:30:00','18:30:00','Ambiente 304 - Sistemas');

-- Asistencias registradas (92 registros): ficha 2977101 = 10 aprendices x 6 sesiones; ficha 2977102 = 8 aprendices x 4 sesiones
INSERT INTO asistencias (id_sesion, id_aprendiz, id_registrador, estado, observaciones) VALUES
(1,5,2,'Presente',NULL),
(1,6,2,'Ausente','Sin excusa al momento del registro'),
(1,7,2,'Presente',NULL),
(1,8,2,'Presente',NULL),
(1,9,2,'Presente',NULL),
(1,10,2,'Retardo','Llegó 20 minutos tarde'),
(1,11,2,'Ausente','Sin excusa al momento del registro'),
(1,12,2,'Presente',NULL),
(1,13,2,'Presente',NULL),
(1,14,2,'Presente',NULL),
(2,5,3,'Retardo','Llegó 25 minutos tarde'),
(2,6,3,'Ausente','Sin excusa al momento del registro'),
(2,7,3,'Presente',NULL),
(2,8,3,'Presente',NULL),
(2,9,3,'Ausente','Sin excusa al momento del registro'),
(2,10,3,'Presente',NULL),
(2,11,3,'Presente',NULL),
(2,12,3,'Presente',NULL),
(2,13,3,'Presente',NULL),
(2,14,3,'Presente',NULL),
(3,5,2,'Presente',NULL),
(3,6,2,'Ausente','Sin excusa al momento del registro'),
(3,7,2,'Presente',NULL),
(3,8,2,'Excusa Justificada','Cita médica presentada a coordinación'),
(3,9,2,'Presente',NULL),
(3,10,2,'Presente',NULL),
(3,11,2,'Presente',NULL),
(3,12,2,'Presente',NULL),
(3,13,2,'Ausente','Sin excusa al momento del registro'),
(3,14,2,'Presente',NULL),
(4,5,3,'Presente',NULL),
(4,6,3,'Presente',NULL),
(4,7,3,'Retardo','Llegó 15 minutos tarde'),
(4,8,3,'Presente',NULL),
(4,9,3,'Ausente','Sin excusa al momento del registro'),
(4,10,3,'Presente',NULL),
(4,11,3,'Ausente','Sin excusa al momento del registro'),
(4,12,3,'Presente',NULL),
(4,13,3,'Presente',NULL),
(4,14,3,'Presente',NULL),
(5,5,2,'Presente',NULL),
(5,6,2,'Presente',NULL),
(5,7,2,'Presente',NULL),
(5,8,2,'Presente',NULL),
(5,9,2,'Ausente','Sin excusa al momento del registro'),
(5,10,2,'Presente',NULL),
(5,11,2,'Presente',NULL),
(5,12,2,'Excusa Justificada','Calamidad doméstica reportada por correo'),
(5,13,2,'Presente',NULL),
(5,14,2,'Presente',NULL),
(6,5,3,'Presente',NULL),
(6,6,3,'Presente',NULL),
(6,7,3,'Presente',NULL),
(6,8,3,'Presente',NULL),
(6,9,3,'Ausente','Sin excusa al momento del registro'),
(6,10,3,'Retardo','Llegó 30 minutos tarde'),
(6,11,3,'Presente',NULL),
(6,12,3,'Presente',NULL),
(6,13,3,'Presente',NULL),
(6,14,3,'Presente',NULL),
(7,15,3,'Presente',NULL),
(7,16,3,'Retardo','Llegó 10 minutos tarde'),
(7,17,3,'Ausente','Sin excusa al momento del registro'),
(7,18,3,'Presente',NULL),
(7,19,3,'Presente',NULL),
(7,20,3,'Presente',NULL),
(7,21,3,'Presente',NULL),
(7,22,3,'Presente',NULL),
(8,15,4,'Presente',NULL),
(8,16,4,'Presente',NULL),
(8,17,4,'Ausente','Sin excusa al momento del registro'),
(8,18,4,'Excusa Justificada','Incapacidad médica'),
(8,19,4,'Presente',NULL),
(8,20,4,'Ausente','Sin excusa al momento del registro'),
(8,21,4,'Presente',NULL),
(8,22,4,'Presente',NULL),
(9,15,3,'Presente',NULL),
(9,16,3,'Presente',NULL),
(9,17,3,'Ausente','Sin excusa al momento del registro'),
(9,18,3,'Presente',NULL),
(9,19,3,'Presente',NULL),
(9,20,3,'Presente',NULL),
(9,21,3,'Presente',NULL),
(9,22,3,'Ausente','Sin excusa al momento del registro'),
(10,15,4,'Presente',NULL),
(10,16,4,'Presente',NULL),
(10,17,4,'Presente',NULL),
(10,18,4,'Presente',NULL),
(10,19,4,'Retardo','Llegó 40 minutos tarde'),
(10,20,4,'Ausente','Sin excusa al momento del registro'),
(10,21,4,'Presente',NULL),
(10,22,4,'Presente',NULL);

-- Novedades de excusa ya validadas
INSERT INTO novedades_excusa (id_asistencia, id_validador, motivo, fecha_validacion) VALUES
((SELECT id_asistencia FROM asistencias WHERE id_sesion=3 AND id_aprendiz=8),2,'Cita médica presentada a coordinación','2026-11-10'),
((SELECT id_asistencia FROM asistencias WHERE id_sesion=5 AND id_aprendiz=12),2,'Calamidad doméstica reportada por correo','2026-11-11'),
((SELECT id_asistencia FROM asistencias WHERE id_sesion=8 AND id_aprendiz=18),4,'Incapacidad médica','2026-11-12');


-- ---------------------------------------------------------------------
-- B. CONSULTAS SQL REQUERIDAS
-- ---------------------------------------------------------------------

-- B1. Aprendices de una ficha (2977101) ordenados alfabéticamente con su estado actual
SELECT u.id_usuario, u.apellidos, u.nombres, u.correo_institucional, u.estado
FROM usuarios u
JOIN roles r  ON r.id_rol = u.id_rol
JOIN fichas f ON f.id_ficha = u.id_ficha
WHERE f.codigo_ficha = '2977101'
  AND r.nombre_rol = 'Aprendiz'
ORDER BY u.apellidos ASC, u.nombres ASC;

-- B2. Historial de asistencia de un aprendiz (id 6): fecha, instructor que registró y estado
--     INNER JOIN entre 5 tablas
SELECT CONCAT(ap.nombres,' ',ap.apellidos) AS aprendiz,
       s.fecha_sesion,
       c.nombre_competencia,
       CONCAT(ins.nombres,' ',ins.apellidos) AS instructor_registra,
       a.estado,
       a.observaciones
FROM asistencias a
INNER JOIN usuarios ap            ON ap.id_usuario = a.id_aprendiz
INNER JOIN usuarios ins           ON ins.id_usuario = a.id_registrador
INNER JOIN sesiones_formacion s   ON s.id_sesion = a.id_sesion
INNER JOIN competencias c         ON c.id_competencia = s.id_competencia
WHERE a.id_aprendiz = 6
ORDER BY s.fecha_sesion;

-- B3. Inasistencias injustificadas por aprendiz en un rango de fechas (COUNT + GROUP BY + HAVING >= 3)
SELECT CONCAT(u.nombres,' ',u.apellidos) AS aprendiz,
       f.codigo_ficha,
       COUNT(*) AS inasistencias_injustificadas
FROM asistencias a
JOIN sesiones_formacion s ON s.id_sesion = a.id_sesion
JOIN usuarios u           ON u.id_usuario = a.id_aprendiz
JOIN fichas f             ON f.id_ficha = u.id_ficha
WHERE a.estado = 'Ausente'
  AND s.fecha_sesion BETWEEN '2026-11-01' AND '2026-11-30'
GROUP BY a.id_aprendiz, u.nombres, u.apellidos, f.codigo_ficha
HAVING COUNT(*) >= 3
ORDER BY inasistencias_injustificadas DESC;

-- B4. UPDATE: pasar una asistencia de 'Ausente' a 'Excusa Justificada' con su observación
--     (aprendiz 13, sesión 3). Se hace en transacción junto con el registro de la novedad (RF-05).
START TRANSACTION;

UPDATE asistencias
   SET estado = 'Excusa Justificada',
       observaciones = 'Cambio a excusa: presentó certificado de cita médica el 2026-11-10'
 WHERE id_aprendiz = 13
   AND id_sesion = 3
   AND estado = 'Ausente';

INSERT INTO novedades_excusa (id_asistencia, id_validador, motivo, fecha_validacion)
SELECT id_asistencia, 2, 'Certificado de cita médica', '2026-11-10'
FROM asistencias
WHERE id_aprendiz = 13 AND id_sesion = 3;

COMMIT;

-- Verificación del cambio y de la auditoría automática
SELECT a.id_asistencia, a.estado, a.observaciones, n.motivo, n.fecha_validacion
FROM asistencias a
LEFT JOIN novedades_excusa n ON n.id_asistencia = a.id_asistencia
WHERE a.id_aprendiz = 13 AND a.id_sesion = 3;

SELECT * FROM auditoria_asistencias;

-- ---------------------------------------------------------------------
-- C. OTRAS SENTENCIAS (UPDATE, DELETE y SELECT avanzados)
-- ---------------------------------------------------------------------

-- C1. UPDATE: un aprendiz se retira del programa (no se elimina, solo cambia de estado)
UPDATE usuarios
   SET estado = 'Retirado'
 WHERE id_usuario = 22 AND id_rol = 3;

-- C2. DELETE: solo se pueden eliminar registros SIN historial. Se crea un aprendiz de prueba y se elimina.
INSERT INTO usuarios (id_rol, id_ficha, tipo_documento, numero_documento, nombres, apellidos, correo_institucional, clave_hash)
VALUES (3, 2, 'CC', '1099999999', 'Prueba', 'Eliminable', 'prueba.eliminable@soy.sena.edu.co', 'hash_demo');

DELETE FROM usuarios WHERE numero_documento = '1099999999' AND estado = 'Activo';

-- C3. Intentos que deben FALLAR (descomentar uno a la vez para la sustentación):
-- DELETE FROM usuarios WHERE id_usuario = 6;          -- falla: el aprendiz tiene historial (FK RESTRICT)
-- INSERT INTO asistencias (id_sesion,id_aprendiz,id_registrador,estado) VALUES (1,5,2,'Presente');
--                                                      -- falla: registro duplicado (UNIQUE compuesto)
-- UPDATE asistencias SET estado='Presente' WHERE id_aprendiz=9 AND id_sesion=2;
--                                                      -- falla: cambio sin observación nueva (trigger)

-- C4. LEFT JOIN: aprendices activos sin ninguna asistencia registrada
SELECT u.id_usuario, u.apellidos, u.nombres
FROM usuarios u
LEFT JOIN asistencias a ON a.id_aprendiz = u.id_usuario
WHERE u.id_rol = 3 AND a.id_asistencia IS NULL;

-- C5. Porcentaje de asistencia acumulada (vista) - ordenado de menor a mayor
SELECT * FROM v_porcentaje_asistencia ORDER BY porcentaje_asistencia ASC;

-- C6. Alertas de deserción (RF-07) con la vista
SELECT * FROM v_alertas_desercion ORDER BY inasistencias_injustificadas DESC;

-- C7. Resumen por ficha y estado de asistencia (funciones de agregación)
SELECT f.codigo_ficha, a.estado, COUNT(*) AS cantidad
FROM asistencias a
JOIN sesiones_formacion s ON s.id_sesion = a.id_sesion
JOIN fichas f ON f.id_ficha = s.id_ficha
GROUP BY f.codigo_ficha, a.estado
ORDER BY f.codigo_ficha, cantidad DESC;

-- C8. Historial de un aprendiz por competencia y rango de fechas (RF-06) con la vista
SELECT fecha_sesion, nombre_competencia, instructor, estado
FROM v_historial_aprendiz
WHERE id_aprendiz = 9
  AND fecha_sesion BETWEEN '2026-11-02' AND '2026-11-06'
ORDER BY fecha_sesion;

-- C9. Sesiones dictadas por cada instructor
SELECT CONCAT(i.nombres,' ',i.apellidos) AS instructor, COUNT(*) AS sesiones
FROM sesiones_formacion s
JOIN usuarios i ON i.id_usuario = s.id_instructor
GROUP BY s.id_instructor, i.nombres, i.apellidos
ORDER BY sesiones DESC;
