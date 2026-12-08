# Instrucciones · Bryan Grogan

**Rol:** responsable del proceso ETL (Fase 3) en Pentaho Data Integration.
**Rama:** `bryan-grogan`

## 1. Tu parte en el proyecto

Tú mueves los datos: los sacas de `wellhub` y de las fuentes externas, los limpias, quitas
duplicados, conviertes los montos a USD, guardas la historia de los cambios y llenas las
dimensiones y hechos del DW. Es lo que en clase hicimos con CentroMedico (Entrada tabla →
Salida tabla), pero completo: con staging, limpieza, SCD tipo 2, búsqueda de claves
subrogadas, carga incremental y registro de cada ejecución. Y con volumen de verdad: un
millón de check-ins.

## 2. Tus carpetas

- `03-etl/` (todo)
- `05-documentacion/secciones/05_etl_Grogan.docx`
- `05-documentacion/capturas/bryan/`
- `equipo/bryan-grogan/bitacora.md`

## 3. Lo que entregas

- [ ] `03-etl/sql/01_staging.sql` (tablas `staging.stg_*`)
- [ ] `03-etl/sql/02_control_etl.sql` (tablas `etl.ejecucion` y `etl.rechazo`)
- [ ] `03-etl/pentaho/` transformaciones (`.ktr`) por etapa y `job_principal.kjb`
- [ ] `03-etl/sql/03_validaciones.sql` (consultas que comprueban la carga)
- [ ] `03-etl/reglas_de_limpieza.md` (cada regla S1 a S7: qué hace, en qué paso y resultado)
- [ ] `03-etl/README.md` (cómo configurar conexiones y ejecutar el job)
- [ ] Sección del documento: proceso ETL con capturas y sentencias SQL
- [ ] Tu bitácora final

## 4. Entregas para el equipo

| Fecha | Qué | Para quién |
|---|---|---|
| 20 dic | Dimensiones cargando desde la base del Parcial 1 | Jeremy (para ver datos reales) |
| 27 dic | Job principal completo (llena todo el DW) | Jeremy, Allan |

## 5. Paso a paso

### Semana 1 · Preparar y extraer

1. **Instalar.** Java 21 y Pentaho 9.4. Crea la base `wellhub` con los scripts del Parcial 1
   (`docs/07_herramientas.md`). Abre Spoon y crea las conexiones a `wellhub` y a `wellhub_dw`
   (márcalas como *compartidas*). Usa variables (`${DB_HOST}`, `${DB_PASS}`) en
   `kettle.properties` en lugar de escribir la contraseña en la transformación.
   *Aprendes:* por qué no se guardan contraseñas en archivos versionados.
2. **Repaso.** Abre `docs/referencias-curso/centromedico/Proyecto de Integracion CentroMedico.ktr`
   y mira cómo se hizo en clase.
3. **Staging (`01_staging.sql`).** Una tabla `stg_` por cada tabla del OLTP que necesita el DW
   (todas menos `elegibilidad`, `pago_partner`, `detalle_pago_partner` y `auditoria_evento`),
   más `stg_ubicaciones`, `stg_actividades_catalogo`, `stg_feriados` y `stg_tipos_cambio`, con
   columnas de texto amplias, sin restricciones y con `fecha_carga`. No copies nombres,
   apellidos, correos, tokens ni `hash_dispositivo`: el DW no los usa (privacidad del Parcial 1).
   Mientras Allan no entregue el DW, crea tú la base y el esquema `staging` con un script en tu
   carpeta.
   *Aprendes:* para qué sirve el área intermedia (arquitectura del DW, BD II).
4. **Extracción.** Transformación `01_extraer_oltp.ktr`: *Entrada tabla* → *Salida tabla* a
   staging (vaciando antes). Mientras Mateo no entregue el rol del ETL, conéctate con
   `postgres`; cuando llegue, cambia a `etl_pentaho`. Si una tabla llega vacía, es la
   seguridad por fila del Parcial 1 (falta la política del rol). Transformación
   `02_extraer_externas.ktr`: *CSV file input* para ubicaciones y actividades y *JSON input*
   para feriados y tipos de cambio. Mientras Mateo no entregue los archivos, crea tú unos de
   prueba con el formato del contrato.
   *Aprendes:* que con un millón de filas importa el tamaño del lote (*commit size*) y ver la
   velocidad (filas por segundo) en las métricas de Spoon.

### Semana 2 · Limpiar y cargar dimensiones

5. **Limpieza** (`03_limpiar.ktr` o SQL en staging, como prefieras, pero documentado). Aplica
   las reglas S1 a S7 del contrato. Pasos útiles: *String operations* (trim, mayúsculas),
   *Replace in string*, *Stream lookup* (ciudades y actividades), *Unique rows* (empresas
   duplicadas), *Filter rows*. Para S6 (check-ins duplicados por reintento) es más fácil en
   SQL con `LAG()` o `ROW_NUMBER()` por suscripción y sede. Cuenta cuántas filas cambian con
   cada regla y manda las descartadas a `etl.rechazo` con el motivo.
   *Aprendes:* estandarización e integración (característica "integrado" de Inmon), veracidad (Big Data).
6. **Fecha local.** Calcula la fecha y la hora de cada check-in y reserva en la `zona_horaria`
   de su sede (`fecha_hora AT TIME ZONE zona_horaria`). Busca un caso cerca de medianoche
   para mostrarlo en el documento.
