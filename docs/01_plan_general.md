# Plan general del proyecto

## 1. Propósito

La empresa de home staging de BD I ya registra su operación diaria en la base `HomeStaging`:
clientes, propiedades, proyectos, servicios, artículos y pagos. Esa base sirve para operar,
pero no para responder preguntas de gerencia como:

- ¿Cuánto facturamos por mes y cómo va contra el año anterior?
- ¿Qué servicios dejan más dinero y en cuáles damos más descuento?
- ¿Quiénes son los clientes que más vuelven? ¿Inmobiliarias o particulares?
- ¿Qué diseñadora maneja más proyectos y con qué margen?
- ¿Qué artículos compramos o alquilamos más y a qué proveedores?
- ¿Cuánto nos deben todavía los clientes?

Para eso armamos un **Data Warehouse** con modelo dimensional, lo llenamos con un **ETL** que
limpia los datos y guarda historia, y lo mostramos en un **dashboard web** con filtros.

## 2. Fases y responsables

| Fase del enunciado | Responsable | Resultado |
|---|---|---|
| Fuente OLTP con volumen de datos (contexto y alcance) | Mateo | `HomeStaging` con unos 5 000 proyectos (2022 a 2026), fuentes externas y datos sucios documentados |
| Fase 1: diseño dimensional | Allan | Diagrama de la constelación, grano, jerarquías y justificación |
| Fase 2: implementación física | Allan | `homestaging_dw` creado, con claves foráneas, índices, roles y pruebas de rendimiento |
| Fase 3: ETL | Bryan | Transformaciones y job de Pentaho: staging, limpieza, SCD 2, carga de hechos y registro de ejecuciones |
| Fase 4: aplicación | Jeremy | App React + API Node con dashboards, KPIs y filtros |
| Documentación general | Todos escriben su parte; Mateo la consolida | Documento en formato APA 7 |
| Bitácora por desarrollador | Cada uno la suya | 5 páginas en formato APA 7 |

## 3. Cómo trabajamos sin depender uno del otro

El flujo de datos es en cadena (OLTP → ETL → DW → App), pero el trabajo no tiene por qué serlo:

1. **El contrato de datos** (`03_contrato_de_datos.md`) fija desde hoy los nombres de bases,
   tablas y columnas. Nadie tiene que preguntar "¿cómo se llama tu tabla?".
2. **Datos pequeños desde el día 1:** la base original de BD I (257 registros) ya está en
   `01-oltp/base/`. Bryan y Allan prueban con ella mientras Mateo genera el volumen grande.
3. **Datos de prueba propios:** si todavía no está el trabajo de un compañero, tu IA te ayuda
   a crear una versión mínima local **dentro de tu propia carpeta** (por ejemplo, Jeremy puede
   crear un DW de juguete con 50 filas para diseñar las pantallas). Nunca editas la carpeta
   del otro.
4. **Entregas tempranas:** cada uno tiene dos o tres "entregas para el equipo" con fecha, que
   suben a `main` por pull request para que los demás las tomen.

## 4. Cronograma

Fechas propuestas (ajústenlas cuando confirmemos la fecha de entrega con la profesora):

| Semana | Mateo (OLTP) | Allan (DW) | Bryan (ETL) | Jeremy (App) |
|---|---|---|---|---|
| **S1** · 7 al 13 dic | Instalar todo, restaurar `HomeStaging`, revisar 3FN, **entregar fuentes externas** | Instalar, diseñar la constelación, grano y jerarquías | Instalar Pentaho, conexiones, esquema `staging`, extracción | Instalar, esqueleto de API y frontend, diseño de pantallas con DW de prueba |
| **S2** · 14 al 20 dic | Generador de datos con volumen y datos sucios, **entregar base poblada** | **Entregar DDL del DW** (dims, hechos, FK, `dim_tiempo`, roles) | Limpieza y carga de dimensiones con SCD 2 | KPIs de resumen, tendencias y servicios |
| **S3** · 21 al 27 dic | Script de cambios para histórico, documento de calidad de datos, roles OLTP | Índices, `EXPLAIN ANALYZE` antes/después, plan de respaldo | Carga de hechos, job completo, carga incremental y log | Clientes, diseñadoras, artículos y cobranza; filtros y drill-down |
| **S4** · 28 dic al 3 ene | Consolidar documento general en APA | Sección de diseño e implementación del documento | Sección ETL con capturas y SQL | Integración de punta a punta, guía de la interfaz, demo |
| **Entrega** | Bitácora final | Bitácora final | Bitácora final | Bitácora final, presentación y repositorio de entrega |

### Entregas para el equipo (lo que otros esperan de ti)

| Fecha | Quién | Qué sube a `main` | Quién lo usa |
|---|---|---|---|
| 13 dic | Mateo | `ubicaciones_ecuador.csv` y `feriados_ecuador.json` | Bryan |
| 13 dic | Allan | Diagrama del modelo (imagen) | Todos (documento) |
| 18 dic | Allan | `02-dw/sql/01..05` (DW creado y vacío) | Bryan, Jeremy |
| 20 dic | Mateo | Base poblada (`01-oltp/base/HomeStaging_Volumen.sql` o el generador) | Bryan |
| 27 dic | Bryan | Job de Pentaho que llena el DW completo | Jeremy |
| 27 dic | Mateo | `05_cambios_para_historico.sql` | Bryan |
| 3 ene | Todos | Sección del documento general y capturas | Mateo |

## 5. Integración final

En la semana 4 Jeremy hace la prueba completa en una máquina limpia, en este orden:

1. Restaurar `HomeStaging` con volumen (01-oltp).
2. Crear `homestaging_dw` (02-dw, scripts en orden numérico).
3. Ejecutar el job principal de Pentaho (03-etl).
4. Ejecutar `05_cambios_para_historico.sql` y volver a correr el job (muestra SCD 2).
5. Crear el esquema `bi` y levantar la app (04-app).

Si algo falla, se abre un *issue* asignado al dueño de esa carpeta.

## 6. Entrega a la docente

La docente no ve este repositorio. En la semana 4 se genera desde `main` un repositorio
aparte, `homestaging-dw-entrega`, solo con el resultado: código, scripts, ETL, app, documento
general, bitácoras y registro diario. Se conservan los commits y sus autores; no pasan las
instrucciones, las guías ni lo de prueba. El proceso completo está en `entrega/README.md`.

## 7. Cómo queda el repositorio de trabajo al final

```
homestaging-dw/
├── README.md · AGENTS.md · PROMPT_INICIAL.md
├── docs/
│   ├── 00_especificacion.md … 08_temas_del_curso.md
│   └── plantillas/                   plantillas Word en APA 7
├── equipo/
│   ├── mateo-chavez/                 INSTRUCCIONES.md · bitacora.md
│   ├── allan-becerra/
│   ├── bryan-rod/
│   └── jeremy-llerena/
├── 01-oltp/                                                   (Mateo)
│   ├── base/                         HomeStaging_Estructura.sql · _Backup_Inserts.sql · _Volumen.sql
│   ├── referencia/                   documentos de BD I
│   ├── generador/                    script que genera el volumen y los datos sucios
│   ├── fuentes-externas/             ubicaciones_ecuador.csv · feriados_ecuador.json
│   ├── sql/                          01_revision_3fn.sql … 05_cambios_para_historico.sql
│   └── calidad_de_datos.md
├── 02-dw/                                                     (Allan)
│   ├── modelo/                       diagrama y justificación
│   ├── sql/                          01_crear_base.sql … 08_pruebas_rendimiento.sql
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
    └── Documento_General_HomeStaging_DW.docx / .pdf
```
