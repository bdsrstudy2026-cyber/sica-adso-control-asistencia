-- =====================================================================
-- SICA-ADSO | Archivo: 03_roles_permisos.sql
-- Seguridad por roles: usuarios MySQL y sentencias GRANT
-- Ejecutar con un usuario con privilegios (root) DESPUÉS de los archivos 01 y 02.
-- Las contraseñas son de práctica académica: cámbielas en un entorno real.
-- =====================================================================
USE bd_control_asistencia;

DROP USER IF EXISTS 'sica_admin'@'localhost';
DROP USER IF EXISTS 'sica_instructor'@'localhost';
DROP USER IF EXISTS 'sica_aprendiz'@'localhost';

CREATE USER 'sica_admin'@'localhost'      IDENTIFIED BY 'Admin#2026';
CREATE USER 'sica_instructor'@'localhost' IDENTIFIED BY 'Instr#2026';
CREATE USER 'sica_aprendiz'@'localhost'   IDENTIFIED BY 'Aprend#2026';

-- ---------------------------------------------------------------------
-- ADMINISTRADOR: gestión completa de usuarios, fichas, asignaciones y auditoría.
-- No recibe DELETE (regla: no se elimina físicamente; se cambia el estado).
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.roles               TO 'sica_admin'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.programas           TO 'sica_admin'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.fichas              TO 'sica_admin'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.usuarios            TO 'sica_admin'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.fichas_instructores TO 'sica_admin'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.competencias        TO 'sica_admin'@'localhost';
GRANT SELECT                 ON bd_control_asistencia.sesiones_formacion  TO 'sica_admin'@'localhost';
GRANT SELECT                 ON bd_control_asistencia.asistencias         TO 'sica_admin'@'localhost';
GRANT SELECT                 ON bd_control_asistencia.novedades_excusa    TO 'sica_admin'@'localhost';
GRANT SELECT                 ON bd_control_asistencia.auditoria_asistencias TO 'sica_admin'@'localhost';
GRANT SELECT ON bd_control_asistencia.v_historial_aprendiz     TO 'sica_admin'@'localhost';
GRANT SELECT ON bd_control_asistencia.v_porcentaje_asistencia  TO 'sica_admin'@'localhost';
GRANT SELECT ON bd_control_asistencia.v_alertas_desercion      TO 'sica_admin'@'localhost';

-- ---------------------------------------------------------------------
-- INSTRUCTOR: crea sesiones, toma asistencia y valida excusas.
-- Solo lectura sobre usuarios, fichas y competencias.
-- ---------------------------------------------------------------------
GRANT SELECT ON bd_control_asistencia.usuarios            TO 'sica_instructor'@'localhost';
GRANT SELECT ON bd_control_asistencia.fichas              TO 'sica_instructor'@'localhost';
GRANT SELECT ON bd_control_asistencia.programas           TO 'sica_instructor'@'localhost';
GRANT SELECT ON bd_control_asistencia.fichas_instructores TO 'sica_instructor'@'localhost';
GRANT SELECT ON bd_control_asistencia.competencias        TO 'sica_instructor'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.sesiones_formacion TO 'sica_instructor'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.asistencias        TO 'sica_instructor'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.novedades_excusa   TO 'sica_instructor'@'localhost';
GRANT SELECT ON bd_control_asistencia.v_historial_aprendiz     TO 'sica_instructor'@'localhost';
GRANT SELECT ON bd_control_asistencia.v_porcentaje_asistencia  TO 'sica_instructor'@'localhost';
GRANT SELECT ON bd_control_asistencia.v_alertas_desercion      TO 'sica_instructor'@'localhost';

-- ---------------------------------------------------------------------
-- APRENDIZ: acceso de solo lectura, únicamente a vistas de consulta.
-- (El filtro "solo mis datos" lo aplica la aplicación con WHERE id_aprendiz = <usuario en sesión>.)
-- ---------------------------------------------------------------------
GRANT SELECT ON bd_control_asistencia.v_historial_aprendiz    TO 'sica_aprendiz'@'localhost';
GRANT SELECT ON bd_control_asistencia.v_porcentaje_asistencia TO 'sica_aprendiz'@'localhost';

FLUSH PRIVILEGES;

-- Verificación
SHOW GRANTS FOR 'sica_admin'@'localhost';
SHOW GRANTS FOR 'sica_instructor'@'localhost';
SHOW GRANTS FOR 'sica_aprendiz'@'localhost';
