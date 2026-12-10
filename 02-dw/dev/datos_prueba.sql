-- Genera datos sinteticos de prueba en wellhub_dw para medir rendimiento (Semana 3).
-- Solo uso local de desarrollo (carpeta dev/, no forma parte del repositorio de entrega).
-- Volumen: 1 000 000 check-ins, 600 000 cobros, 150 000 reservas (2024-01-01 a 2026-11-30).
-- Ejecucion:
--   psql -U postgres -d wellhub_dw -v ON_ERROR_STOP=1 -f 02-dw/dev/datos_prueba.sql

SELECT setseed(0.42);

-- Limpia hechos y filas sinteticas previas preservando los miembros desconocidos (-1) y basura
TRUNCATE TABLE dw.fact_reserva, dw.fact_cobro, dw.fact_checkin;

DELETE FROM dw.dim_actividad WHERE actividad_key > 0;
DELETE FROM dw.dim_sede      WHERE sede_key > 0;
DELETE FROM dw.dim_plan      WHERE plan_key > 0;
DELETE FROM dw.dim_usuario   WHERE usuario_key > 0;
DELETE FROM dw.dim_contrato  WHERE contrato_key > 0;
DELETE FROM dw.dim_empresa   WHERE empresa_key > 0;

-- Reinicia secuencias IDENTITY en 1 para referencias predecibles
SELECT setval(pg_get_serial_sequence('dw.dim_empresa',   'empresa_key'),   1, FALSE);
SELECT setval(pg_get_serial_sequence('dw.dim_contrato',  'contrato_key'),  1, FALSE);
SELECT setval(pg_get_serial_sequence('dw.dim_usuario',   'usuario_key'),   1, FALSE);
SELECT setval(pg_get_serial_sequence('dw.dim_plan',      'plan_key'),      1, FALSE);
SELECT setval(pg_get_serial_sequence('dw.dim_sede',      'sede_key'),      1, FALSE);
SELECT setval(pg_get_serial_sequence('dw.dim_actividad', 'actividad_key'), 1, FALSE);

-- 1. Pobla dw.dim_empresa (200 empresas)
INSERT INTO dw.dim_empresa (
    empresa_id, nombre_comercial, identificacion_fiscal, pais_codigo, pais,
    estado, fecha_alta, rango_tamano, fecha_inicio, fecha_fin, es_actual, version
)
SELECT
    gen_random_uuid(),
    'Empresa Corporativa ' || i,
    LPAD((990000000 + i)::TEXT, 13, '0'),
    p.pais_codigo,
    p.pais,
    CASE WHEN i % 25 = 0 THEN 'SUSPENDIDA' ELSE 'ACTIVA' END,
    DATE '2024-01-01' + ((i * 3) % 365),
    (ARRAY['Hasta 50', '51 a 150', '151 a 300', 'Más de 300'])[1 + (i % 4)],
    DATE '2024-01-01',
    DATE '9999-12-31',
    TRUE,
    1
FROM generate_series(1, 200) AS gs(i)
CROSS JOIN LATERAL (
    SELECT * FROM (VALUES
        ('EC', 'Ecuador'),
        ('EC', 'Ecuador'),
        ('EC', 'Ecuador'),
        ('PE', 'Perú'),
        ('CO', 'Colombia'),
        ('MX', 'México'),
        ('BR', 'Brasil')
    ) AS paises(pais_codigo, pais)
    OFFSET (i % 7) LIMIT 1
) AS p;

-- 2. Pobla dw.dim_contrato (210 contratos)
INSERT INTO dw.dim_contrato (
    contrato_id, modalidad_facturacion, porcentaje_subsidio, rango_subsidio,
    estado, fecha_inicio, fecha_fin
)
SELECT
    gen_random_uuid(),
    m.modalidad,
    m.pct,
    CASE
        WHEN m.pct = 0   THEN '0 %'
        WHEN m.pct <= 25 THEN '1 a 25 %'
        WHEN m.pct <= 50 THEN '26 a 50 %'
        WHEN m.pct <= 75 THEN '51 a 75 %'
        ELSE '76 a 100 %'
    END,
    CASE WHEN i % 20 = 0 THEN 'FINALIZADO' ELSE 'ACTIVO' END,
    DATE '2024-01-01' + ((i * 2) % 300),
    NULL
