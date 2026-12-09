-- Prueba aislada de S1-S7. Usar únicamente en el DW de desarrollo.
BEGIN;

INSERT INTO staging.stg_ubicaciones (alias, ciudad, provincia, pais_codigo, pais, region)
VALUES ('alias prueba s1', 'Guayaquil', 'Guayas', 'EC', 'Ecuador', 'Costa');
INSERT INTO staging.stg_actividades_catalogo (alias, actividad, categoria)
VALUES ('alias prueba s2', 'Spinning', 'Cardio');
INSERT INTO staging.stg_sede
    (sede_id, nombre, ciudad, pais_codigo, zona_horaria, estado)
VALUES ('ffffffff-ffff-ffff-ffff-fffffffffff1', '  iron   fit 12  ', 'alias prueba s1',
        'ec', 'America/Guayaquil', 'ACTIVA');
INSERT INTO staging.stg_actividad (actividad_id, sede_id, nombre, inicio, capacidad)
VALUES ('ffffffff-ffff-ffff-ffff-fffffffffff2', 'ffffffff-ffff-ffff-ffff-fffffffffff1',
        'alias prueba s2', '2025-10-02 04:30:00+00', '20');
INSERT INTO staging.stg_empresa (empresa_id, identificacion_fiscal, pais_codigo, fecha_alta)
VALUES ('ffffffff-ffff-ffff-ffff-fffffffffff3', '990-01', 'EC', '2024-01-01 00:00+00'),
       ('ffffffff-ffff-ffff-ffff-fffffffffff4', '99001', 'ec', '2025-01-01 00:00+00');
INSERT INTO staging.stg_suscripcion (suscripcion_id, plan_id)
VALUES ('ffffffff-ffff-ffff-ffff-fffffffffff5', 'ffffffff-ffff-ffff-ffff-fffffffffff6');
INSERT INTO staging.stg_plan_sede (plan_id, sede_id, vigente_desde, vigente_hasta, tarifa_checkin, moneda)
VALUES ('ffffffff-ffff-ffff-ffff-fffffffffff6', 'ffffffff-ffff-ffff-ffff-fffffffffff1',
        '2025-10-01', '2025-10-01', '10', 'ZZT');
INSERT INTO staging.stg_tipos_cambio (anio_mes, moneda, usd_por_unidad)
VALUES ('2025-10', 'ZZT', '0.5');
INSERT INTO staging.stg_checkin
    (checkin_id, suscripcion_id, sede_id, fecha_hora, estado, clave_idempotencia)
VALUES ('ffffffff-ffff-ffff-ffff-fffffffffff7', 'ffffffff-ffff-ffff-ffff-fffffffffff5',
        'ffffffff-ffff-ffff-ffff-fffffffffff1', '2025-10-02 04:30:00+00', 'APROBADO', 'prueba-s6-1'),
       ('ffffffff-ffff-ffff-ffff-fffffffffff8', 'ffffffff-ffff-ffff-ffff-fffffffffff5',
        'ffffffff-ffff-ffff-ffff-fffffffffff1', '2025-10-02 04:31:59+00', 'APROBADO', 'prueba-s6-2'),
       ('ffffffff-ffff-ffff-ffff-fffffffffff9', 'ffffffff-ffff-ffff-ffff-fffffffffff5',
        'ffffffff-ffff-ffff-ffff-fffffffffff1', '2025-10-02 04:33:59+00', 'APROBADO', 'prueba-s6-3');

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM staging.v_sede
        WHERE sede_id = 'ffffffff-ffff-ffff-ffff-fffffffffff1'
            AND ciudad = 'Guayaquil' AND nombre_sede = 'Iron Fit 12' AND pais_codigo = 'EC'
    ) THEN RAISE EXCEPTION 'Fallaron S1, S3 o S4'; END IF;
    IF NOT EXISTS (
        SELECT 1 FROM staging.v_actividad
        WHERE actividad_id = 'ffffffff-ffff-ffff-ffff-fffffffffff2'
            AND nombre_actividad = 'Spinning' AND inicio_local = '2025-10-01 23:30:00'
    ) THEN RAISE EXCEPTION 'Falló S2 o la hora local de la clase'; END IF;
    IF NOT EXISTS (
        SELECT 1 FROM staging.v_empresa_mapa
        WHERE empresa_id = 'ffffffff-ffff-ffff-ffff-fffffffffff4'
            AND empresa_canonica = 'ffffffff-ffff-ffff-ffff-fffffffffff3'
    ) THEN RAISE EXCEPTION 'Falló S5'; END IF;
    IF (SELECT COUNT(*) FROM staging.v_checkin_clasificado
        WHERE clave_idempotencia LIKE 'prueba-s6-%' AND es_reintento) <> 1
    THEN RAISE EXCEPTION 'Falló S6'; END IF;
    IF NOT EXISTS (
        SELECT 1 FROM staging.v_checkin
        WHERE checkin_id = 'ffffffff-ffff-ffff-ffff-fffffffffff7'
            AND fecha_local = '2025-10-01' AND hora = 23 AND tarifa_aplicada_usd = 5
    ) THEN RAISE EXCEPTION 'Falló S7, la fecha local o la vigencia de la tarifa'; END IF;
END
$$;

ROLLBACK;
