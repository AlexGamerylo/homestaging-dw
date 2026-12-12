-- Ejecutar en un DW de desarrollo vacío con el calendario de Allan.
BEGIN;
INSERT INTO staging.stg_sede (sede_id, zona_horaria)
VALUES ('00000000-0000-0000-0000-000000000001','America/Guayaquil');
INSERT INTO staging.stg_usuario (usuario_id)
VALUES ('00000000-0000-0000-0000-000000000002');
INSERT INTO staging.stg_suscripcion (suscripcion_id, usuario_id, plan_id)
VALUES ('00000000-0000-0000-0000-000000000003','00000000-0000-0000-0000-000000000002','00000000-0000-0000-0000-000000000004');
INSERT INTO staging.stg_plan_sede (plan_id,sede_id,vigente_desde,tarifa_checkin,moneda)
SELECT plan_id,sede_id,'2025-01-01','10','USD' FROM staging.stg_suscripcion CROSS JOIN staging.stg_sede;
INSERT INTO staging.stg_checkin (checkin_id,suscripcion_id,sede_id,fecha_hora,estado)
SELECT '00000000-0000-0000-0000-000000000005',suscripcion_id,sede_id,'2026-02-01 04:30+00','APROBADO'
FROM staging.stg_suscripcion CROSS JOIN staging.stg_sede;

DO $$
DECLARE
    dia DATE;
    clave INT;
    filas BIGINT;
BEGIN
    FOREACH dia IN ARRAY ARRAY[DATE '2026-01-31', DATE '2026-02-01', DATE '2026-02-02', DATE '2028-01-01', DATE '2026-03-01'] LOOP
        UPDATE staging.stg_checkin SET fecha_hora = (dia + TIME '23:30') AT TIME ZONE 'America/Guayaquil';
        clave := CASE WHEN dia >= DATE '2028-01-01' THEN -1 ELSE TO_CHAR(dia,'YYYYMMDD')::INT END;
        filas := etl.cargar_fact_checkin();
        IF filas <> 1 OR etl.cargar_fact_checkin() <> 0 THEN
            RAISE EXCEPTION 'Carga no idempotente para %', dia;
        END IF;
        IF (SELECT COUNT(*) FROM dw.fact_checkin) <> 1 OR NOT EXISTS (
            SELECT FROM dw.fact_checkin WHERE tiempo_key = clave AND importe_partner_usd = 10
        ) THEN RAISE EXCEPTION 'Fecha, importe o grano incorrecto para %', dia;
        END IF;
        RAISE NOTICE 'Clave %, una fila, recarga sin cambios', clave;
    END LOOP;

    UPDATE staging.stg_checkin SET fecha_hora = '2026-04-02 12:00+00';
    UPDATE staging.stg_plan_sede SET tarifa_checkin = '-1';
    BEGIN
        PERFORM etl.cargar_fact_checkin();
        RAISE EXCEPTION 'Se aceptó una tarifa negativa';
    EXCEPTION WHEN check_violation THEN NULL;
    END;
    IF NOT EXISTS (SELECT FROM dw.fact_checkin WHERE tiempo_key = 20260301) THEN
        RAISE EXCEPTION 'Se perdió la fila original tras el fallo';
    END IF;
END $$;
ROLLBACK;
