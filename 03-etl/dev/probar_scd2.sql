-- Prueba de recarga y de cambio del precio en una fecha posterior.
BEGIN;
CREATE TEMP TABLE prueba_plan AS
SELECT plan_key, plan_id, precio_base, version FROM dw.dim_plan
WHERE es_actual ORDER BY plan_key LIMIT 1;
UPDATE staging.stg_plan SET precio_base = (precio_base::numeric + 5)::text
WHERE plan_id::uuid = (SELECT plan_id FROM prueba_plan);
SELECT etl.cargar_dimensiones(DATE '2026-12-01');
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM prueba_plan p JOIN dw.dim_plan d USING (plan_key)
        WHERE d.precio_base = p.precio_base AND d.fecha_fin = DATE '2026-11-30'
            AND NOT d.es_actual)
        OR NOT EXISTS (SELECT 1 FROM prueba_plan p JOIN dw.dim_plan d USING (plan_id)
        WHERE d.es_actual AND d.fecha_inicio = DATE '2026-12-01'
            AND d.version = p.version+1 AND d.precio_base = p.precio_base+5)
    THEN RAISE EXCEPTION 'No se conservaron las dos versiones esperadas del plan'; END IF;
END
$$;
ROLLBACK;
