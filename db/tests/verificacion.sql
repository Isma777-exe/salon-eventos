-- Verificación manual del esquema, vistas y trigger de control de aforo.
-- Ejecutar después de que PostgreSQL haya procesado 01..04, por ejemplo:
--   psql -h 127.0.0.1 -U <usuario> -d <base> -f tests/verificacion.sql
-- Cada consulta muestra el resultado real; el esperado está comentado.

-- 1. Ocupación derivada (H4)
-- Esperado: A 100/10/90/90.00/10 · B 80/0/80/80.00/20 · C 95/0/95/95.00/5
SELECT nombre, ingresos, salidas, ocupacion, pct, cupo
FROM v_ocupacion
ORDER BY nombre;

-- 2. Alertas con brecha (H6)
-- Esperado: solo Salón A, pct 90.00, pct_aviso 80.00, brecha 10.00
SELECT nombre, pct, pct_aviso, brecha
FROM v_alerta_aforo;

-- 3. Panel ordenado por brecha descendente (H7)
-- Esperado: una sola fila (Salón A, brecha 10.00)
SELECT nombre, brecha
FROM v_panel_aforo;

-- 4. Resumen de la pregunta base (H8)
-- Esperado: salones_en_alerta = 1 · brecha_total = 10.00
SELECT salones_en_alerta, brecha_total
FROM v_resumen_aforo;

-- 5. Trigger: ingreso que excede la capacidad -> debe fallar con ERROR 23514
BEGIN;
INSERT INTO acceso (salon_id, tipo, cantidad)
VALUES ((SELECT id FROM salon WHERE nombre = 'Salón B'), 'INGRESO', 21);
ROLLBACK;

-- 6. Trigger: salida mayor que la ocupación -> debe fallar con ERROR 23514
BEGIN;
INSERT INTO acceso (salon_id, tipo, cantidad)
VALUES ((SELECT id FROM salon WHERE nombre = 'Salón A'), 'SALIDA', 91);
ROLLBACK;

-- 7. Trigger: operación válida en el límite exacto -> se registra y se revierte
BEGIN;
INSERT INTO acceso (salon_id, tipo, cantidad)
VALUES ((SELECT id FROM salon WHERE nombre = 'Salón B'), 'INGRESO', 20);
-- Esperado: Salón B ocupación 100, pct 100.00, cupo 0
SELECT nombre, ocupacion, pct, cupo
FROM v_ocupacion
WHERE nombre = 'Salón B';
ROLLBACK;

-- 8. Salón sin accesos -> ceros y cupo igual a la capacidad (H4)
BEGIN;
INSERT INTO salon (nombre, capacidad, pct_aviso) VALUES ('Salón D', 50, 80);
-- Esperado: ingresos 0, salidas 0, ocupacion 0, pct 0.00, cupo 50
SELECT nombre, ingresos, salidas, ocupacion, pct, cupo
FROM v_ocupacion
WHERE nombre = 'Salón D';
ROLLBACK;
