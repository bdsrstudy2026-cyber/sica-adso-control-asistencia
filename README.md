# SICA-ADSO - Sistema de Control de Asistencia de Aprendices

Caso de Estudio 1 - SENA, Centro de Electricidad, Electrónica y Telecomunicaciones (CEET)
Programa Análisis y Desarrollo de Software (ADSO, 228118) - IV Trimestre

**Aprendiz(ces):** Brayan Dario Sierra Ramirez | **Ficha:** 3388486 | **Instructor:** Fabian Orlando Parra Velosa

## Descripción
Base de datos relacional en MySQL para centralizar el control de asistencia de aprendices: programas y fichas, usuarios por rol, sesiones de formación, asistencia diaria, justificaciones de inasistencias y reportes de alertas de deserción.

## Estructura del repositorio
```
Solucion_caso_1-Brayan-Sierra/
├── README.md
├── docs/
│   ├── 01_Especificacion_Requerimientos_SICA-ADSO.docx
│   ├── 02_MER_y_Diccionario_de_Datos.docx
│   ├── MER_modelo_relacional.png / .pdf
│   ├── Enunciado_Caso_Estudio_1.pdf
│   └── mockups/                 (4 prototipos de interfaz en PNG)
├── sql/
│   ├── 01_estructura_ddl.sql
│   ├── 02_datos_y_consultas_dml.sql
│   └── 03_roles_permisos.sql
└── evidencias/
    └── Evidencias_Ejecucion_SQL.docx
```

## Cómo ejecutar
Con MySQL 8.x (o MariaDB 10.5+), en este orden:
```bash
mysql -u root -p < sql/01_estructura_ddl.sql
mysql -u root -p < sql/02_datos_y_consultas_dml.sql
mysql -u root -p < sql/03_roles_permisos.sql
```
En MySQL Workbench: abrir cada archivo y ejecutarlo completo (rayo) en ese orden.

## Modelo de datos (resumen)
Tablas: `roles`, `programas`, `fichas`, `usuarios`, `fichas_instructores`, `competencias`, `sesiones_formacion`, `asistencias`, `novedades_excusa`, `auditoria_asistencias`. Vistas: `v_historial_aprendiz`, `v_porcentaje_asistencia`, `v_alertas_desercion`. Normalizado hasta 3FN.

## Reglas de negocio implementadas
- UNIQUE compuesto (id_sesion, id_aprendiz): sin asistencias duplicadas.
- Trigger: solo se toma asistencia en fichas «En ejecución».
- Trigger: todo cambio de estado exige una observación nueva; queda auditado.
- Sin borrado físico de usuarios con historial (FK RESTRICT y estado Activo/Retirado/Cancelado).

## Seguridad por roles
Usuarios MySQL `sica_admin`, `sica_instructor` y `sica_aprendiz` con privilegios mínimos (solo SELECT / INSERT / UPDATE; ningún DELETE). El aprendiz solo lee vistas.

## Ramas
- `main`: versión estable entregada.
- `feature/sql-asistencia`: desarrollo de scripts SQL.

## Autor
Brayan Dario Sierra Ramirez - SENA CEET - 2026
