-- =====================================================================
-- SOS Patitas — Migración 02 (se ejecuta DESPUÉS de la migración 01)
-- Grupo 159 — Guardia / Ortellado
-- =====================================================================
-- Amplía el motivo de rechazo / de moderación de 255 a 350 caracteres,
-- que es el límite que valida la API y que muestra el panel.
-- Solo AMPLÍA el tamaño de dos columnas: no pierde ni modifica datos.
-- Se puede ejecutar más de una vez sin problema.
-- =====================================================================

ALTER TABLE caso                 MODIFY motivo_rechazo VARCHAR(350) NULL;
ALTER TABLE historial_moderacion MODIFY motivo         VARCHAR(350) NULL;