FROM generate_series(1, 210) AS gs(i)
CROSS JOIN LATERAL (
    SELECT * FROM (VALUES
        ('COPAGO',           0.00::NUMERIC(5,2)),
        ('SUBSIDIO',        25.00::NUMERIC(5,2)),
        ('SUBSIDIO',        50.00::NUMERIC(5,2)),
        ('SUBSIDIO',        75.00::NUMERIC(5,2)),
        ('PAGO_CORPORATIVO', 100.00::NUMERIC(5,2))
    ) AS mods(modalidad, pct)
    OFFSET (i % 5) LIMIT 1
) AS m;

-- 3. Pobla dw.dim_usuario (30 000 usuarios sin PII)
INSERT INTO dw.dim_usuario (
    usuario_id, tipo_usuario, pais_registro, estado_elegibilidad,
    fecha_alta, cohorte_alta, fecha_inicio, fecha_fin, es_actual, version
)
SELECT
    gen_random_uuid(),
    CASE WHEN i % 6 = 0 THEN 'FAMILIAR' ELSE 'EMPLEADO' END,
    (ARRAY['EC', 'EC', 'EC', 'PE', 'CO', 'MX', 'BR'])[1 + (i % 7)],
    CASE WHEN i % 30 = 0 THEN 'SUSPENDIDO' ELSE 'ELEGIBLE' END,
    f_alta,
    TO_CHAR(f_alta, 'YYYY-MM'),
    DATE '2024-01-01',
    DATE '9999-12-31',
    TRUE,
    1
FROM (
    SELECT
        i,
        DATE '2024-01-01' + ((i * 7) % 1000) AS f_alta
    FROM generate_series(1, 30000) AS gs(i)
) AS u;

-- 4. Pobla dw.dim_plan (5 planes)
INSERT INTO dw.dim_plan (
    plan_id, codigo, nombre, nivel, precio_base, periodicidad,
    estado, fecha_inicio, fecha_fin, es_actual, version
)
VALUES
    (gen_random_uuid(), 'STARTER', 'Starter', 1,  19.99, 'MENSUAL', 'ACTIVO', DATE '2024-01-01', DATE '9999-12-31', TRUE, 1),
    (gen_random_uuid(), 'BASIC',   'Basic',   2,  34.99, 'MENSUAL', 'ACTIVO', DATE '2024-01-01', DATE '9999-12-31', TRUE, 1),
    (gen_random_uuid(), 'SILVER',  'Silver',  3,  59.99, 'MENSUAL', 'ACTIVO', DATE '2024-01-01', DATE '9999-12-31', TRUE, 1),
    (gen_random_uuid(), 'GOLD',    'Gold',    4,  99.99, 'MENSUAL', 'ACTIVO', DATE '2024-01-01', DATE '9999-12-31', TRUE, 1),
    (gen_random_uuid(), 'DIAMOND', 'Diamond', 5, 169.99, 'MENSUAL', 'ACTIVO', DATE '2024-01-01', DATE '9999-12-31', TRUE, 1);

-- 5. Pobla dw.dim_sede (1 200 sedes con 400 partners aplanados)
WITH partners AS (
    SELECT
        p AS partner_num,
        gen_random_uuid() AS partner_id,
        'Partner Fit ' || p AS nombre_partner,
        (ARRAY['GIMNASIO', 'GIMNASIO', 'ESTUDIO', 'APP', 'ENTRENADOR', 'OTRO'])[1 + (p % 6)] AS tipo_partner
    FROM generate_series(1, 400) AS gs(p)
),
ubicaciones AS (
    SELECT * FROM (VALUES
        (0, 'Guayaquil', 'Guayas',       'EC', 'Ecuador',  'Costa',    'America/Guayaquil'),
        (1, 'Quito',     'Pichincha',    'EC', 'Ecuador',  'Sierra',   'America/Guayaquil'),
        (2, 'Cuenca',    'Azuay',        'EC', 'Ecuador',  'Austro',   'America/Guayaquil'),
        (3, 'Manta',     'Manabí',       'EC', 'Ecuador',  'Costa',    'America/Guayaquil'),
        (4, 'Lima',      'Lima',         'PE', 'Perú',     'Perú',     'America/Lima'),
        (5, 'Bogotá',    'Cundinamarca', 'CO', 'Colombia', 'Colombia', 'America/Bogota'),
        (6, 'Medellín',  'Antioquia',    'CO', 'Colombia', 'Colombia', 'America/Bogota'),
        (7, 'CDMX',      'CDMX',         'MX', 'México',   'México',   'America/Mexico_City'),
        (8, 'São Paulo', 'São Paulo',    'BR', 'Brasil',   'Brasil',   'America/Sao_Paulo')
    ) AS u(idx, ciudad, provincia, pais_codigo, pais, region, zona_horaria)
)
INSERT INTO dw.dim_sede (
    sede_id, nombre_sede, ciudad, provincia, pais_codigo, pais, region,
    zona_horaria, radio_checkin_m, estado, partner_id, nombre_partner,
    tipo_partner, fecha_inicio, fecha_fin, es_actual, version
)
SELECT
    gen_random_uuid(),
    'Sede ' || u.ciudad || ' #' || s,
    u.ciudad,
    u.provincia,
    u.pais_codigo,
    u.pais,
    u.region,
    u.zona_horaria,
    150,
    CASE WHEN s % 40 = 0 THEN 'CERRADA' ELSE 'ACTIVA' END,
    p.partner_id,
    p.nombre_partner,
    p.tipo_partner,
    DATE '2024-01-01',
    DATE '9999-12-31',
    TRUE,
    1
