-- =====================================================================
-- SICA-ADSO | Sistema de Control de Asistencia de Aprendices
-- SENA - CEET | Programa ADSO (228118) - IV Trimestre
-- Archivo: 01_estructura_ddl.sql  (DDL: base de datos, tablas, restricciones, índices, vistas y triggers)
-- Motor: MySQL 8.x / MariaDB 10.5+  |  InnoDB, utf8mb4
-- =====================================================================

DROP DATABASE IF EXISTS bd_control_asistencia;
CREATE DATABASE bd_control_asistencia
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE bd_control_asistencia;

-- ---------------------------------------------------------------------
-- 1. ROLES del sistema (Administrador, Instructor, Aprendiz)
-- ---------------------------------------------------------------------
CREATE TABLE roles (
  id_rol       INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  nombre_rol   VARCHAR(30)   NOT NULL,
  descripcion  VARCHAR(150)  NOT NULL,
  PRIMARY KEY (id_rol),
  CONSTRAINT uq_roles_nombre UNIQUE (nombre_rol)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 2. PROGRAMAS de formación (evita repetir el nombre del programa en cada ficha -> 3FN)
-- ---------------------------------------------------------------------
CREATE TABLE programas (
  id_programa      INT UNSIGNED NOT NULL AUTO_INCREMENT,
  codigo_programa  VARCHAR(10)  NOT NULL,
  nombre_programa  VARCHAR(120) NOT NULL,
  nivel_formacion  ENUM('Técnico','Tecnólogo','Especialización') NOT NULL DEFAULT 'Tecnólogo',
  PRIMARY KEY (id_programa),
  CONSTRAINT uq_programas_codigo UNIQUE (codigo_programa)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 3. FICHAS (RF-01)
-- ---------------------------------------------------------------------
CREATE TABLE fichas (
  id_ficha      INT UNSIGNED NOT NULL AUTO_INCREMENT,
  codigo_ficha  VARCHAR(10)  NOT NULL,
  id_programa   INT UNSIGNED NOT NULL,
  jornada       ENUM('Mañana','Tarde','Noche') NOT NULL,
  estado        ENUM('Planeada','En ejecución','Finalizada','Cancelada') NOT NULL DEFAULT 'Planeada',
  fecha_inicio  DATE NOT NULL,
  fecha_fin     DATE NOT NULL,
  PRIMARY KEY (id_ficha),
  CONSTRAINT uq_fichas_codigo UNIQUE (codigo_ficha),
  CONSTRAINT fk_fichas_programa FOREIGN KEY (id_programa) REFERENCES programas (id_programa)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT ck_fichas_fechas CHECK (fecha_fin > fecha_inicio)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 4. USUARIOS (Administradores, Instructores y Aprendices) (RF-02)
--    id_ficha solo aplica a aprendices (una única ficha activa); es NULL para los demás roles.
--    Regla de negocio: NO se borra físicamente; se cambia el estado.
-- ---------------------------------------------------------------------
CREATE TABLE usuarios (
  id_usuario           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_rol               INT UNSIGNED NOT NULL,
  id_ficha             INT UNSIGNED NULL,
  tipo_documento       ENUM('CC','TI','CE','PPT') NOT NULL DEFAULT 'CC',
  numero_documento     VARCHAR(15)  NOT NULL,
  nombres              VARCHAR(60)  NOT NULL,
  apellidos            VARCHAR(60)  NOT NULL,
  correo_institucional VARCHAR(100) NOT NULL,
  clave_hash           VARCHAR(255) NOT NULL,
  estado               ENUM('Activo','Retirado','Cancelado') NOT NULL DEFAULT 'Activo',
  fecha_creacion       TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_usuario),
  CONSTRAINT uq_usuarios_documento UNIQUE (tipo_documento, numero_documento),
  CONSTRAINT uq_usuarios_correo UNIQUE (correo_institucional),
  CONSTRAINT fk_usuarios_rol FOREIGN KEY (id_rol) REFERENCES roles (id_rol)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_usuarios_ficha FOREIGN KEY (id_ficha) REFERENCES fichas (id_ficha)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT ck_usuarios_correo CHECK (correo_institucional LIKE '%@%')
) ENGINE=InnoDB;

CREATE INDEX idx_usuarios_ficha ON usuarios (id_ficha);
CREATE INDEX idx_usuarios_apellidos ON usuarios (apellidos, nombres);

-- ---------------------------------------------------------------------
-- 5. ASIGNACIÓN DE INSTRUCTORES A FICHAS (relación N:M resuelta)
-- ---------------------------------------------------------------------
CREATE TABLE fichas_instructores (
  id_ficha        INT UNSIGNED NOT NULL,
  id_instructor   INT UNSIGNED NOT NULL,
  fecha_asignacion DATE NOT NULL DEFAULT (CURRENT_DATE),
  PRIMARY KEY (id_ficha, id_instructor),
  CONSTRAINT fk_fi_ficha FOREIGN KEY (id_ficha) REFERENCES fichas (id_ficha)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_fi_instructor FOREIGN KEY (id_instructor) REFERENCES usuarios (id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 6. COMPETENCIAS (para filtrar el historial por competencia, RF-06)
-- ---------------------------------------------------------------------
CREATE TABLE competencias (
  id_competencia      INT UNSIGNED NOT NULL AUTO_INCREMENT,
  codigo_competencia  VARCHAR(15)  NOT NULL,
  nombre_competencia  VARCHAR(150) NOT NULL,
  PRIMARY KEY (id_competencia),
  CONSTRAINT uq_competencias_codigo UNIQUE (codigo_competencia)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 7. SESIONES DE FORMACIÓN (RF-03)
-- ---------------------------------------------------------------------
CREATE TABLE sesiones_formacion (
  id_sesion       INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_ficha        INT UNSIGNED NOT NULL,
  id_instructor   INT UNSIGNED NOT NULL,
  id_competencia  INT UNSIGNED NOT NULL,
  fecha_sesion    DATE         NOT NULL,
  hora_inicio     TIME         NOT NULL,
  hora_fin        TIME         NOT NULL,
  ambiente        VARCHAR(40)  NOT NULL,
  PRIMARY KEY (id_sesion),
  CONSTRAINT uq_sesion_ficha_fecha_hora UNIQUE (id_ficha, fecha_sesion, hora_inicio),
  CONSTRAINT fk_sesiones_ficha FOREIGN KEY (id_ficha) REFERENCES fichas (id_ficha)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_sesiones_instructor FOREIGN KEY (id_instructor) REFERENCES usuarios (id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_sesiones_competencia FOREIGN KEY (id_competencia) REFERENCES competencias (id_competencia)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT ck_sesiones_horas CHECK (hora_fin > hora_inicio)
) ENGINE=InnoDB;

CREATE INDEX idx_sesiones_fecha ON sesiones_formacion (fecha_sesion);

-- ---------------------------------------------------------------------
-- 8. ASISTENCIAS (RF-04)
--    Regla: un aprendiz no puede tener dos registros para la misma sesión (UNIQUE compuesto).
-- ---------------------------------------------------------------------
CREATE TABLE asistencias (
  id_asistencia   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_sesion       INT UNSIGNED NOT NULL,
  id_aprendiz     INT UNSIGNED NOT NULL,
  id_registrador  INT UNSIGNED NOT NULL,
  estado          ENUM('Presente','Ausente','Retardo','Excusa Justificada') NOT NULL,
  observaciones   VARCHAR(255) NULL,
  fecha_registro  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_asistencia),
  CONSTRAINT uq_asistencia_sesion_aprendiz UNIQUE (id_sesion, id_aprendiz),
  CONSTRAINT fk_asist_sesion FOREIGN KEY (id_sesion) REFERENCES sesiones_formacion (id_sesion)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_asist_aprendiz FOREIGN KEY (id_aprendiz) REFERENCES usuarios (id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_asist_registrador FOREIGN KEY (id_registrador) REFERENCES usuarios (id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE INDEX idx_asistencias_aprendiz ON asistencias (id_aprendiz, estado);

-- ---------------------------------------------------------------------
-- 9. NOVEDADES / EXCUSAS (RF-05)
-- ---------------------------------------------------------------------
CREATE TABLE novedades_excusa (
  id_novedad        INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_asistencia     INT UNSIGNED NOT NULL,
  id_validador      INT UNSIGNED NOT NULL,
  motivo            VARCHAR(255) NOT NULL,
  fecha_validacion  DATE         NOT NULL,
  PRIMARY KEY (id_novedad),
  CONSTRAINT uq_novedad_asistencia UNIQUE (id_asistencia),
  CONSTRAINT fk_nov_asistencia FOREIGN KEY (id_asistencia) REFERENCES asistencias (id_asistencia)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_nov_validador FOREIGN KEY (id_validador) REFERENCES usuarios (id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 10. AUDITORÍA de cambios en asistencias (trazabilidad para el Administrador)
-- ---------------------------------------------------------------------
CREATE TABLE auditoria_asistencias (
  id_auditoria     INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_asistencia    INT UNSIGNED NOT NULL,
  estado_anterior  VARCHAR(30)  NOT NULL,
  estado_nuevo     VARCHAR(30)  NOT NULL,
  observacion      VARCHAR(255) NOT NULL,
  fecha_cambio     TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_auditoria),
  CONSTRAINT fk_aud_asistencia FOREIGN KEY (id_asistencia) REFERENCES asistencias (id_asistencia)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- TRIGGERS: reglas de negocio obligatorias
-- ---------------------------------------------------------------------
DELIMITER $$

-- Regla: solo se toma asistencia en sesiones de fichas 'En ejecución'
CREATE TRIGGER trg_asistencia_ficha_en_ejecucion
BEFORE INSERT ON asistencias
FOR EACH ROW
BEGIN
  DECLARE v_estado VARCHAR(20);
  SELECT f.estado INTO v_estado
    FROM sesiones_formacion s
    JOIN fichas f ON f.id_ficha = s.id_ficha
   WHERE s.id_sesion = NEW.id_sesion;
  IF v_estado <> 'En ejecución' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Solo se puede tomar asistencia en fichas En ejecución';
  END IF;
END$$

-- Regla: toda modificación posterior del estado exige una observación nueva que la justifique
CREATE TRIGGER trg_asistencia_modificacion_observada
BEFORE UPDATE ON asistencias
FOR EACH ROW
BEGIN
  IF NEW.estado <> OLD.estado THEN
    IF NEW.observaciones IS NULL OR TRIM(NEW.observaciones) = ''
       OR NEW.observaciones <=> OLD.observaciones THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Todo cambio de estado requiere una observación que lo justifique';
    END IF;
  END IF;
END$$

-- Auditoría automática de cada cambio de estado
CREATE TRIGGER trg_asistencia_auditoria
AFTER UPDATE ON asistencias
FOR EACH ROW
BEGIN
  IF NEW.estado <> OLD.estado THEN
    INSERT INTO auditoria_asistencias (id_asistencia, estado_anterior, estado_nuevo, observacion)
    VALUES (NEW.id_asistencia, OLD.estado, NEW.estado, NEW.observaciones);
  END IF;
END$$

DELIMITER ;

-- ---------------------------------------------------------------------
-- VISTAS de apoyo (RF-06 y RF-07)
-- ---------------------------------------------------------------------

-- Historial cronológico por aprendiz (RF-06)
CREATE VIEW v_historial_aprendiz AS
SELECT a.id_aprendiz,
       CONCAT(u.nombres, ' ', u.apellidos) AS aprendiz,
       s.fecha_sesion,
       c.nombre_competencia,
       CONCAT(i.nombres, ' ', i.apellidos) AS instructor,
       a.estado,
       a.observaciones
FROM asistencias a
JOIN usuarios u            ON u.id_usuario = a.id_aprendiz
JOIN sesiones_formacion s  ON s.id_sesion = a.id_sesion
JOIN competencias c        ON c.id_competencia = s.id_competencia
JOIN usuarios i            ON i.id_usuario = a.id_registrador;

-- Porcentaje de asistencia acumulada por aprendiz (Presente, Retardo y Excusa cuentan como asistencia válida)
CREATE VIEW v_porcentaje_asistencia AS
SELECT a.id_aprendiz,
       CONCAT(u.nombres, ' ', u.apellidos) AS aprendiz,
       f.codigo_ficha,
       COUNT(*) AS total_sesiones,
       SUM(a.estado = 'Ausente') AS inasistencias_injustificadas,
       ROUND(100 * SUM(a.estado <> 'Ausente') / COUNT(*), 1) AS porcentaje_asistencia
FROM asistencias a
JOIN usuarios u ON u.id_usuario = a.id_aprendiz
JOIN fichas f   ON f.id_ficha = u.id_ficha
GROUP BY a.id_aprendiz, u.nombres, u.apellidos, f.codigo_ficha;

-- Alertas de deserción: 3 o más inasistencias injustificadas (RF-07)
CREATE VIEW v_alertas_desercion AS
SELECT id_aprendiz, aprendiz, codigo_ficha, inasistencias_injustificadas, porcentaje_asistencia
FROM v_porcentaje_asistencia
WHERE inasistencias_injustificadas >= 3;
