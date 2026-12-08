# Rúbrica convertida en lista de verificación

El enunciado no trae puntajes; trae **criterios de calidad**. Aquí está cada uno con su
responsable y con la evidencia que lo demuestra. Antes de entregar, cada uno marca lo suyo.

## Contexto y alcance

| ✔ | Criterio | Responsable | Evidencia |
|---|---|---|---|
| ☐ | OLTP normalizado y revisado | Mateo | `01-oltp/sql/01_revision_3fn.sql` + apartado en el documento |
| ☐ | OLTP poblado con volumen adecuado (datos sintéticos permitidos) | Mateo | Conteo de filas por tabla (2024 a 2026), generador en `01-oltp/generador/` |
| ☐ | Fuentes de diversos tipos | Mateo | Dos CSV y dos JSON en `01-oltp/fuentes-externas/` |

## Fase 1 · Diseño dimensional

| ✔ | Criterio | Responsable | Evidencia |
|---|---|---|---|
| ☐ | Modelo estrella o copo de nieve elegido | Allan | Diagrama en `02-dw/modelo/` |
| ☐ | Hechos y dimensiones identificados | Allan | Diagrama + tabla de dimensiones |
| ☐ | Grano de cada hecho claramente definido | Allan | Una frase por hecho: "una fila por…" |
| ☐ | Dimensiones con jerarquías (`dim_tiempo` y otras) | Allan | Columnas de jerarquía + consulta de roll-up |
| ☐ | Justificación técnica del modelo, el hecho y las dimensiones | Allan | Sección 3 del documento general |

## Fase 2 · Implementación física

| ✔ | Criterio | Responsable | Evidencia |
|---|---|---|---|
| ☐ | Estructura física completamente operativa | Allan | Scripts `02-dw/sql/` que corren de cero sin errores |
| ☐ | Volumen de datos para análisis realista | Mateo + Bryan | Conteos del DW después del ETL |
| ☐ | Integridad referencial con claves foráneas | Allan | `FOREIGN KEY` en todos los hechos |
| ☐ | Índices justificados en las tablas de hechos | Allan | `EXPLAIN ANALYZE` antes/después en `02-dw/evidencias/` |

## Fase 3 · ETL

| ✔ | Criterio | Responsable | Evidencia |
|---|---|---|---|
| ☐ | Extracción desde el OLTP y fuentes adicionales | Bryan | Transformaciones de entrada (tabla, CSV, JSON) |
| ☐ | Limpieza, eliminación de duplicados y estandarización | Bryan | Reglas S1 a S7 aplicadas (incluida la conversión a USD) + conteo antes/después |
| ☐ | Carga de dimensiones y hechos | Bryan | Job principal `.kjb` |
| ☐ | Scripts o flujos ETL 100 % funcionales | Bryan | Ejecución completa sin errores (captura y log) |
| ☐ | Manejo adecuado de datos históricos | Bryan + Allan | SCD 2 en usuario, empresa, plan y sede; tarifa vigente en la fecha de cada check-in; demostración con el script de cambios |

## Fase 4 · Aplicación consumidora

| ✔ | Criterio | Responsable | Evidencia |
|---|---|---|---|
| ☐ | Interfaz conectada al DW | Jeremy | App corriendo contra `wellhub_dw` |
| ☐ | Consultas SQL optimizadas | Jeremy + Allan | Consultas parametrizadas, vistas materializadas, `EXPLAIN` |
| ☐ | Reportes y dashboards con KPIs | Jeremy | Pantallas: resumen, tendencias, empresas, partners y sedes, planes, clases y reservas, validación de check-ins |
| ☐ | Filtrado y exploración interactiva | Jeremy | Filtros por fecha, país/ciudad, plan, tipo de partner y modalidad; drill-down año → mes |

## Entregables y documentación

| ✔ | Entregable | Responsable |
|---|---|---|
| ☐ | Proyecto ETL completo | Bryan |
| ☐ | Código fuente de la aplicación | Jeremy |
| ☐ | Justificación del diseño | Allan |
| ☐ | Documentación del ETL con capturas y sentencias SQL | Bryan |
| ☐ | Guía de la interfaz con capturas de cada vista y sus KPIs | Jeremy |
| ☐ | Documento general consolidado en APA 7 | Mateo |
| ☐ | Bitácora de 5 páginas de cada integrante (contribución, decisiones, problemas con commit, resultados) | Cada uno |

## Recordatorio del Parcial 1

El enunciado del primer parcial dice: *"todos los documentos pasan por la verificación de
plagio e IA"*. Por eso cada uno redacta sus documentos con sus propias palabras (ver
`05_guia_formato_apa.md`). La IA explica, revisa y corrige; no escribe los párrafos finales.
