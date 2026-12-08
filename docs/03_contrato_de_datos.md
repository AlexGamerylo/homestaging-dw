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
| Base OLTP | `wellhub`, esquema `wellhub` (la del proyecto del Parcial 1) |
| Base del DW | `wellhub_dw` |
| Esquemas del DW | `staging` (Bryan), `dw` (Allan), `etl` (Bryan), `bi` (Jeremy) |
| Herramienta ETL | Pentaho Data Integration 9.4 (Spoon) |
| Aplicación | React (Vite) + API en Node.js (Express + `pg`) |
| Moneda del DW | USD (los montos en otra moneda se convierten en el ETL) |
| Rango de fechas del negocio | 2024-01-01 a 2026-11-30 |
| Rango de `dim_tiempo` | 2024-01-01 a 2027-12-31 |

Contraseñas: **nunca** se suben al repositorio. Cada uno usa un archivo `.env` local (está en
`.gitignore`) y en el repo solo va un `.env.example` con valores de ejemplo.

### Roles y usuarios (seguridad, tema de BD II)

| Rol | Quién lo crea | Permisos |
|---|---|---|
| `rol_etl_lectura_oltp` | Mateo (en `wellhub`) | Solo `SELECT` sobre las tablas del esquema `wellhub`, con una política RLS de lectura (ver abajo) |
| `rol_etl_escritura_dw` | Allan (en `wellhub_dw`) | Lectura y escritura en `staging`, `dw` y `etl` |
| `rol_app_lectura` | Allan (en `wellhub_dw`) | Solo `SELECT` sobre `dw` y `bi` |
| Usuario `etl_pentaho` | Allan y Mateo | Miembro de los dos roles de ETL |
| Usuario `app_dashboard` | Allan | Miembro de `rol_app_lectura` (lo usa la API de Jeremy) |

**Ojo con la seguridad por fila del Parcial 1.** Las tablas de `wellhub` tienen RLS activado y
un rol sin política **no ve ninguna fila** (no da error, devuelve cero filas). Por eso Mateo,
además del `GRANT SELECT`, crea una política `p_etl_lectura ... FOR SELECT TO
rol_etl_lectura_oltp USING (true)` en cada tabla. No se usa `BYPASSRLS`: la política deja
claro qué puede leer el ETL y nada más.

---

## 2. Base origen (OLTP) — `wellhub`

Es la base del proyecto del Parcial 1 (plataforma de bienestar corporativo: empresas,
empleados y gimnasios), en 3FN, con 16 tablas. Los scripts están en `01-oltp/base/` y el
documento completo del Parcial 1 en `01-oltp/referencia/`.

- `01-oltp/base/00_crear_todo.sql` crea el esquema, carga los datos de prueba del Parcial 1
  (1 millón de check-ins de oct 2025 a oct 2026) y aplica la seguridad. Cualquiera la puede
  usar **desde el día 1**.
- La versión con el volumen, la historia y los datos sucios del DW la entrega Mateo
  (`01-oltp/generador/`).

Tablas (detalle completo en `01-oltp/referencia/resumen_modelo_wellhub.md`):

| Tabla | Clave primaria | Relaciones |
|---|---|---|
| `empresa` | `empresa_id` | — |
| `contrato_empresa` | `contrato_id` | `empresa_id → empresa` |
| `elegibilidad` | `elegibilidad_id` | `empresa_id → empresa` |
| `usuario` | `usuario_id` | `empresa_id → empresa`, `titular_id → usuario` (familiar → titular) |
| `plan` | `plan_id` | — |
| `suscripcion` | `suscripcion_id` | `usuario_id → usuario`, `plan_id → plan`, `contrato_id → contrato_empresa` |
| `partner` | `partner_id` | — |
| `sede` | `sede_id` | `partner_id → partner` |
| `plan_sede` | (`plan_id`, `sede_id`, `vigente_desde`) | tarifa por check-in con vigencia |
| `actividad` | `actividad_id` | `sede_id → sede` (cada fila es una clase programada) |
| `reserva` | `reserva_id` | `usuario_id → usuario`, `actividad_id → actividad` |
| `checkin` | `checkin_id` | `suscripcion_id → suscripcion`, `sede_id → sede`, `reserva_id → reserva` |
| `pago_suscripcion` | `pago_usuario_id` | `suscripcion_id → suscripcion` |
| `pago_partner` | `pago_partner_id` | `partner_id → partner` |
| `detalle_pago_partner` | `detalle_pago_id` | `pago_partner_id → pago_partner`, `checkin_id → checkin` |
| `auditoria_evento` | `evento_id` | — (no pasa al DW) |

