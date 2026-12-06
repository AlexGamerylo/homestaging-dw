# Contrato de datos (v1)

Este documento es el **acuerdo entre los cuatro**. Gracias a él cada uno puede avanzar sin
esperar al otro: todos sabemos desde el primer día cómo se llaman las bases, las tablas y las
columnas que el resto va a usar.

**Regla de oro:** nadie cambia el contrato por su cuenta. Si necesitas cambiar algo (agregar
una columna, renombrar una tabla), abre un *issue* en GitHub con la etiqueta `contrato`
y avisa en el grupo. Jeremy actualiza este archivo en `main` y sube la versión (v1 → v2).
Agregar columnas nuevas es fácil; renombrar o quitar afecta a todos.

---

## 1. Entorno común

| Elemento | Valor |
|---|---|
| Motor | PostgreSQL 17, `localhost:5432` |
| Base OLTP | `HomeStaging` (con mayúsculas, se escribe entre comillas: `"HomeStaging"`) |
| Base del DW | `homestaging_dw` |
| Esquemas del DW | `staging` (Bryan), `dw` (Allan), `etl` (Bryan), `bi` (Jeremy) |
| Herramienta ETL | Pentaho Data Integration 9.4 (Spoon) |
| Aplicación | React (Vite) + API en Node.js (Express + `pg`) |
| Rango de fechas del negocio | 2022-01-01 a 2026-11-30 |
| Rango de `dim_tiempo` | 2022-01-01 a 2027-12-31 |

Contraseñas: **nunca** se suben al repositorio. Cada uno usa un archivo `.env` local (está en
`.gitignore`) y en el repo solo va un `.env.example` con valores de ejemplo.

### Roles y usuarios (seguridad, tema de BD II)

| Rol | Quién lo crea | Permisos |
|---|---|---|
| `rol_etl_lectura_oltp` | Mateo (en `HomeStaging`) | Solo `SELECT` sobre las tablas del OLTP |
| `rol_etl_escritura_dw` | Allan (en `homestaging_dw`) | Lectura y escritura en `staging`, `dw` y `etl` |
| `rol_app_lectura` | Allan (en `homestaging_dw`) | Solo `SELECT` sobre `dw` y `bi` |
| Usuario `etl_pentaho` | Allan y Mateo | Miembro de los dos roles de ETL |
| Usuario `app_dashboard` | Allan | Miembro de `rol_app_lectura` (lo usa la API de Jeremy) |

---

## 2. Base origen (OLTP) — `HomeStaging`

Es la base de BD I, en 3FN. Está en `01-oltp/base/`:

- `HomeStaging_Estructura.sql`: la estructura completa, sin datos.
- `HomeStaging_Backup_Inserts.sql`: la estructura con los 257 registros originales. Es la
  versión pequeña que cualquiera puede usar **desde el día 1** para probar.

Tablas (detalle completo en `01-oltp/referencia/03_Diccionario_de_Datos.md`):

| Tabla | Clave primaria | Relaciones |
|---|---|---|
| `cliente` | `documento` | — |
| `propiedad` | `id_propiedad` | `cliente_documento → cliente` |
| `disenadora` | `documento` | — |
| `fotografo` | `documento` | — |
| `proveedor` | `nit` | — |
| `servicio` | `id_servicio` | — |
| `proyecto` | `codigo` | `id_propiedad → propiedad`, `disenadora_documento → disenadora` |
| `proyecto_servicio` | `id_proyecto_servicio` | `proyecto_codigo → proyecto`, `id_servicio → servicio`, `fotografo_documento → fotografo` |
| `articulo` | `id_articulo` | `id_proyecto_servicio → proyecto_servicio`, `proveedor_nit → proveedor` |
| `pago` | `numero_factura` | `proyecto_codigo → proyecto` |
| `control_cambio` | `id_cambio` | auditoría (la llenan los triggers) |

Ojo con los triggers de BD I: la fecha de solicitud, la de visita, la de inicio y la de fin
deben ir en ese orden; el costo final del proyecto se recalcula solo, y los pagos no pueden
superar el valor del proyecto. El generador de datos de Mateo tiene que respetarlos.

### Volumen objetivo (lo entrega Mateo)

| Tabla | Filas aprox. |
|---|---|
| cliente | 600 |
| propiedad | 900 |
| disenadora | 15 |
| fotografo | 10 |
| proveedor | 45 |
| servicio | 24 |
| proyecto | 5 000 (enero 2022 a noviembre 2026) |
| proyecto_servicio | 20 000 |
| articulo | 50 000 |
| pago | 12 000 |

### Datos sucios a propósito (para que el ETL tenga qué limpiar)

Alrededor del 5 % de los registros generados lleva alguno de estos problemas. Mateo los
documenta en `01-oltp/calidad_de_datos.md` con conteos reales:

