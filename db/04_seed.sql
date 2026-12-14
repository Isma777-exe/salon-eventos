BEGIN;

INSERT INTO salon (nombre, capacidad, pct_aviso) VALUES
    ('Salón A', 100, 80),
    ('Salón B', 100, 80),
    ('Salón C', 100, NULL);

-- Ingresos primero: el trigger valida que no se exceda la capacidad
INSERT INTO acceso (salon_id, tipo, cantidad) VALUES
    ((SELECT id FROM salon WHERE nombre = 'Salón A'), 'INGRESO', 100),
    ((SELECT id FROM salon WHERE nombre = 'Salón B'), 'INGRESO',  80),
    ((SELECT id FROM salon WHERE nombre = 'Salón C'), 'INGRESO',  95);

-- Salida de A al final: 100 ingresados - 10 = 90 % de ocupación
INSERT INTO acceso (salon_id, tipo, cantidad) VALUES
    ((SELECT id FROM salon WHERE nombre = 'Salón A'), 'SALIDA', 10);

COMMIT;