Reglas del Parcial 1 que el generador de Mateo tiene que respetar: claves `UUID`, fechas en
`TIMESTAMPTZ`, `EXCLUDE` que impide dos tarifas cruzadas del mismo plan y sede, un `FAMILIAR`
siempre tiene `titular_id`, un check-in `RECHAZADO` siempre tiene `motivo_rechazo` y
`clave_idempotencia` es única.

### Volumen objetivo (lo entrega Mateo)

| Tabla | Filas aprox. |
|---|---|
| empresa | 200 (más unas 6 duplicadas a propósito, regla S5) |
| contrato_empresa | 210 |
| usuario | 30 000 (25 000 empleados y 5 000 familiares) |
| plan | 5 |
| suscripcion | 32 000 (algunos usuarios cambian de plan) |
| partner | 400 |
| sede | 1 200 |
| plan_sede | unas 7 000 (tres vigencias de tarifa) |
| actividad | 60 000 clases (enero 2024 a noviembre 2026) |
| reserva | 150 000 |
| checkin | 1 000 000 (enero 2024 a noviembre 2026), más los duplicados de S6 |
| pago_suscripcion | 600 000 (un cobro mensual por suscripción activa) |

El negocio crece con el tiempo (más empresas y usuarios cada mes) y tiene temporada: más
check-ins en enero y de lunes a jueves, menos en diciembre y los domingos.

### Datos sucios a propósito (para que el ETL tenga qué limpiar)

Las restricciones del Parcial 1 evitan muchos errores, así que la suciedad va en lo que una
restricción no detecta. Mateo la documenta en `01-oltp/calidad_de_datos.md` con conteos reales:

| Código | Problema | Ejemplo | Cómo lo limpia el ETL |
|---|---|---|---|
| S1 | Ciudad de la sede escrita de varias formas | `guayaquil`, `GYE`, `Guayaquil `, `Sao Paulo`, `Bogota` | Cruce con `ubicaciones.csv` (alias → ciudad, provincia, país, región) |
| S2 | Nombre de la clase escrito distinto | `Spinning`, `spinning `, `SPINNING`, `Spining`, `Yoga flow` | Cruce con `actividades.csv` (alias → actividad y categoría) |
| S3 | Nombre comercial con espacios dobles o en minúsculas | `  iron   fit 12` | `TRIM`, espacios simples, formato título |
| S4 | Código de país en minúsculas | `ec`, `pe` | `UPPER` |
| S5 | Empresa duplicada | la misma empresa con RUC `0990001234001` y `0990001234-001`, con usuarios repartidos entre las dos | Dejar solo los dígitos del RUC, quedarse con una empresa y pasar sus usuarios a esa |
| S6 | Check-in duplicado por reintento de la app | misma suscripción y sede, menos de 2 minutos de diferencia, otra `clave_idempotencia` | Quedarse con el primero; el resto va a `etl.rechazo` |
| S7 | Montos en monedas distintas | tarifas de `plan_sede` en PEN, COP, MXN y BRL | Convertir a USD con `tipos_cambio.json` (tasa del mes) |

### Fuentes externas (las prepara Mateo en `01-oltp/fuentes-externas/`)