FROM generate_series(1, 1200) AS gs(s)
JOIN partners p ON p.partner_num = 1 + ((s - 1) % 400)
JOIN ubicaciones u ON u.idx = (s % 9);

-- 6. Pobla dw.dim_actividad (20 tipos de actividad en las 5 categorias fijas)
INSERT INTO dw.dim_actividad (nombre_actividad, categoria)
VALUES
    ('Spinning',          'Cardio'),
    ('Running indoor',    'Cardio'),
    ('HIIT',              'Cardio'),
    ('Zumba',             'Cardio'),
    ('CrossFit',          'Fuerza'),
    ('Funcional',         'Fuerza'),
    ('Musculación',       'Fuerza'),
    ('Calistenia',        'Fuerza'),
    ('Yoga',              'Mente y cuerpo'),
    ('Pilates',           'Mente y cuerpo'),
    ('Stretching',        'Mente y cuerpo'),
    ('Meditación guiada', 'Mente y cuerpo'),
    ('Boxeo',             'Combate'),
    ('Kickboxing',        'Combate'),
    ('Muay Thai',         'Combate'),
    ('Jiu-Jitsu',         'Combate'),
    ('Natación libre',    'Acuático'),
    ('Acuaeróbicos',      'Acuático'),
    ('Hidrogimnasia',     'Acuático'),
    ('Entrenamiento nado','Acuático');

-- 7. Pobla dw.fact_checkin (1 000 000 de filas ordenadas por fecha: 2024-01-01 a 2026-11-30)
INSERT INTO dw.fact_checkin (
    tiempo_key, usuario_key, empresa_key, contrato_key, plan_key, sede_key,
    estado_checkin_key, checkin_id, hora, cantidad, es_aprobado,
    distancia_sede_m, minutos_confirmacion, tarifa_aplicada_usd, importe_partner_usd
)
SELECT
    TO_CHAR(DATE '2024-01-01' + ((((i - 1)::BIGINT * 1065) / 1000000)::INTEGER), 'YYYYMMDD')::INTEGER AS tiempo_key,
    1 + floor(random() * 30000)::INTEGER                                           AS usuario_key,
    1 + floor(random() * 200)::INTEGER                                             AS empresa_key,
    1 + floor(random() * 210)::INTEGER                                             AS contrato_key,
    1 + floor(random() * 5)::INTEGER                                               AS plan_key,
    1 + floor(random() * 1200)::INTEGER                                            AS sede_key,
    1 + floor(random() * 40)::INTEGER                                              AS estado_checkin_key,
    gen_random_uuid()                                                              AS checkin_id,
    (6 + floor(random() * 16))::SMALLINT                                           AS hora,
    1::SMALLINT                                                                    AS cantidad,
    aprobado                                                                       AS es_aprobado,
    floor(random() * 140)::INTEGER                                                 AS distancia_sede_m,
    ROUND((random() * 12)::NUMERIC, 2)                                             AS minutos_confirmacion,
    tarifa                                                                         AS tarifa_aplicada_usd,
    CASE WHEN aprobado = 1 THEN tarifa ELSE 0::NUMERIC(12,4) END                   AS importe_partner_usd
FROM (
    SELECT
        i,
        CASE WHEN random() < 0.88 THEN 1::SMALLINT ELSE 0::SMALLINT END            AS aprobado,
        ROUND((3.5 + random() * 11.5)::NUMERIC, 4)                                 AS tarifa
    FROM generate_series(1, 1000000) AS gs(i)
) AS c;

