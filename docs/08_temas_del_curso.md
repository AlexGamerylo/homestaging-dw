# Lo que vimos en clase y dónde se usa

El proyecto tiene que salir de lo que aprendimos en Base de Datos I y II. Esta tabla sirve
para dos cosas: que la IA te explique **con los conceptos del curso** y que en el documento
puedas conectar cada decisión con la teoría.

## Base de Datos I

| Tema | Dónde se usa en el proyecto | Quién |
|---|---|---|
| Modelo entidad-relación y modelo relacional | El OLTP `HomeStaging` y su revisión | Mateo |
| Normalización (1FN, 2FN, 3FN) | Revisar que el OLTP siga en 3FN; contrastar con el DW, que desnormaliza a propósito | Mateo, Allan |
| Álgebra relacional | Explicar las consultas de reportes (selección, proyección, reunión, agrupación) | Jeremy |
| SQL: DDL, DML, restricciones (`PK`, `FK`, `CHECK`, `UNIQUE`) | Crear el DW con integridad referencial | Allan |
| Consultas de agregación (`GROUP BY`, `HAVING`, funciones de agregado) | KPIs del dashboard | Jeremy |
| Vistas | Esquema `bi` que consume la app | Jeremy |
| Funciones y procedimientos almacenados | Llenar `dim_tiempo`; procedimientos de carga o de validación | Allan, Bryan |
| Triggers | Reglas del OLTP que el generador debe respetar; auditoría en `control_cambio` | Mateo |
| Transacciones | Carga del ETL: todo o nada por ejecución | Bryan |

## Base de Datos II

| Tema | Dónde se usa en el proyecto | Quién |
|---|---|---|
| Tuning (SQL y DBMS, optimizador, planes de ejecución) | Índices en hechos, `EXPLAIN ANALYZE` antes/después, consultas de la app | Allan, Jeremy |
| Desnormalización (las 7 técnicas de Connolly y Begg) | El modelo estrella es desnormalización: jerarquías aplanadas, atributos derivados (`rango_m2`, `margen_bruto`) | Allan |
| Seguridad (autorización, roles, vistas, respaldos) | Roles `rol_etl_*` y `rol_app_lectura`, usuario de solo lectura para la app, plan de respaldo del DW | Allan, Mateo |
| BD distribuidas: fragmentación horizontal | Extra opcional: particionar `fact_servicio` por año (`PARTITION BY RANGE`), que es fragmentación horizontal primaria | Allan |
| Inteligencia de negocios (DIKW, arquitectura BI) | Propósito del proyecto y la introducción del documento | Mateo, Jeremy |
| Data warehouse (Inmon: orientado a temas, integrado, variante en el tiempo, no volátil) | Justificación del DW; cada característica se cumple con algo concreto | Allan |
| Modelo estrella, hechos, medidas, dimensiones, jerarquías, grano | Diseño dimensional | Allan |
| Operaciones OLAP (roll-up, drill-down, slice, dice, pivot) | Filtros y navegación del dashboard | Jeremy |
| ETL, staging, carga inicial y refresco | Proceso en Pentaho | Bryan |
| Pentaho (Entrada tabla, Salida tabla, conexiones) | Base del ETL; se amplía con *Dimension lookup/update*, *CSV input*, *JSON input* | Bryan |
| Análisis y visualización de datos | Elegir bien cada gráfico del dashboard | Jeremy |
| Big Data (5V, tubería de datos, batch vs streaming, veracidad) | El ETL es un proceso batch; la limpieza ataca la veracidad | Bryan |
| NoSQL en PostgreSQL (`JSONB`, `hstore`) | La fuente externa de feriados es JSON | Mateo, Bryan |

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
