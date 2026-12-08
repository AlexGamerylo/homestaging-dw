# Instrucciones · Allan Becerra

**Rol:** responsable del diseño dimensional (Fase 1) y de la implementación física del Data Warehouse (Fase 2).
**Rama:** `allan-becerra`

## 1. Tu parte en el proyecto

Tú construyes el corazón del proyecto: la base `wellhub_dw`. Validas el diseño que propone el
contrato (constelación de hechos con dimensiones compartidas), lo justificas con la teoría y
lo implementas con claves foráneas, índices, roles y pruebas de rendimiento. Bryan llena tus
tablas y Jeremy las consulta, así que tus nombres de tablas y columnas son los del contrato.

Ya conoces `wellhub` del Parcial 1. Ahora la miras al revés: el OLTP se normalizó para no
repetir datos y registrar cada check-in rápido; el DW se desnormaliza para responder rápido
preguntas sobre millones de check-ins. En el Parcial 1 ya probamos resúmenes y particiones por
mes para la liquidación: el DW lleva esa idea hasta el final.

## 2. Tus carpetas

- `02-dw/` (todo)
- `05-documentacion/secciones/03_04_dw_Becerra.docx`
- `05-documentacion/capturas/allan/`
- `equipo/allan-becerra/bitacora.md`

## 3. Lo que entregas

- [ ] `02-dw/modelo/` diagrama de la constelación (imagen + archivo editable) y `justificacion.md`
- [ ] `02-dw/sql/01_crear_base_y_esquemas.sql` (base `wellhub_dw`, esquemas `staging`, `dw`, `etl`, `bi`)
- [ ] `02-dw/sql/02_dim_tiempo.sql` (tabla + función que la llena de 2024 a 2027)
- [ ] `02-dw/sql/03_dimensiones.sql` (resto de dimensiones con columnas SCD 2 donde corresponde)
- [ ] `02-dw/sql/04_hechos.sql` (los tres hechos con sus FK)
- [ ] `02-dw/sql/05_miembros_desconocidos.sql` (filas `-1` y las combinaciones de las dos dimensiones basura)
- [ ] `02-dw/sql/06_roles_y_permisos.sql`
- [ ] `02-dw/sql/07_indices.sql`
- [ ] `02-dw/sql/08_pruebas_rendimiento.sql` + `02-dw/evidencias/` (planes antes/después)
- [ ] `02-dw/sql/09_particionado.sql` (`fact_checkin` particionado por mes)
- [ ] `02-dw/plan_de_respaldo.md`
- [ ] Sección del documento: diseño dimensional e implementación física
- [ ] Tu bitácora final

## 4. Entregas para el equipo

| Fecha | Qué | Para quién |
|---|---|---|
| 13 dic | Imagen del diagrama del modelo | Todos |
| 18 dic | Scripts 01 a 06 (DW creado, vacío, con roles) | Bryan y Jeremy |
| 27 dic | Índices, partición y evidencias de rendimiento | Jeremy (para sus consultas) |

## 5. Paso a paso

### Semana 1 · Diseño dimensional

1. **Repaso.** Con la IA, repasa `docs/referencias-curso/BD2_02_Data_Warehouse.md` y el
   ejemplo de CentroMedico (`docs/referencias-curso/centromedico/`).
   *Aprendes:* hecho, medida, dimensión, grano y jerarquía, con nuestro negocio.
2. **Validar el contrato.** Revisa la sección 3 del contrato contra las tablas del OLTP
   (`01-oltp/referencia/resumen_modelo_wellhub.md`): ¿de dónde sale cada columna? Haz una tabla
   "columna del DW → tabla.columna del OLTP o regla". Fíjate en las que salen de cruzar varias
   tablas (`empresa_key` de un check-in sale de `checkin → suscripcion → usuario → empresa`;
   `tarifa_aplicada_usd`, de `plan_sede` con la fecha y del tipo de cambio). Si encuentras un
   error o algo que falte, abre un issue con la etiqueta `contrato`.
3. **Definir el grano** de cada hecho en una frase y explicar por qué ese y no otro (por
   ejemplo, por qué `fact_checkin` es por visita y no un resumen diario por sede, y por qué
   las clases son una dimensión de **tipos** de actividad y no de cada clase programada).
4. **Estrella vs. copo de nieve.** Justifica por qué aplanamos las jerarquías (el partner y
   la ciudad → provincia → país → región dentro de `dim_sede`) y no las separamos en tablas.
   *Aprendes:* desnormalización (BD II) aplicada a propósito.
5. **Historial (SCD).** Justifica qué atributos guardan historia (tipo 2) y cuáles se
   sobrescriben (tipo 1). Pregunta guía: si una empresa se suspende hoy, ¿sus check-ins del año
   pasado deben verse como de una empresa suspendida?
6. **Privacidad.** Explica por qué el DW no guarda nombres ni correos (viene de la sección de
   seguridad del Parcial 1) y por qué eso no le quita nada al análisis.
