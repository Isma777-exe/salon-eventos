BEGIN;

CREATE OR REPLACE FUNCTION fn_validar_acceso() RETURNS trigger AS $$
DECLARE
    v_capacidad integer;
    v_ocupacion integer;
BEGIN
    -- Bloquea el salón para serializar accesos concurrentes del mismo salón
    SELECT capacidad INTO v_capacidad
    FROM salon
    WHERE id = NEW.salon_id
    FOR UPDATE;

    SELECT COALESCE(SUM(CASE WHEN tipo = 'INGRESO' THEN cantidad ELSE -cantidad END), 0)
    INTO v_ocupacion
    FROM acceso
    WHERE salon_id = NEW.salon_id;

    IF NEW.tipo = 'INGRESO' AND v_ocupacion + NEW.cantidad > v_capacidad THEN
        RAISE EXCEPTION 'Aforo excedido en el salón %: ocupación %, ingreso %, capacidad %',
            NEW.salon_id, v_ocupacion, NEW.cantidad, v_capacidad
            USING ERRCODE = '23514';
    ELSIF NEW.tipo = 'SALIDA' AND NEW.cantidad > v_ocupacion THEN
        RAISE EXCEPTION 'Salida inválida en el salón %: ocupación %, salida %',
            NEW.salon_id, v_ocupacion, NEW.cantidad
            USING ERRCODE = '23514';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validar_acceso
BEFORE INSERT ON acceso
FOR EACH ROW
EXECUTE FUNCTION fn_validar_acceso();

COMMIT;
