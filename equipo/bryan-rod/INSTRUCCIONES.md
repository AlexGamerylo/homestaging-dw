# Instrucciones · Bryan Rod

**Rol:** responsable del proceso ETL (Fase 3) en Pentaho Data Integration.
**Rama:** `bryan-rod`

## 1. Tu parte en el proyecto

Tú mueves los datos: los sacas de `HomeStaging` y de las fuentes externas, los limpias, quitas
duplicados, guardas la historia de los cambios y llenas las dimensiones y hechos del DW. Es lo
que en clase hicimos con CentroMedico (Entrada tabla → Salida tabla), pero completo: con
staging, limpieza, SCD tipo 2, búsqueda de claves subrogadas, carga incremental y registro de
cada ejecución.

## 2. Tus carpetas

- `03-etl/` (todo)
- `05-documentacion/secciones/05_etl_Rod.docx`
- `05-documentacion/capturas/bryan/`
- `equipo/bryan-rod/bitacora.md`

## 3. Lo que entregas

- [ ] `03-etl/sql/01_staging.sql` (tablas `staging.stg_*`)
- [ ] `03-etl/sql/02_control_etl.sql` (tabla `etl.ejecucion` y, si quieres, `etl.rechazo`)
- [ ] `03-etl/pentaho/` transformaciones (`.ktr`) por etapa y `job_principal.kjb`
- [ ] `03-etl/sql/03_validaciones.sql` (consultas que comprueban la carga)
- [ ] `03-etl/reglas_de_limpieza.md` (cada regla S1 a S7: qué hace, en qué paso y resultado)
- [ ] `03-etl/README.md` (cómo configurar conexiones y ejecutar el job)
- [ ] Sección del documento: proceso ETL con capturas y sentencias SQL
- [ ] Tu bitácora final

## 4. Entregas para el equipo

| Fecha | Qué | Para quién |
|---|---|---|
| 20 dic | Dimensiones cargando desde la base pequeña | Jeremy (para ver datos reales) |
| 27 dic | Job principal completo (llena todo el DW) | Jeremy, Allan |

## 5. Paso a paso

### Semana 1 · Preparar y extraer

1. **Instalar.** Java 21 y Pentaho 9.4. Abre Spoon y crea las conexiones a `HomeStaging` y a
   `homestaging_dw` (márcalas como *compartidas*). Usa variables (`${DB_HOST}`, `${DB_PASS}`)
   en `kettle.properties` en lugar de escribir la contraseña en la transformación.
   *Aprendes:* por qué no se guardan contraseñas en archivos versionados.
2. **Repaso.** Abre `docs/referencias-curso/centromedico/Proyecto de Integracion CentroMedico.ktr`
   y mira cómo se hizo en clase.
3. **Staging (`01_staging.sql`).** Una tabla `stg_` por cada tabla del OLTP, más
   `stg_ubicaciones` y `stg_feriados`, con columnas de texto amplias, sin restricciones y con
   `fecha_carga`. Mientras Allan no entregue el DW, crea tú la base y el esquema `staging`
   con un script en tu carpeta.
   *Aprendes:* para qué sirve el área intermedia (arquitectura del DW, BD II).
4. **Extracción.** Transformación `01_extraer_oltp.ktr`: *Entrada tabla* → *Salida tabla* a
   staging (vaciando antes). Transformación `02_extraer_externas.ktr`: *CSV file input* para
   ubicaciones y *JSON input* para feriados. Mientras Mateo no entregue los archivos, crea tú
   unos de prueba con el formato del contrato.

### Semana 2 · Limpiar y cargar dimensiones

5. **Limpieza** (`03_limpiar.ktr` o SQL en staging, como prefieras, pero documentado). Aplica
   las reglas S1 a S7 del contrato. Pasos útiles: *String operations* (trim, mayúsculas),
   *Replace in string*, *Stream lookup* (ciudades), *Unique rows* (duplicados), *Filter rows*.
   Cuenta cuántas filas cambian con cada regla.
   *Aprendes:* estandarización e integración (característica "integrado" de Inmon), veracidad (Big Data).