| Archivo | Formato | Columnas | Lo usa |
|---|---|---|---|
| `ubicaciones.csv` | CSV, UTF-8, separador `,` | `alias,ciudad,provincia,pais_codigo,pais,region` | Bryan (S1 y jerarquía geográfica de `dim_sede`) |
| `actividades.csv` | CSV, UTF-8, separador `,` | `alias,actividad,categoria` | Bryan (S2 y `dim_actividad`) |
| `feriados_ecuador.json` | JSON | arreglo de `{ "fecha": "2025-01-01", "nombre": "Año Nuevo" }` | Bryan (marca `es_feriado` en `dim_tiempo`) |
| `tipos_cambio.json` | JSON | arreglo de `{ "anio_mes": "2025-03", "moneda": "PEN", "usd_por_unidad": 0.2680 }` | Bryan (S7) |

Las categorías de `actividades.csv` son fijas: `Cardio`, `Fuerza`, `Mente y cuerpo`,
`Combate` y `Acuático`. Las regiones de `ubicaciones.csv`: `Costa`, `Sierra` y `Austro` para
Ecuador y el nombre del país para el resto.

### Cambios para probar el histórico

Mateo entrega `01-oltp/sql/05_cambios_para_historico.sql`, que se ejecuta **después** de la
primera carga del ETL. Suspende a unos usuarios y a unas empresas, sube el `precio_base` de
dos planes, cierra algunas sedes y agrega los datos de diciembre 2026 (check-ins, reservas y
cobros nuevos). Al volver a correr el ETL deben aparecer nuevas versiones en las dimensiones
con historial (SCD tipo 2) y los datos nuevos en los hechos (carga incremental).

---

## 3. Data Warehouse — `wellhub_dw`

**Modelo:** constelación de hechos (varias estrellas que comparten dimensiones), sin copo de
nieve: las jerarquías quedan aplanadas dentro de cada dimensión, como en el ejemplo de
CentroMedico de clase. Allan valida este diseño, lo justifica y lo implementa; los nombres
de abajo son la interfaz que usan Bryan y Jeremy.

**Privacidad (viene del Parcial 1):** el DW no guarda nombres, apellidos, correos, tokens de
pago ni el hash del dispositivo. Para analizar el uso no hace falta saber quién es la persona.

### Convenciones

- Todo en `snake_case` y en español, sin tildes ni `ñ` (`anio`, `categoria`).
- Dimensiones `dim_`, hechos `fact_`, tablas de staging `stg_`, vistas `vw_`, vistas
  materializadas `mv_`, índices `idx_<tabla>_<columnas>`, claves foráneas `fk_<tabla>_<dim>`.
- Clave subrogada de cada dimensión: `<dimension>_key` (entero). Clave de negocio: el nombre
  original de la columna en el OLTP (los `UUID` se guardan como `UUID`).
- Montos en `NUMERIC(12,2)` y en USD; tarifas en `NUMERIC(12,4)`.
- Cada dimensión tiene una fila **miembro desconocido** con clave `-1` ("Sin dato"), para que
  ningún hecho quede sin dimensión.
- Columnas de historial (SCD 2): `fecha_inicio DATE`, `fecha_fin DATE` (`9999-12-31` si está
  vigente), `es_actual BOOLEAN`, `version SMALLINT`.
- La fecha de cada hecho es la **fecha local de la sede** (`zona_horaria`), no la de UTC: un
  check-in a las 23:30 en Guayaquil es de ese día aunque en UTC ya sea el siguiente.

### Dimensiones