7. **Conversión de moneda (S7).** Las tarifas de `plan_sede` vienen en la moneda del país:
   multiplícalas por `usd_por_unidad` del mes en `stg_tipos_cambio`.
8. **Dimensiones tipo 1** (contrato, actividad): *Insert/Update* por clave de negocio.
9. **Dimensiones tipo 2** (usuario, empresa, plan, sede): paso *Dimension lookup/update* con
   los campos `fecha_inicio`, `fecha_fin`, `version` y `es_actual` del contrato. Define qué
   campos generan versión nueva y cuáles solo se actualizan. `dim_sede` lleva aplanado el
   partner y la ubicación limpia.
   *Aprendes:* manejo de históricos (SCD), criterio de calidad de la Fase 3.
10. **Feriados.** Actualiza `es_feriado` y `nombre_feriado` en `dim_tiempo` desde `stg_feriados`.

### Semana 3 · Hechos, job e incremental

11. **Hechos.** Para cada hecho: lee el detalle desde staging, busca cada clave subrogada
    (*Database lookup* o *Dimension lookup* en modo búsqueda, usando la fecha del hecho para
    encontrar la versión vigente), asigna `-1` si no la encuentra y calcula las medidas.
    - `fact_checkin`: sigue la cadena `checkin → suscripcion → usuario → empresa` y
      `suscripcion → contrato` y `plan`. La `tarifa_aplicada_usd` es la de `plan_sede`
      vigente en la fecha de la visita (*rango de fechas*, no igualdad).
    - `fact_cobro`: el subsidio de la empresa sale de la suscripción.
    - `fact_reserva`: la fecha es la de la clase, no la de la reserva.
    Carga con la dimensión degenerada como clave para no duplicar si se vuelve a ejecutar. Con
    un millón de filas, *Insert/Update* fila por fila es lento: para la carga inicial usa
    *Table output* (o un paso SQL `INSERT ... SELECT` desde staging) y deja *Insert/Update*
    para el incremental.
12. **Control de ejecución (`02_control_etl.sql`).** Al iniciar el job, insertar en
    `etl.ejecucion`; al terminar, guardar fin, estado y filas. Las filas rechazadas, a
    `etl.rechazo` con el motivo.
13. **Job principal** (`job_principal.kjb`): extraer → limpiar → dimensiones → hechos →
    validaciones, con un camino de error que marque la ejecución como fallida.
14. **Carga incremental.** Usa la última fecha cargada de `etl.ejecucion` para extraer solo
    lo nuevo. Pruébalo con el `05_cambios_para_historico.sql` de Mateo: deben aparecer nuevas
    versiones en las dimensiones tipo 2 y los datos de diciembre 2026 en los hechos.
15. **Validaciones (`03_validaciones.sql`)**: conteo OLTP vs DW por tabla (menos los
    duplicados quitados), suma de cobros OLTP vs DW, hechos con claves `-1`, usuarios y planes
    con más de una versión y check-ins sin tarifa.

### Semana 4 · Documento

16. Tu sección: el flujo con capturas de cada transformación, las reglas de limpieza con
    conteos, cómo funciona el SCD 2 con un ejemplo real (un usuario o un plan antes y después),
    la conversión de moneda y las sentencias SQL usadas.
17. Tu bitácora final.

## 6. Avanzar sin esperar a nadie

- **Datos de origen:** desde el día 1 tienes la base del Parcial 1 (`01-oltp/base/00_crear_todo.sql`),
  con un millón de check-ins de octubre 2025 a octubre 2026. Todo el ETL se construye con ella;
  cuando llegue el generador de Mateo solo vuelves a ejecutar.
- **Tablas del DW:** si Allan aún no entrega, crea las tablas de destino con el contrato en
  `03-etl/dev/dw_temporal.sql` (sin índices ni roles). Cuando lleguen los scripts de Allan,
  borras la temporal y apuntas a la real.
- **Fuentes externas:** archivos de prueba en `03-etl/dev/` con el formato del contrato.
- **Pruebas rápidas:** mientras armas las transformaciones, limita la extracción de `checkin`
  a un mes (`WHERE fecha_hora >= ...`) para no esperar el millón en cada prueba.

## 7. Capturas que vas a necesitar

- Conexiones probadas en Spoon.
- Cada transformación completa (vista del lienzo).
- Configuración del paso *Dimension lookup/update*.
- Job principal ejecutado con éxito (pestaña de métricas o log, con filas por segundo).
- Tabla `etl.ejecucion` con varias corridas.
- Un usuario o un plan con dos versiones en su dimensión.
- Un caso de conversión de moneda y un check-in duplicado descartado.
- Resultado de las validaciones OLTP vs DW.

## 8. Ideas para tus decisiones técnicas (bitácora)

- Por qué usar staging en lugar de cargar directo al DW.
- Limpieza en Pentaho o en SQL: qué elegiste y por qué.
- Cómo decides qué cambios crean versión nueva (SCD 2) y cuáles no.
- Cómo encuentras la tarifa vigente en la fecha de cada visita.
- Cómo evitas duplicar hechos si el job se ejecuta dos veces.
- Cómo funciona tu carga incremental y cuánto tarda contra la carga completa.