| Código | Problema | Ejemplo | Cómo lo limpia el ETL |
|---|---|---|---|
| S1 | Ciudad escrita de varias formas | `guayaquil`, `GUAYAQUIL `, `Gye`, `Sambo` | Cruce con `ubicaciones_ecuador.csv` (alias → nombre oficial) |
| S2 | Nombres con espacios dobles o en minúsculas | `  maría  josé` | `TRIM`, espacios simples, formato título |
| S3 | Email con mayúsculas o espacios | ` JC.Perez@Gmail.com ` | `LOWER(TRIM())` |
| S4 | Teléfono con formatos distintos | `+593 98-123-4001`, `098 123 4001` | Dejar solo dígitos y formato `09XXXXXXXX` |
| S5 | Cliente duplicado | mismo cliente con documento `0912345678` y `0912345678 ` (espacio al final) | `TRIM` del documento y quedarse con un solo registro |
| S6 | Mismo artículo escrito distinto | `Sofá 3 puestos` y `sofa 3 puestos` | Normalizar nombre (minúsculas, sin tildes) antes de buscar en `dim_articulo` |
| S7 | Línea de servicio sin fecha de ejecución | líneas `PENDIENTE` | Se asigna el miembro desconocido de tiempo (`-1`) |

### Fuentes externas (las prepara Mateo en `01-oltp/fuentes-externas/`)

| Archivo | Formato | Columnas | Lo usa |
|---|---|---|---|
| `ubicaciones_ecuador.csv` | CSV, UTF-8, separador `,` | `alias,ciudad,provincia,region` | Bryan (estandarizar ciudades y llenar provincia/región) |
| `feriados_ecuador.json` | JSON | arreglo de `{ "fecha": "2025-01-01", "nombre": "Año Nuevo" }` | Bryan (marca `es_feriado` en `dim_tiempo`) |

### Cambios para probar el histórico

Mateo entrega `01-oltp/sql/05_cambios_para_historico.sql`, que se ejecuta **después** de la
primera carga del ETL. Cambia el tipo y la ciudad de algunos clientes, sube el precio base de
algunos servicios y la tarifa de algunas diseñadoras. Al volver a correr el ETL deben aparecer
nuevas versiones en las dimensiones con historial (SCD tipo 2).

---

## 3. Data Warehouse — `homestaging_dw`

**Modelo:** constelación de hechos (varias estrellas que comparten dimensiones), sin copo de
nieve: las jerarquías quedan aplanadas dentro de cada dimensión, como en el ejemplo de
CentroMedico de clase. Allan valida este diseño, lo justifica y lo implementa; los nombres
de abajo son la interfaz que usan Bryan y Jeremy.

### Convenciones

- Todo en `snake_case` y en español, sin tildes ni `ñ` (`disenadora`, `anio`).
- Dimensiones `dim_`, hechos `fact_`, tablas de staging `stg_`, vistas `vw_`, vistas
  materializadas `mv_`, índices `idx_<tabla>_<columnas>`, claves foráneas `fk_<tabla>_<dim>`.
- Clave subrogada de cada dimensión: `<dimension>_key` (entero). Clave de negocio: el nombre
  original de la columna en el OLTP.
- Montos en `NUMERIC(12,2)`.
- Cada dimensión tiene una fila **miembro desconocido** con clave `-1` ("Sin dato"), para que
  ningún hecho quede sin dimensión.
- Columnas de historial (SCD 2): `fecha_inicio DATE`, `fecha_fin DATE` (`9999-12-31` si está
  vigente), `es_actual BOOLEAN`, `version SMALLINT`.

### Dimensiones

**`dw.dim_tiempo`** — una fila por día.
`tiempo_key INT` (formato `AAAAMMDD`; `-1` = sin fecha), `fecha DATE`, `dia SMALLINT`,
`dia_semana SMALLINT` (1 = lunes), `nombre_dia VARCHAR(10)`, `es_fin_semana BOOLEAN`,
`es_feriado BOOLEAN`, `nombre_feriado VARCHAR(60)`, `semana_anio SMALLINT`, `mes SMALLINT`,
`nombre_mes VARCHAR(12)`, `anio_mes CHAR(7)` (`2025-03`), `trimestre SMALLINT`,
`nombre_trimestre CHAR(7)` (`2025-T1`), `semestre SMALLINT`, `anio SMALLINT`.
Jerarquía: día → mes → trimestre → semestre → año (y día → semana → año).

**`dw.dim_cliente`** — SCD tipo 2.
`cliente_key`, `cliente_documento`, `tipo_documento`, `nombre_completo`, `tipo_cliente`,
`email`, `telefono`, `ciudad`, `provincia`, `region`, `fecha_registro` + columnas SCD 2.
Con historial: `tipo_cliente`, `ciudad` (y por eso provincia y región). Sin historial (se
sobrescriben): `nombre_completo`, `email`, `telefono`.
Jerarquía: ciudad → provincia → región.

