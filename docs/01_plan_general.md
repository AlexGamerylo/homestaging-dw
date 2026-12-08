# Plan general del proyecto

## 1. Propósito

En el Parcial 1 diseñamos la base transaccional de Wellhub, la plataforma de bienestar
corporativo que conecta empresas, empleados y gimnasios: empresas con contratos, usuarios con
suscripciones, sedes con tarifas, clases, reservas, check-ins y cobros. Esa base sirve para
operar (registrar cada visita y cobrar cada mes), pero no para responder preguntas de gerencia
como:

- ¿Cuántas visitas tenemos por mes y cómo vamos contra el año anterior?
- ¿Cuánto cobramos a usuarios y empresas, cuánto pagamos a los partners y qué margen queda?
- ¿Qué empresas aprovechan más el beneficio? ¿Influye la modalidad de facturación o el subsidio?
- ¿Qué planes, ciudades y tipos de partner se usan más?
- ¿Qué clases se llenan, cuáles se cancelan y con cuánta anticipación se reserva?
- ¿Cuántos check-ins se rechazan y con qué método de validación?

Para eso armamos un **Data Warehouse** con modelo dimensional, lo llenamos con un **ETL** que
limpia los datos y guarda historia, y lo mostramos en un **dashboard web** con filtros.

## 2. Fases y responsables

| Fase del enunciado | Responsable | Resultado |
|---|---|---|
| Fuente OLTP con volumen de datos (contexto y alcance) | Mateo | `wellhub` con casi tres años de historia (2024 a 2026), un millón de check-ins, fuentes externas y datos sucios documentados |
| Fase 1: diseño dimensional | Allan | Diagrama de la constelación, grano, jerarquías y justificación |
| Fase 2: implementación física | Allan | `wellhub_dw` creado, con claves foráneas, índices, roles y pruebas de rendimiento |
| Fase 3: ETL | Bryan | Transformaciones y job de Pentaho: staging, limpieza, conversión de moneda, SCD 2, carga de hechos y registro de ejecuciones |
| Fase 4: aplicación | Jeremy | App React + API Node con dashboards, KPIs y filtros |
| Documentación general | Todos escriben su parte; Mateo la consolida | Documento en formato APA 7 |
| Bitácora por desarrollador | Cada uno la suya | 5 páginas en formato APA 7 |

## 3. Cómo trabajamos sin depender uno del otro

El flujo de datos es en cadena (OLTP → ETL → DW → App), pero el trabajo no tiene por qué serlo:

1. **El contrato de datos** (`03_contrato_de_datos.md`) fija desde hoy los nombres de bases,
   tablas y columnas. Nadie tiene que preguntar "¿cómo se llama tu tabla?".
2. **Datos desde el día 1:** los scripts del Parcial 1 ya están en `01-oltp/base/` y crean la
   base con un millón de check-ins. Bryan y Allan prueban con ella mientras Mateo prepara la
   versión con más historia y datos sucios.
3. **Datos de prueba propios:** si todavía no está el trabajo de un compañero, tu IA te ayuda
   a crear una versión mínima local **dentro de tu propia carpeta** (por ejemplo, Jeremy puede
   crear un DW de juguete con unas miles de filas para diseñar las pantallas). Nunca editas la
   carpeta del otro.
4. **Entregas tempranas:** cada uno tiene dos o tres "entregas para el equipo" con fecha, que
   suben a `main` por pull request para que los demás las tomen.

## 4. Cronograma

Fechas propuestas (ajústenlas cuando confirmemos la fecha de entrega con la profesora):

| Semana | Mateo (OLTP) | Allan (DW) | Bryan (ETL) | Jeremy (App) |
|---|---|---|---|---|
| **S1** · 7 al 13 dic | Instalar todo, crear `wellhub` con los scripts del Parcial 1, revisar 3FN, **entregar fuentes externas** | Instalar, diseñar la constelación, grano y jerarquías | Instalar Pentaho, conexiones, esquema `staging`, extracción | Instalar, esqueleto de API y frontend, diseño de pantallas con DW de prueba |
| **S2** · 14 al 20 dic | Generador con historia desde 2024 y datos sucios, **entregar base poblada** | **Entregar DDL del DW** (dims, hechos, FK, `dim_tiempo`, roles) | Limpieza, conversión de moneda y carga de dimensiones con SCD 2 | KPIs de resumen, tendencias y empresas |
| **S3** · 21 al 27 dic | Script de cambios para histórico, documento de calidad de datos, rol y política RLS del ETL | Índices, `EXPLAIN ANALYZE` antes/después, partición de `fact_checkin`, plan de respaldo | Carga de hechos, job completo, carga incremental y log | Partners y sedes, planes, clases y validación; filtros y drill-down |
| **S4** · 28 dic al 3 ene | Consolidar documento general en APA | Sección de diseño e implementación del documento | Sección ETL con capturas y SQL | Integración de punta a punta, guía de la interfaz, demo |
| **Entrega** | Bitácora final | Bitácora final | Bitácora final | Bitácora final, presentación y repositorio de entrega |

