# Instrucciones · Jeremy Llerena

**Rol:** responsable de la aplicación consumidora (Fase 4), del diseño visual, de la integración final y de coordinar el repositorio.
**Rama:** `jeremy-llerena`

## 1. Tu parte en el proyecto

Tú haces que el DW sirva para algo: una aplicación web donde la gerencia de Wellhub ve sus
indicadores (uso del beneficio, ingresos, pagos a partners, clases), filtra y navega del año
al mes. También administras el repositorio (invitaciones, revisión de pull requests, cambios
al contrato) y haces la prueba completa de punta a punta al final.

## 2. Tus carpetas

- `04-app/` (todo)
- `docs/03_contrato_de_datos.md` (solo tú lo actualizas, cuando el grupo acuerda un cambio)
- `entrega/` y `scripts/ejecutar_todo.ps1`
- `05-documentacion/secciones/06_app_Llerena.docx`
- `05-documentacion/capturas/jeremy/`
- `equipo/jeremy-llerena/bitacora.md`

## 3. Lo que entregas

- [ ] `04-app/sql/` esquema `bi`: vistas y vistas materializadas para los KPIs
- [ ] `04-app/api/` API en Node.js (Express + `pg`), con consultas parametrizadas
- [ ] `04-app/web/` frontend en React (Vite) con gráficos y filtros
- [ ] `04-app/README.md` (cómo instalar y ejecutar)
- [ ] `04-app/.env.example`
- [ ] Prueba de integración de punta a punta documentada
- [ ] `scripts/ejecutar_todo.ps1` (ejecuta todo en orden: OLTP, DW, ETL, esquema `bi`)
- [ ] Repositorio de entrega generado y subido (`entrega/README.md`)
- [ ] Sección del documento: guía de la interfaz (captura de cada vista y explicación de cada KPI)
- [ ] Presentación final
- [ ] Tu bitácora final

## 4. Pantallas y KPIs

| Pantalla | KPIs y gráficos | Hecho principal |
|---|---|---|
| Resumen | Check-ins aprobados, usuarios activos, ingresos (usuario + subsidio), pagos a partners, margen bruto (ingresos − pagos), tasa de rechazo | `fact_checkin`, `fact_cobro` |
| Tendencias | Check-ins e ingresos por mes con drill-down año → trimestre → mes; comparación con el año anterior; mapa de calor día de la semana × hora | `fact_checkin` + `dim_tiempo` |
| Empresas | Top 10 empresas por check-ins, visitas por usuario activo, uso por modalidad de facturación y por rango de subsidio, ingresos por empresa | `fact_checkin`, `fact_cobro` + `dim_empresa`, `dim_contrato` |
| Partners y sedes | Check-ins y pago por partner, por tipo de partner, por ciudad y país; top sedes; tarifa promedio | `fact_checkin` + `dim_sede` |
| Planes | Usuarios e ingresos por plan, check-ins por usuario según el plan, costo por visita (pago al partner) contra lo que se cobra | `fact_checkin`, `fact_cobro` + `dim_plan` |
| Clases y reservas | Reservas por categoría y actividad, tasa de cancelación, tasa de asistencia, ocupación (reservas / capacidad), anticipación promedio | `fact_reserva` + `dim_actividad` |
| Validación de check-ins | Aprobados, rechazados y anulados por método de validación; distancia promedio a la sede; minutos hasta la confirmación del partner | `fact_checkin` + `dim_estado_checkin` |

**Filtros comunes:** rango de fechas, país/ciudad, tipo de partner, plan, modalidad de
facturación y empresa. Las operaciones OLAP de clase se ven en la app: roll-up y drill-down
(navegar en el tiempo o de país a ciudad a sede), slice (un año), dice (varios filtros a la vez).

## 5. Paso a paso

### Semana 1 · Base de la aplicación

1. **Instalar** Node.js 22, PostgreSQL y Git.
2. **Coordinar el repositorio** (ver sección 7): crear el repositorio en GitHub, subir las
   ramas e invitar a los tres.
3. **Diseño.** Pásale a la IA tus líneas de diseño (tus repositorios o guías de estilo) para
   que la app las siga. Define la paleta de los gráficos, la tipografía y el diseño de cada
   pantalla antes de programar.
