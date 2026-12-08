# Lo que vimos en clase y dónde se usa

El proyecto tiene que salir de lo que aprendimos en Base de Datos I y II. Esta tabla sirve
para dos cosas: que la IA te explique **con los conceptos del curso** y que en el documento
puedas conectar cada decisión con la teoría.

## Base de Datos I

| Tema | Dónde se usa en el proyecto | Quién |
|---|---|---|
| Modelo entidad-relación y modelo relacional | El OLTP `wellhub` y su revisión | Mateo |
| Normalización (1FN, 2FN, 3FN) | Revisar que el OLTP siga en 3FN; contrastar con el DW, que desnormaliza a propósito | Mateo, Allan |
| Álgebra relacional | Explicar las consultas de reportes (selección, proyección, reunión, agrupación) | Jeremy |
| SQL: DDL, DML, restricciones (`PK`, `FK`, `CHECK`, `UNIQUE`) | Crear el DW con integridad referencial | Allan |
| Consultas de agregación (`GROUP BY`, `HAVING`, funciones de agregado) | KPIs del dashboard | Jeremy |
| Vistas | Esquema `bi` que consume la app | Jeremy |
| Funciones y procedimientos almacenados | Llenar `dim_tiempo`; procedimientos de carga o de validación | Allan, Bryan |
| Triggers y restricciones | Reglas del OLTP que el generador debe respetar (`EXCLUDE` de tarifas, familiar con titular, motivo de rechazo) | Mateo |
| Transacciones | Carga del ETL: todo o nada por ejecución | Bryan |

## Base de Datos II · Parcial 1 (lo que ya aplicamos en Wellhub)

| Tema | Dónde se usa en el proyecto | Quién |
|---|---|---|
| Tuning (SQL y DBMS, optimizador, planes de ejecución) | Índices en hechos, `EXPLAIN ANALYZE` antes/después, consultas de la app. En el Parcial 1 se afinó la liquidación a partners; ahora se afinan consultas analíticas | Allan, Jeremy |
| Desnormalización (las 7 técnicas de Connolly y Begg) | El modelo estrella es desnormalización: jerarquías aplanadas (partner dentro de `dim_sede`), atributos derivados (`rango_subsidio`, `importe_partner_usd`). El resumen diario del Parcial 1 era un primer paso hacia esto | Allan |
| Seguridad (autorización, roles, vistas, RLS, respaldos) | Política RLS de lectura para el ETL en el OLTP, roles `rol_etl_*` y `rol_app_lectura`, usuario de solo lectura para la app, DW sin datos personales, plan de respaldo del DW | Mateo, Allan |
| BD distribuidas: fragmentación horizontal | Particionar `fact_checkin` por mes o año (`PARTITION BY RANGE`), que es fragmentación horizontal primaria; en el Parcial 1 ya se particionó `checkin` por mes | Allan |

## Base de Datos II · Parcial 2

| Tema | Dónde se usa en el proyecto | Quién |
|---|---|---|
| Inteligencia de negocios (DIKW, arquitectura BI) | Propósito del proyecto y la introducción del documento | Mateo, Jeremy |
| Data warehouse (Inmon: orientado a temas, integrado, variante en el tiempo, no volátil) | Justificación del DW; cada característica se cumple con algo concreto | Allan |
| Modelo estrella, hechos, medidas, dimensiones, jerarquías, grano | Diseño dimensional | Allan |
| Operaciones OLAP (roll-up, drill-down, slice, dice, pivot) | Filtros y navegación del dashboard | Jeremy |
| ETL, staging, carga inicial y refresco | Proceso en Pentaho | Bryan |
| Pentaho (Entrada tabla, Salida tabla, conexiones) | Base del ETL; se amplía con *Dimension lookup/update*, *CSV input*, *JSON input* | Bryan |
| Análisis y visualización de datos | Elegir bien cada gráfico del dashboard | Jeremy |
| Big Data (5V, tubería de datos, batch vs streaming, veracidad) | Un millón de check-ins; el ETL es un proceso batch; la limpieza ataca la veracidad | Bryan |
| NoSQL en PostgreSQL (`JSONB`, `hstore`) | Las fuentes de feriados y tipos de cambio son JSON; `auditoria_evento` del OLTP guarda `JSONB` | Mateo, Bryan |

## Material de referencia (copiado en `docs/referencias-curso/`)

| Archivo | Tema |
|---|---|
| `BD2_01_Inteligencia_de_Negocios.md` | BI, DIKW, arquitectura |
| `BD2_02_Data_Warehouse.md` | DW, OLTP vs DW, estrella, jerarquías, OLAP a SQL |
| `BD2_03_ETL_Pentaho.md` | Práctica CentroMedico con Pentaho |
| `BD2_04_Analisis_y_Visualizacion.md` | Análisis y visualización |
| `BD2_05_Tuning.md` | Tuning y optimizador |
| `BD2_06_Desnormalizacion.md` | Técnicas de desnormalización |
| `BD2_07_Seguridad.md` | Amenazas, autorización, respaldos |
| `BD2_08_Fragmentacion.md` | Fragmentación horizontal y vertical |
| `centromedico/` | DW y transformación `.ktr` de la práctica de clase |

El documento del Parcial 1 (`01-oltp/referencia/Proyecto_BD2_Wellhub.pdf`) es la referencia
del negocio, del modelo relacional y de la seguridad del OLTP.