### Entregas para el equipo (lo que otros esperan de ti)

| Fecha | Quién | Qué sube a `main` | Quién lo usa |
|---|---|---|---|
| 13 dic | Mateo | `ubicaciones.csv`, `actividades.csv`, `feriados_ecuador.json` y `tipos_cambio.json` | Bryan |
| 13 dic | Allan | Diagrama del modelo (imagen) | Todos (documento) |
| 18 dic | Allan | `02-dw/sql/01..06` (DW creado y vacío, con roles) | Bryan, Jeremy |
| 20 dic | Mateo | Generador de la base poblada (`01-oltp/generador/`) | Bryan |
| 23 dic | Mateo | `04_roles_oltp.sql` (rol del ETL con su política RLS) | Bryan |
| 27 dic | Bryan | Job de Pentaho que llena el DW completo | Jeremy |
| 27 dic | Mateo | `05_cambios_para_historico.sql` | Bryan |
| 3 ene | Todos | Sección del documento general y capturas | Mateo |

## 5. Integración final

En la semana 4 Jeremy hace la prueba completa en una máquina limpia, en este orden:

1. Crear `wellhub` con volumen (01-oltp: scripts del Parcial 1 + generador + roles del ETL).
2. Crear `wellhub_dw` (02-dw, scripts en orden numérico).
3. Ejecutar el job principal de Pentaho (03-etl).
4. Ejecutar `05_cambios_para_historico.sql` y volver a correr el job (muestra SCD 2 y carga
   incremental).
5. Crear el esquema `bi` y levantar la app (04-app).

Si algo falla, se abre un *issue* asignado al dueño de esa carpeta.

## 6. Entrega a la docente

La docente no ve este repositorio. En la semana 4 se genera desde `main` un repositorio
aparte, `wellhub-dw-entrega`, solo con el resultado: código, scripts, ETL, app, documento
general, bitácoras y registro diario. Se conservan los commits y sus autores; no pasan las
instrucciones, las guías ni lo de prueba. El proceso completo está en `entrega/README.md`.

## 7. Cómo queda el repositorio de trabajo al final

```
wellhub-dw/
├── README.md · AGENTS.md · PROMPT_INICIAL.md
├── docs/
│   ├── 00_especificacion.md … 08_temas_del_curso.md
│   └── plantillas/                   plantillas Word en APA 7
├── equipo/
│   ├── mateo-chavez/                 INSTRUCCIONES.md · bitacora.md
│   ├── allan-becerra/
│   ├── bryan-grogan/
│   └── jeremy-llerena/
├── 01-oltp/                                                   (Mateo)
│   ├── base/                         scripts del Parcial 1: esquema, datos de prueba y seguridad
│   ├── referencia/                   documento del Parcial 1 y resumen del modelo
│   ├── generador/                    historia desde 2024, volumen y datos sucios
│   ├── fuentes-externas/             ubicaciones.csv · actividades.csv · feriados_ecuador.json · tipos_cambio.json
│   ├── sql/                          01_revision_3fn.sql … 05_cambios_para_historico.sql
│   └── calidad_de_datos.md
├── 02-dw/                                                     (Allan)
│   ├── modelo/                       diagrama y justificación
│   ├── sql/                          01_crear_base.sql … 09_particionado.sql
│   └── evidencias/                   planes de ejecución antes/después
├── 03-etl/                                                    (Bryan)
│   ├── pentaho/                      *.ktr · job_principal.kjb
│   ├── sql/                          staging, control de ejecución y validaciones
│   └── evidencias/
├── 04-app/                                                    (Jeremy)
│   ├── api/                          Express + pg
│   ├── web/                          React + Vite
│   └── sql/                          esquema bi: vistas y vistas materializadas
├── entrega/                          proceso para generar el repositorio de entrega
└── 05-documentacion/
    ├── secciones/                    la parte de cada uno
    ├── capturas/
    ├── bitacoras/                    bitácora final de cada uno (Word y PDF)
    └── Documento_General_Wellhub_DW.docx / .pdf
```