**`dw.dim_tiempo`** — una fila por día.
`tiempo_key INT` (formato `AAAAMMDD`; `-1` = sin fecha), `fecha DATE`, `dia SMALLINT`,
`dia_semana SMALLINT` (1 = lunes), `nombre_dia VARCHAR(10)`, `es_fin_semana BOOLEAN`,
`es_feriado BOOLEAN`, `nombre_feriado VARCHAR(60)`, `semana_anio SMALLINT`, `mes SMALLINT`,
`nombre_mes VARCHAR(12)`, `anio_mes CHAR(7)` (`2025-03`), `trimestre SMALLINT`,
`nombre_trimestre CHAR(7)` (`2025-T1`), `semestre SMALLINT`, `anio SMALLINT`.
Jerarquía: día → mes → trimestre → semestre → año (y día → semana → año).
Los feriados son los de Ecuador (donde está el 70 % de las empresas).

**`dw.dim_empresa`** — SCD tipo 2.
`empresa_key`, `empresa_id`, `nombre_comercial`, `identificacion_fiscal` (solo dígitos),
`pais_codigo`, `pais`, `estado`, `fecha_alta`, `rango_tamano` (`Hasta 50`, `51 a 150`,
`151 a 300`, `Más de 300` empleados registrados) + columnas SCD 2.
Con historial: `estado`. Sin historial: el resto.
Jerarquía: empresa → país.

**`dw.dim_contrato`** — SCD tipo 1.
`contrato_key`, `contrato_id`, `modalidad_facturacion` (`COPAGO`, `SUBSIDIO`,
`PAGO_CORPORATIVO`), `porcentaje_subsidio`, `rango_subsidio` (`0 %`, `1 a 25 %`, `26 a 50 %`,
`51 a 75 %`, `76 a 100 %`), `estado`, `fecha_inicio`, `fecha_fin`.

**`dw.dim_usuario`** — SCD tipo 2, sin datos personales.
`usuario_key`, `usuario_id`, `tipo_usuario` (`EMPLEADO`, `FAMILIAR`), `pais_registro`,
`estado_elegibilidad`, `fecha_alta`, `cohorte_alta` (`anio_mes` de la fecha de alta)
+ columnas SCD 2. Con historial: `estado_elegibilidad`.

**`dw.dim_plan`** — SCD tipo 2.
`plan_key`, `plan_id`, `codigo`, `nombre`, `nivel`, `precio_base` (USD), `periodicidad`,
`estado` + columnas SCD 2. Con historial: `precio_base`, `estado`.
Jerarquía: plan → nivel.

**`dw.dim_sede`** — SCD tipo 2, con el partner aplanado (sin tabla aparte).
`sede_key`, `sede_id`, `nombre_sede`, `ciudad`, `provincia`, `pais_codigo`, `pais`,
`region`, `zona_horaria`, `radio_checkin_m`, `estado`, `partner_id`, `nombre_partner`,
`tipo_partner` (`GIMNASIO`, `ESTUDIO`, `APP`, `ENTRENADOR`, `OTRO`) + columnas SCD 2.
Con historial: `estado`. Sin historial: el resto.
Jerarquías: sede → ciudad → provincia → país → región, y sede → partner → tipo de partner.

**`dw.dim_actividad`** — SCD tipo 1, sin duplicados. `actividad_key`, `nombre_actividad`
(normalizado con `actividades.csv`), `categoria`. Clave de negocio: `nombre_actividad`. Las
30 000 clases de "Spinning" del OLTP son **una sola** fila aquí; los datos de cada clase
(hora, capacidad) van en el hecho.
Jerarquía: actividad → categoría.

**`dw.dim_estado_checkin`** — dimensión basura (*junk*). `estado_checkin_key`, `estado`
(`PENDIENTE`, `APROBADO`, `RECHAZADO`, `ANULADO`, `LIQUIDADO`), `metodo_validacion` (`QR`,
`CMS`, `RECEPCION`, `APLICACION`), `con_reserva` (`Sí`, `No`). Se llena con todas las
combinaciones (5 × 4 × 2 = 40 filas).

**`dw.dim_estado_reserva`** — dimensión basura. `estado_reserva_key`, `estado`
(`CONFIRMADA`, `LISTA_ESPERA`, `CANCELADA`, `UTILIZADA`), `origen` (`APLICACION`, `API`,
`CMS`). Todas las combinaciones (4 × 3 = 12 filas).

