# Instrucciones · Jeremy Llerena

**Rol:** responsable de la aplicación consumidora (Fase 4), del diseño visual, de la integración final y de coordinar el repositorio.
**Rama:** `jeremy-llerena`

## 1. Tu parte en el proyecto

Tú haces que el DW sirva para algo: una aplicación web donde la gerencia de la empresa de home
staging ve sus indicadores, filtra y navega del año al mes. También administras el repositorio
(invitaciones, revisión de pull requests, cambios al contrato) y haces la prueba completa de
punta a punta al final.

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
| Resumen | Ingresos totales, proyectos, ticket promedio por proyecto, margen bruto %, % cobrado | `fact_servicio`, `fact_pago` |
| Tendencias | Ingresos por mes con drill-down año → trimestre → mes; comparación con el año anterior | `fact_servicio` + `dim_tiempo` |
| Servicios | Ingresos y cantidad por categoría y servicio; descuento promedio contra precio de lista | `fact_servicio` + `dim_servicio` |
| Clientes | Top 10 clientes frecuentes, ingresos por tipo de cliente, por ciudad y región | `fact_servicio` + `dim_cliente` |
| Diseñadoras | Proyectos, ingresos y margen por diseñadora y por especialidad | `fact_servicio` + `dim_disenadora` |
| Artículos e inventario | Comprados vs. alquilados vs. devueltos, top proveedores por importe, categorías por ambiente | `fact_articulo` |
| Cobranza | Pagos por método y por estado, saldo pendiente por cliente | `fact_pago` |

**Filtros comunes:** rango de fechas, región/ciudad, tipo de cliente, categoría de servicio y
diseñadora. Las operaciones OLAP de clase se ven en la app: roll-up y drill-down (navegar en
el tiempo), slice (un año), dice (varios filtros a la vez).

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
   tablas del contrato y unos cientos de filas inventadas. Así diseñas con datos.

### Semana 2 · Primeras pantallas

6. **Esquema `bi` (`04-app/sql/01_vistas_bi.sql`).** Una vista por pantalla
   (`bi.vw_kpi_resumen`, `bi.vw_ingresos_servicio`…) y vistas materializadas para lo pesado
   (`bi.mv_ingresos_mensuales`), con su `REFRESH` documentado.
   *Aprendes:* vistas (BD I) y por qué una vista materializada acelera un dashboard.
7. **API.** Un endpoint por pantalla que recibe los filtros como parámetros (`$1`, `$2`).
   **Nunca** concatenar texto en el SQL (inyección SQL, seguridad de BD II). La API se conecta
   con el usuario `app_dashboard` (solo lectura).
8. **Pantallas** Resumen, Tendencias y Servicios.

### Semana 3 · Resto de pantallas y optimización

9. Pantallas Clientes, Diseñadoras, Artículos y Cobranza, con los filtros comunes.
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

1. Crear el repositorio `homestaging-dw` en GitHub (privado), subir `main` y las 4 ramas.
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
- Un `EXPLAIN ANALYZE` de una consulta optimizada.
- La API respondiendo (por ejemplo, en el navegador o en Postman).

## 9. Ideas para tus decisiones técnicas (bitácora)

- Por qué vistas materializadas para ciertos KPIs y vistas normales para otros.
- Cómo pasas los filtros de forma segura (consultas parametrizadas).
- Por qué un usuario de solo lectura para la app.
- Qué gráfico elegiste para cada KPI y por qué (análisis y visualización, BD II).