4. **Esqueleto.** `04-app/api` (Express, `pg`, `dotenv`, un endpoint `/api/salud`) y
   `04-app/web` (Vite + React, una librería de gráficos como Recharts o ECharts, navegación
   entre pantallas).
5. **DW de prueba.** Mientras no estén Allan ni Bryan, crea `04-app/dev/dw_prueba.sql` con las
   tablas del contrato y unos miles de filas inventadas. Así diseñas con datos.

### Semana 2 · Primeras pantallas

6. **Esquema `bi` (`04-app/sql/01_vistas_bi.sql`).** Una vista por pantalla
   (`bi.vw_kpi_resumen`, `bi.vw_uso_por_empresa`…) y vistas materializadas para lo pesado
   (`bi.mv_checkins_mensuales`, `bi.mv_checkins_dia_hora`), con su `REFRESH` documentado.
   Con un millón de check-ins, la diferencia se nota.
   *Aprendes:* vistas (BD I) y por qué una vista materializada acelera un dashboard.
7. **API.** Un endpoint por pantalla que recibe los filtros como parámetros (`$1`, `$2`).
   **Nunca** concatenar texto en el SQL (inyección SQL, seguridad de BD II). La API se conecta
   con el usuario `app_dashboard` (solo lectura).
8. **Pantallas** Resumen, Tendencias y Empresas.

### Semana 3 · Resto de pantallas y optimización

9. Pantallas Partners y sedes, Planes, Clases y reservas y Validación de check-ins, con los
   filtros comunes.
10. **Optimizar.** Corre `EXPLAIN ANALYZE` de las consultas de cada endpoint contra el DW
    real. Si alguna tarda, coordina un índice con Allan o crea una vista materializada.
    Guarda los planes en `04-app/evidencias/`.
    *Aprendes:* tuning de consultas desde la aplicación.
11. Estados de carga, mensajes cuando no hay datos y formato de dinero (USD) y fechas.

### Semana 4 · Integración y documento

12. **Prueba completa** en orden (plan general, sección 5) con lo que haya en `main`. Anota
    cada falla como issue para su dueño.
13. Tu sección: una captura por pantalla, qué pregunta de negocio responde cada KPI, cómo se
    calcula (con la consulta SQL) y cómo se usan los filtros.
14. **Repositorio de entrega**: completa `entrega/README_ENTREGA.md`, genera la entrega sin
    subir, revisa los avisos, pasa el `mapa_commits_entrega.tsv` al grupo para sus bitácoras y
    súbela (pasos en `entrega/README.md`).
15. Presentación final y tu bitácora.

## 6. Avanzar sin esperar a nadie

Con el contrato y tu DW de prueba en `04-app/dev/` puedes hacer toda la app sin esperar.
Cuando Bryan entregue el job, cambias la conexión al DW real y revisas que los números tengan
sentido.

## 7. Coordinación del repositorio

1. Crear el repositorio `wellhub-dw` en GitHub (privado), subir `main` y las 4 ramas.
2. Invitar a Mateo, Allan y Bryan (Settings → Collaborators).
3. Proteger `main`: que solo se pueda cambiar por pull request.
4. Crear la etiqueta `contrato` para los issues de cambios al contrato.
5. Revisar cada pull request: que solo toque las carpetas de su dueño, que no traiga
   contraseñas, que los mensajes de commit sean cortos y que los archivos entregables no
   mencionen a la IA. Puedes generar la entrega sin subir en cualquier momento para revisar.
6. Después de integrar, avisar al grupo para que hagan `git merge origin/main` en su rama.

## 8. Capturas que vas a necesitar

- Cada pantalla con datos reales.
- Un filtro aplicado (antes y después).
- Un drill-down de año a mes.
- Un `EXPLAIN ANALYZE` de una consulta optimizada (con y sin la vista materializada).
- La API respondiendo (por ejemplo, en el navegador o en Postman).

## 9. Ideas para tus decisiones técnicas (bitácora)

- Por qué vistas materializadas para ciertos KPIs y vistas normales para otros.
- Cómo pasas los filtros de forma segura (consultas parametrizadas).
- Por qué un usuario de solo lectura para la app.
- Cómo se calcula el margen (ingresos − pagos a partners) y por qué sale de dos hechos distintos.
- Qué gráfico elegiste para cada KPI y por qué (análisis y visualización, BD II).
