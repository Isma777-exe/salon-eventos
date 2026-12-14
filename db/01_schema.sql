BEGIN;

CREATE TABLE salon (
    id        UUID PRIMARY KEY DEFAULT uuidv7(),
    nombre    TEXT NOT NULL UNIQUE CHECK (btrim(nombre) <> ''),
    capacidad INTEGER NOT NULL CHECK (capacidad > 0),          -- evita división por cero en el %
    -- NULL a propósito: sin umbral => sin alerta (RN-05)
    pct_aviso NUMERIC(5,2) CHECK (pct_aviso > 0 AND pct_aviso <= 100)
);

CREATE TABLE acceso (
    id        UUID PRIMARY KEY DEFAULT uuidv7(),
    salon_id  UUID NOT NULL REFERENCES salon(id),
    tipo      TEXT NOT NULL CHECK (tipo IN ('INGRESO','SALIDA')),
    cantidad  INTEGER NOT NULL CHECK (cantidad > 0),           -- RN-03
    fecha     DATE NOT NULL DEFAULT CURRENT_DATE,              -- el tipo DATE ya rechaza fechas imposibles
    creado_en TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_acceso_salon_fecha ON acceso (salon_id, fecha);

COMMIT;
    