-- 8. Pobla dw.fact_cobro (600 000 cobros ordenados por fecha)
INSERT INTO dw.fact_cobro (
    tiempo_key, usuario_key, empresa_key, contrato_key, plan_key,
    pago_usuario_id, estado_cobro, es_aprobado,
    importe_usuario_usd, subsidio_empresa_usd, ingreso_total_usd
)
SELECT
    tiempo_key,
    usuario_key,
    empresa_key,
    contrato_key,
    plan_key,
    pago_usuario_id,
    estado_cobro,
    es_aprobado,
    imp_u,
    sub_e,
    (imp_u + sub_e)::NUMERIC(12,2) AS ingreso_total_usd
FROM (
    SELECT
        TO_CHAR(DATE '2024-01-01' + ((((i - 1)::BIGINT * 1065) / 600000)::INTEGER), 'YYYYMMDD')::INTEGER AS tiempo_key,
        1 + floor(random() * 30000)::INTEGER                                          AS usuario_key,
        1 + floor(random() * 200)::INTEGER                                            AS empresa_key,
        1 + floor(random() * 210)::INTEGER                                            AS contrato_key,
        1 + floor(random() * 5)::INTEGER                                              AS plan_key,
        gen_random_uuid()                                                             AS pago_usuario_id,
        CASE WHEN r < 0.92 THEN 'APROBADO' ELSE 'RECHAZADO' END                       AS estado_cobro,
        CASE WHEN r < 0.92 THEN 1::SMALLINT ELSE 0::SMALLINT END                      AS es_aprobado,
        CASE WHEN r < 0.92 THEN ROUND((15 + random() * 80)::NUMERIC, 2) ELSE 0.00 END AS imp_u,
        CASE WHEN r < 0.92 THEN ROUND((5 + random() * 40)::NUMERIC, 2)  ELSE 0.00 END AS sub_e
    FROM (
        SELECT i, random() AS r
        FROM generate_series(1, 600000) AS gs(i)
    ) AS raw_c
) AS c;

-- 9. Pobla dw.fact_reserva (150 000 reservas ordenadas por fecha)
INSERT INTO dw.fact_reserva (
    tiempo_key, usuario_key, empresa_key, sede_key, actividad_key,
    estado_reserva_key, reserva_id, actividad_id, hora_clase,
    cantidad, es_cancelada, es_utilizada, horas_anticipacion, capacidad_clase
)
SELECT
    TO_CHAR(DATE '2024-01-01' + ((((i - 1)::BIGINT * 1065) / 150000)::INTEGER), 'YYYYMMDD')::INTEGER AS tiempo_key,
    1 + floor(random() * 30000)::INTEGER                                          AS usuario_key,
    1 + floor(random() * 200)::INTEGER                                            AS empresa_key,
    1 + floor(random() * 1200)::INTEGER                                           AS sede_key,
    1 + floor(random() * 20)::INTEGER                                             AS actividad_key,
    1 + floor(random() * 12)::INTEGER                                             AS estado_reserva_key,
    gen_random_uuid()                                                             AS reserva_id,
    gen_random_uuid()                                                             AS actividad_id,
    (6 + floor(random() * 16))::SMALLINT                                          AS hora_clase,
    1::SMALLINT                                                                   AS cantidad,
    CASE WHEN r < 0.18 THEN 1::SMALLINT ELSE 0::SMALLINT END                      AS es_cancelada,
    CASE WHEN r >= 0.18 AND r < 0.85 THEN 1::SMALLINT ELSE 0::SMALLINT END        AS es_utilizada,
    ROUND((1 + random() * 48)::NUMERIC, 2)                                        AS horas_anticipacion,
    (12 + floor(random() * 28))::INTEGER                                          AS capacidad_clase
FROM (
    SELECT i, random() AS r
    FROM generate_series(1, 150000) AS gs(i)
) AS res;

-- Actualiza estadisticas del optimizador basado en costos antes de las mediciones
ANALYZE dw.dim_tiempo;
ANALYZE dw.dim_empresa;
ANALYZE dw.dim_contrato;
ANALYZE dw.dim_usuario;
ANALYZE dw.dim_plan;
ANALYZE dw.dim_sede;
ANALYZE dw.dim_actividad;
ANALYZE dw.dim_estado_checkin;
ANALYZE dw.dim_estado_reserva;
ANALYZE dw.fact_checkin;
ANALYZE dw.fact_cobro;
ANALYZE dw.fact_reserva;

-- Resumen de filas cargadas
SELECT 'fact_checkin' AS tabla, COUNT(*) AS filas FROM dw.fact_checkin
UNION ALL
SELECT 'fact_cobro',   COUNT(*) FROM dw.fact_cobro
UNION ALL
SELECT 'fact_reserva', COUNT(*) FROM dw.fact_reserva;