### Hechos

**`dw.fact_checkin`** — hecho principal.
**Grano: una fila por cada visita registrada** (una fila de `checkin`, ya sin los duplicados
de S6), en cualquier estado.
Claves: `tiempo_key` (fecha local de la visita), `usuario_key`, `empresa_key`, `contrato_key`,
`plan_key`, `sede_key` (las versiones vigentes en esa fecha) y `estado_checkin_key`.
Degeneradas: `checkin_id` (única; permite recargar sin duplicar) y `hora` (0 a 23, hora local).
Medidas: `cantidad` (siempre 1), `es_aprobado` (1 si `APROBADO` o `LIQUIDADO`),
`distancia_sede_m`, `minutos_confirmacion` (de la visita a la confirmación del partner),
`tarifa_aplicada_usd` (la de `plan_sede` vigente ese día, convertida a USD) y
`importe_partner_usd` (la tarifa si está aprobado, 0 si no).

**`dw.fact_cobro`** — grano: una fila por cobro de suscripción (una fila de `pago_suscripcion`).
Claves: `tiempo_key` (fecha del cobro), `usuario_key`, `empresa_key`, `contrato_key`, `plan_key`.
Degeneradas: `pago_usuario_id` (única) y `estado_cobro`.
Medidas: `es_aprobado`, `importe_usuario_usd` (lo que paga la persona), `subsidio_empresa_usd`
(lo que pone la empresa en ese cobro) e `ingreso_total_usd` (la suma de los dos).
Los cobros rechazados se guardan con sus importes en 0, para poder contarlos.

**`dw.fact_reserva`** — grano: una fila por reserva de una clase.
Claves: `tiempo_key` (fecha local de la clase), `usuario_key`, `empresa_key`, `sede_key`,
`actividad_key`, `estado_reserva_key`.
Degeneradas: `reserva_id` (única), `actividad_id` (la clase) y `hora_clase`.
Medidas: `cantidad` (1), `es_cancelada`, `es_utilizada`, `horas_anticipacion` (de la reserva
al inicio de la clase) y `capacidad_clase`.

```
                       dim_tiempo
                           │
 dim_usuario ─┐            │            ┌─ dim_sede (partner aplanado)
 dim_empresa ─┼──── fact_checkin ───────┼─ dim_plan
 dim_contrato ┘        │  │             └─ dim_estado_checkin
                       │  │
       fact_cobro ─────┘  └───── fact_reserva ── dim_actividad, dim_estado_reserva
 (usuario, empresa, contrato, plan)  (usuario, empresa, sede)
```

**Lo que responde el modelo:** cuánto se usa el beneficio y dónde, cuánto se cobra a usuarios
y empresas, cuánto se les paga a los partners (y el margen entre las dos cosas), qué empresas
y planes aprovechan más el beneficio, qué clases se llenan y cuáles se cancelan, y cuántas
visitas se rechazan y por qué método.

---

## 4. Esquemas de trabajo de cada uno

| Esquema | Dueño | Contenido |
|---|---|---|
| `staging` | Bryan | Copias crudas del OLTP y de las fuentes externas (`stg_checkin`, `stg_ubicaciones`, …) |
| `etl` | Bryan | Control de ejecuciones: `etl.ejecucion` (id, inicio, fin, estado, filas leídas, insertadas, rechazadas) y `etl.rechazo` |
| `dw` | Allan | Dimensiones, hechos, índices y miembros desconocidos |
| `bi` | Jeremy | Vistas y vistas materializadas que consume la app (`bi.vw_kpi_resumen`, `bi.mv_checkins_mensuales`, …) |

## 5. Historial de versiones del contrato

| Versión | Fecha | Cambio |
|---|---|---|
| v1 | 2026-12-07 | Versión inicial sobre la base Wellhub del Parcial 1 |