7. **Diagrama** en draw.io o dbdiagram.io. Exporta la imagen en blanco y negro o en tonos
   sobrios (va en un documento APA). Pull request.

### Semana 2 · Implementación física

8. **Scripts 01 a 05.** Que corran de cero, en orden, sin errores, y que se puedan volver a
   ejecutar (`DROP ... IF EXISTS` al inicio).
   - Claves subrogadas con `GENERATED ALWAYS AS IDENTITY` (excepto `tiempo_key`, que es `AAAAMMDD`).
   - `UNIQUE` en la clave de negocio de las dimensiones tipo 1 y en (clave de negocio,
     `fecha_inicio`) en las de tipo 2.
   - `UNIQUE` en la dimensión degenerada de cada hecho (`checkin_id`, `pago_usuario_id`,
     `reserva_id`).
   - `FOREIGN KEY` de cada clave del hecho a su dimensión.
   *Aprendes:* integridad referencial en un DW y por qué existe el miembro desconocido.
9. **`dim_tiempo`** con una función en PL/pgSQL y `generate_series`. Nombres de días y meses
   en español (no dependas del idioma del servidor). Prueba un roll-up: check-ins por mes →
   trimestre → año.
10. **Roles (`06`)**: `rol_etl_escritura_dw`, `rol_app_lectura`, usuarios `etl_pentaho` y
    `app_dashboard`. Prueba que `app_dashboard` no pueda borrar nada.
    *Aprendes:* autorización y mínimo privilegio (seguridad, BD II), igual que en el Parcial 1.
11. **Pull request** con los scripts 01 a 06 (avisa a Bryan y Jeremy).

### Semana 3 · Rendimiento

12. **Medir sin índices.** Cuando el DW tenga datos (con el ETL de Bryan o con datos de prueba
    tuyos), escribe en `08_pruebas_rendimiento.sql` cinco consultas típicas del dashboard
    (check-ins por mes, top empresas, pagos a partners por ciudad, ocupación de clases,
    ingresos por plan) y guarda su `EXPLAIN (ANALYZE, BUFFERS)`.
13. **Índices (`07`)**: B-tree en cada clave foránea de los hechos (PostgreSQL no las indexa
    solo), uno compuesto por fecha + dimensión más consultada y, si aplica, BRIN en
    `tiempo_key` de `fact_checkin` (un millón de filas que llegan en orden de fecha). Cada
    índice con un comentario de para qué consulta existe.
14. **Medir con índices** y guarda los planes en `02-dw/evidencias/` (antes/después, con
    tiempos). `ANALYZE` las tablas antes de medir.
    *Aprendes:* tuning, optimizador, Seq Scan vs Index Scan (BD II).
15. **Partición (`09`)**: `fact_checkin` con `PARTITION BY RANGE (tiempo_key)` por mes y un
    `EXPLAIN` que muestre *partition pruning* al filtrar un mes. Compáralo con lo que hicimos
    con `checkin` en el Parcial 1. Es fragmentación horizontal primaria (BD distribuidas).
    Ojo: en una tabla particionada el `UNIQUE` tiene que incluir la clave de partición
    (`UNIQUE (checkin_id, tiempo_key)`); avísale a Bryan si eso cambia su carga.
16. **Plan de respaldo** del DW: qué se respalda, cada cuánto y cómo (`pg_dump`), según que el
    DW se recarga desde el OLTP (compáralo con el plan de respaldos del OLTP del Parcial 1).

### Semana 4 · Documento

17. Tu sección: justificación del modelo, del grano, de las dimensiones y jerarquías, la
    implementación física y la tabla de índices con sus tiempos.
18. Tu bitácora final.

## 6. Avanzar sin esperar a nadie

Para medir rendimiento necesitas datos en el DW. Si el ETL de Bryan todavía no está, crea en
`02-dw/dev/datos_prueba.sql` un script que llene las dimensiones y los hechos con
`generate_series` y valores aleatorios (un millón de filas en `fact_checkin`). Sirve igual
para comparar planes de ejecución. Cuando llegue el ETL, repites la medición con datos reales.

## 7. Capturas que vas a necesitar

- Diagrama del modelo.
- Consulta de roll-up sobre `dim_tiempo`.
- Lista de FK y de índices (consulta a `pg_indexes` o vista de pgAdmin).
- Planes de ejecución antes y después de cada índice.
- Plan con *partition pruning* sobre `fact_checkin`.
- Usuario `app_dashboard` rechazando un `DELETE`.

## 8. Ideas para tus decisiones técnicas (bitácora)

- La jerarquía elegida en `dim_tiempo` y por qué `tiempo_key` es `AAAAMMDD` y no un serial.
- Por qué cierto índice compuesto y en qué orden van sus columnas; B-tree o BRIN.
- Por qué constelación y no un solo hecho gigante.
- Qué atributos llevan SCD 2 y cuáles no.
- Por qué el partner va dentro de `dim_sede` y no en su propia dimensión.
- Por qué el miembro desconocido `-1` en vez de permitir NULL en las FK.