**`dw.dim_propiedad`** — SCD tipo 1.
`propiedad_key`, `id_propiedad`, `tipo_propiedad`, `barrio`, `ciudad`, `provincia`, `region`,
`m2`, `rango_m2` (`Hasta 80`, `80 a 150`, `150 a 300`, `Más de 300`), `habitaciones`, `banos`,
`estrato`, `amoblada`, `objetivo`, `valor_estimado`, `rango_valor`.
Jerarquía: barrio → ciudad → provincia → región.

**`dw.dim_disenadora`** — SCD tipo 2.
`disenadora_key`, `disenadora_documento`, `nombre_completo`, `especialidad`, `tarifa_hora`,
`fecha_ingreso` + columnas SCD 2. Con historial: `especialidad`, `tarifa_hora`.

**`dw.dim_servicio`** — SCD tipo 2.
`servicio_key`, `id_servicio`, `nombre_servicio`, `categoria`, `precio_base`,
`duracion_estimada_dias` + columnas SCD 2. Con historial: `precio_base`.
Jerarquía: servicio → categoría.

**`dw.dim_fotografo`** — SCD tipo 1. `fotografo_key`, `fotografo_documento`, `nombre`,
`tarifa_sesion`. La fila `-1` se llama "Sin fotógrafo" (la mayoría de servicios no lo usan).

**`dw.dim_proveedor`** — SCD tipo 1. `proveedor_key`, `proveedor_nit`, `nombre`, `categoria`,
`ciudad`, `calificacion`. La fila `-1` se llama "Sin proveedor".

**`dw.dim_proyecto`** — SCD tipo 1. `proyecto_key`, `proyecto_codigo`, `estado`, `prioridad`,
`fecha_solicitud`, `fecha_fin`, `duracion_dias` (inicio a fin), `presupuesto`,
`rango_presupuesto`.

**`dw.dim_articulo`** — SCD tipo 1, sin duplicados. `articulo_key`, `nombre_articulo`
(normalizado), `categoria`. Clave de negocio: (`nombre_articulo`, `categoria`). Un mismo sofá
que se usó en 300 proyectos es **una sola** fila aquí.

**`dw.dim_tipo_pago`** — dimensión basura (*junk*). `tipo_pago_key`, `metodo`, `tipo_pago`,
`estado_pago`. Se llena con todas las combinaciones (5 × 3 × 3 = 45 filas).

### Hechos

**`dw.fact_servicio`** — hecho principal.
**Grano: una fila por cada servicio ejecutado dentro de un proyecto** (una fila de
`proyecto_servicio`).
Claves: `tiempo_key` (fecha de ejecución), `cliente_key` (versión vigente en esa fecha),
`propiedad_key`, `disenadora_key` (versión vigente), `servicio_key` (versión vigente),
`fotografo_key`, `proyecto_key`.
Dimensión degenerada: `id_proyecto_servicio` (única; permite recargar sin duplicar).
Medidas: `costo_cobrado`, `precio_lista` (precio base vigente), `descuento`
(`precio_lista − costo_cobrado`), `cantidad_articulos`, `costo_articulos`, `margen_bruto`
(`costo_cobrado − costo_articulos`), `es_completado` (1 o 0).

**`dw.fact_pago`** — grano: una fila por factura.
Claves: `tiempo_key` (fecha del pago), `cliente_key`, `proyecto_key`, `tipo_pago_key`.
Degenerada: `numero_factura` (única). Medida: `monto`.

**`dw.fact_articulo`** — grano: una fila por artículo instalado en una línea de servicio.
Claves: `tiempo_key`, `articulo_key`, `proveedor_key`, `servicio_key`, `proyecto_key`,
`propiedad_key`. Degeneradas: `id_articulo` (única), `ambiente`, `estado_compra`.
Medidas: `cantidad`, `precio_unitario`, `importe` (`cantidad × precio_unitario`).

```
                    dim_tiempo
                        │
 dim_cliente ─┐         │         ┌─ dim_servicio
 dim_propiedad┼── fact_servicio ──┼─ dim_disenadora
 dim_proyecto ┘     │   │         └─ dim_fotografo
                    │   │
       dim_tipo_pago─fact_pago    fact_articulo ── dim_articulo, dim_proveedor
```

---

## 4. Esquemas de trabajo de cada uno

| Esquema | Dueño | Contenido |
|---|---|---|
| `staging` | Bryan | Copias crudas del OLTP y de las fuentes externas (`stg_cliente`, `stg_ubicaciones`, …) |
| `etl` | Bryan | Control de ejecuciones: `etl.ejecucion` (id, inicio, fin, estado, filas leídas, insertadas, rechazadas) |
| `dw` | Allan | Dimensiones, hechos, índices y miembros desconocidos |
| `bi` | Jeremy | Vistas y vistas materializadas que consume la app (`bi.vw_kpi_resumen`, `bi.mv_ingresos_mensuales`, …) |

## 5. Historial de versiones del contrato

| Versión | Fecha | Cambio |
|---|---|---|
| v1 | 2026-12-06 | Versión inicial |