6. **Dimensiones tipo 1** (propiedad, fotógrafo, proveedor, proyecto, artículo): *Insert/Update*
   por clave de negocio.
7. **Dimensiones tipo 2** (cliente, diseñadora, servicio): paso *Dimension lookup/update* con
   los campos `fecha_inicio`, `fecha_fin`, `version` y `es_actual` del contrato. Define qué
   campos generan versión nueva y cuáles solo se actualizan.
   *Aprendes:* manejo de históricos (SCD), criterio de calidad de la Fase 3.
8. **Feriados.** Actualiza `es_feriado` y `nombre_feriado` en `dim_tiempo` desde `stg_feriados`.

### Semana 3 · Hechos, job e incremental

9. **Hechos.** Para cada hecho: lee el detalle desde staging, busca cada clave subrogada
   (*Database lookup* o *Dimension lookup* en modo búsqueda, usando la fecha del hecho para
   encontrar la versión vigente), asigna `-1` si no la encuentra y calcula las medidas
   (`descuento`, `margen_bruto`, `importe`). Carga con *Insert/Update* por la dimensión
   degenerada para no duplicar si se vuelve a ejecutar.
10. **Control de ejecución (`02_control_etl.sql`).** Al iniciar el job, insertar en
    `etl.ejecucion`; al terminar, guardar fin, estado y filas. Las filas rechazadas, a
    `etl.rechazo` con el motivo.
11. **Job principal** (`job_principal.kjb`): extraer → limpiar → dimensiones → hechos →
    validaciones, con un camino de error que marque la ejecución como fallida.
12. **Carga incremental.** Usa la última fecha cargada de `etl.ejecucion` para extraer solo
    lo nuevo. Pruébalo con el `05_cambios_para_historico.sql` de Mateo: deben aparecer nuevas
    versiones en las dimensiones tipo 2 y los proyectos nuevos en los hechos.
13. **Validaciones (`03_validaciones.sql`)**: conteo OLTP vs DW por tabla, suma de montos
    OLTP vs DW, hechos con claves `-1` y clientes con más de una versión.

### Semana 4 · Documento

14. Tu sección: el flujo con capturas de cada transformación, las reglas de limpieza con
    conteos, cómo funciona el SCD 2 con un ejemplo real (un cliente antes y después) y las
    sentencias SQL usadas.
15. Tu bitácora final.

## 6. Avanzar sin esperar a nadie

- **Datos de origen:** desde el día 1 tienes la base pequeña (`01-oltp/base/HomeStaging_Backup_Inserts.sql`).
  Todo el ETL se construye con ella; cuando llegue el volumen de Mateo solo vuelves a ejecutar.
- **Tablas del DW:** si Allan aún no entrega, crea las tablas de destino con el contrato en
  `03-etl/dev/dw_temporal.sql` (sin índices ni roles). Cuando lleguen los scripts de Allan,
  borras la temporal y apuntas a la real.
- **Fuentes externas:** archivos de prueba en `03-etl/dev/` con el formato del contrato.

## 7. Capturas que vas a necesitar

- Conexiones probadas en Spoon.
- Cada transformación completa (vista del lienzo).
- Configuración del paso *Dimension lookup/update*.
- Job principal ejecutado con éxito (pestaña de métricas o log).
- Tabla `etl.ejecucion` con varias corridas.
- Un cliente con dos versiones en `dim_cliente`.
- Resultado de las validaciones OLTP vs DW.

## 8. Ideas para tus decisiones técnicas (bitácora)

- Por qué usar staging en lugar de cargar directo al DW.
- Limpieza en Pentaho o en SQL: qué elegiste y por qué.
- Cómo decides qué cambios crean versión nueva (SCD 2) y cuáles no.
- Cómo evitas duplicar hechos si el job se ejecuta dos veces.
- Cómo funciona tu carga incremental.
