# Wellhub DW — Data Warehouse y dashboard

Proyecto final de **Base de Datos II** (UEES).

Partimos de la base transaccional **Wellhub** que diseñamos en el proyecto del Parcial 1 de
esta misma materia (una plataforma de bienestar corporativo: las empresas contratan el
beneficio, sus empleados eligen un plan y van a gimnasios y estudios asociados). Sobre esa base
vamos a construir un **Data Warehouse**, llenarlo con un **proceso ETL** y consumirlo desde una
**aplicación web con dashboards**.

```
 wellhub (OLTP)  ──►  ETL (Pentaho)  ──►  wellhub_dw (estrella)  ──►  App web (React + Node)
   01-oltp/             03-etl/             02-dw/                     04-app/
   Mateo                Bryan               Allan                      Jeremy
```
## Equipo y responsabilidades

| Integrante | Rama | Parte del proyecto | Carpeta que le pertenece |
|---|---|---|---|
| Mateo Chávez | `mateo-chavez` | Fuente OLTP, volumen de datos, fuentes externas y documento final | `01-oltp/` y `05-documentacion/` (consolidado) |
| Allan Becerra | `allan-becerra` | Diseño dimensional e implementación física del DW | `02-dw/` |
| Bryan Grogan | `bryan-grogan` | Proceso ETL en Pentaho (limpieza, históricos, carga) | `03-etl/` |
| Jeremy Llerena | `jeremy-llerena` | Aplicación web, KPIs, dashboards e integración final | `04-app/` |

Cada uno tiene sus instrucciones completas en `equipo/<su-nombre>/INSTRUCCIONES.md`.

## Cómo empezar (todos)

1. Descomprime el zip que te pasó Jeremy (o clona el repositorio en tu rama).
2. Abre la carpeta `wellhub-dw` con tu asistente de IA (Claude Code, Codex, Cursor, Copilot,
   Gemini CLI…). El asistente lee `AGENTS.md` y sabe qué te toca.
   Si usas una IA de chat en el navegador, copia el contenido de `PROMPT_INICIAL.md`.
3. Escríbele: **"Hola, empecemos"**. La IA te presenta el proyecto, revisa que tengas todo
   instalado y te lleva paso a paso.

## Documentos del proyecto

| Documento | Para qué sirve |
|---|---|
| [docs/00_especificacion.md](docs/00_especificacion.md) | Enunciado oficial del proyecto |
| [docs/01_plan_general.md](docs/01_plan_general.md) | Fases, cronograma, cómo encajan las partes y estructura final |
| [docs/02_rubrica.md](docs/02_rubrica.md) | Criterios de calidad convertidos en lista de verificación, con responsable |
| [docs/03_contrato_de_datos.md](docs/03_contrato_de_datos.md) | **El acuerdo entre todos**: bases, esquemas, tablas, columnas y nombres |
| [docs/04_guia_git.md](docs/04_guia_git.md) | Ramas, commits y pull requests |
| [docs/05_guia_formato_apa.md](docs/05_guia_formato_apa.md) | Formato de los documentos (APA 7) y forma de redactar |
| [docs/06_guia_bitacora.md](docs/06_guia_bitacora.md) | Registro diario y bitácora final de 5 páginas |
| [docs/07_herramientas.md](docs/07_herramientas.md) | Qué instalar y cómo |
| [docs/08_temas_del_curso.md](docs/08_temas_del_curso.md) | Qué vimos en BD I y BD II (incluido el Parcial 1) y dónde se usa en el proyecto |
| [entrega/README.md](entrega/README.md) | Cómo se genera el repositorio que ve la docente (solo el resultado) |

> Este es el repositorio de **trabajo** del grupo. La docente recibe otro, generado al final
> solo con el resultado (ver `entrega/README.md`). Por eso en los archivos entregables no se
> menciona a la IA ni a las instrucciones.

## Estructura del repositorio

```
wellhub-dw/
├── AGENTS.md                 instrucciones para la IA (todos los asistentes)
├── docs/                     plan, contrato, guías y plantillas
├── equipo/<persona>/         instrucciones y registro diario de cada uno
├── 01-oltp/                  base origen, generador de datos y fuentes externas   (Mateo)
├── 02-dw/                    scripts del Data Warehouse                           (Allan)
├── 03-etl/                   transformaciones y jobs de Pentaho                   (Bryan)
├── 04-app/                   API y frontend del dashboard                         (Jeremy)
├── 05-documentacion/         documento general, bitácoras finales y capturas
├── entrega/                  genera el repositorio de entrega para la docente
└── scripts/                  utilidades (configurar git, etc.)
```
