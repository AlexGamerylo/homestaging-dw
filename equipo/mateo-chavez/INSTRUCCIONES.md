# Instrucciones · Mateo Chávez

**Rol:** responsable de la fuente de datos (OLTP), del volumen de datos y del documento general.
**Rama:** `mateo-chavez`

## 1. Tu parte en el proyecto

Todo el data warehouse depende de los datos de origen. Tú preparas la base `wellhub` del
Parcial 1 para que tenga historia suficiente (casi tres años de operación, de enero 2024 a
noviembre 2026), datos sucios realistas para que el ETL tenga qué limpiar y cuatro fuentes
externas. También preparas el acceso de solo lectura del ETL y los cambios que permiten
demostrar el manejo de históricos. Al final juntas las secciones de todos en el documento
general con formato APA.

Ya conoces la base porque la hicimos juntos en el Parcial 1. La diferencia es que antes los
datos de prueba servían para medir rendimiento (un año de check-ins, todos limpios) y ahora
tienen que servir para **analizar**: más historia, crecimiento, temporadas y errores reales.

## 2. Tus carpetas

- `01-oltp/` (todo)
- `05-documentacion/` (el documento general consolidado)
- `05-documentacion/secciones/01_02_oltp_Chavez.docx` (tu sección)
- `05-documentacion/capturas/mateo/`
- `equipo/mateo-chavez/bitacora.md`

## 3. Lo que entregas

- [ ] `01-oltp/sql/01_revision_3fn.sql` y notas de la revisión de normalización
- [ ] `01-oltp/fuentes-externas/ubicaciones.csv`
- [ ] `01-oltp/fuentes-externas/actividades.csv`
- [ ] `01-oltp/fuentes-externas/feriados_ecuador.json` (2024 a 2027)
- [ ] `01-oltp/fuentes-externas/tipos_cambio.json` (enero 2024 a diciembre 2026)
- [ ] `01-oltp/generador/` scripts que generan la historia, el volumen y los datos sucios
- [ ] `01-oltp/calidad_de_datos.md` con los conteos de cada problema S1 a S7
- [ ] `01-oltp/sql/04_roles_oltp.sql` (rol de solo lectura para el ETL con su política RLS)
- [ ] `01-oltp/sql/05_cambios_para_historico.sql`
- [ ] Sección del documento: introducción, negocio y fuente OLTP
- [ ] Documento general consolidado en APA (Word y PDF)
- [ ] Tu bitácora final

## 4. Entregas para el equipo

| Fecha | Qué | Para quién |
|---|---|---|
| 13 dic | Fuentes externas (dos CSV y dos JSON) | Bryan |
| 20 dic | Generador de la base poblada | Bryan |
| 23 dic | Rol de lectura del ETL con su política RLS | Bryan |
| 27 dic | Script de cambios para histórico | Bryan |
| 3 ene | Plantilla del documento general con las secciones vacías ya puestas | Todos |

## 5. Paso a paso

### Semana 1 · Repasar la base y fuentes externas

1. **Instalar y crear la base.** PostgreSQL 17, pgAdmin y Git. Crea `wellhub` con
   `01-oltp/base/00_crear_todo.sql` (pasos en `docs/07_herramientas.md`) y cuenta las filas
   de cada tabla.
2. **Repasar el negocio.** Relee `01-oltp/referencia/resumen_modelo_wellhub.md` y mira qué
   tienen los datos de prueba: rango de fechas, ciudades, monedas de `plan_sede`, qué tablas
   quedan vacías (`pago_partner`).
3. **Revisar la 3FN.** En `01_revision_3fn.sql` escribe consultas que comprueben que no hay
   dependencias raras (por ejemplo, que en `checkin` no se pueda llegar a dos usuarios
   distintos). Anota también las redundancias que el Parcial 1 dejó a propósito
   (`tarifa_aplicada`, totales de pago) y por qué no rompen la 3FN.
   *Aprendes:* dependencias funcionales, 2FN y 3FN (repaso de BD I).
4. **Fuentes externas.**
   - `ubicaciones.csv`: `alias,ciudad,provincia,pais_codigo,pais,region`. Una fila por cada
     forma de escribir una ciudad (`GYE`, `guayaquil` → Guayaquil, Guayas, EC, Ecuador,
     Costa). Incluye las nueve ciudades del negocio y las variantes que vas a meter en S1.
   - `actividades.csv`: `alias,actividad,categoria`. Las clases del negocio (Spinning, Yoga,
     Crossfit, Pilates, Boxeo, Funcional, Natación…) con sus variantes de S2 y una de las cinco
     categorías del contrato.
   - `feriados_ecuador.json`: los feriados nacionales de 2024 a 2027.
   - `tipos_cambio.json`: cuántos USD vale una unidad de PEN, COP, MXN y BRL en cada mes
     (puedes usar valores aproximados reales; anota la fuente).
   *Aprendes:* que un DW integra fuentes de distintos formatos (característica "integrado" de Inmon).
5. **Pull request** con las fuentes externas a `main` (avísale a Bryan).

### Semana 2 · Historia, volumen y datos sucios

6. **Diseñar el generador** (`01-oltp/generador/`). Lo más simple es partir del
   `seed/01_datos_prueba.sql` del Parcial 1 y extenderlo en SQL con `generate_series`, como
   ya lo hicimos; Python es opcional. Primero escribe en `generador/README.md` qué genera,
   cuántas filas (tabla de volumen del contrato) y con qué reglas.
   - Historia de **enero 2024 a noviembre 2026**: empresas que se van sumando mes a mes,
     usuarios que se registran después de su empresa, suscripciones que empiezan después del
     alta del usuario, algunos cambios de plan.
   - Forma de negocio real: más check-ins en enero y de lunes a jueves, menos en diciembre y
     domingos; más visitas temprano en la mañana y después del trabajo.
   - Tres vigencias de tarifa en `plan_sede` (2024, 2025 y desde abril 2026) y tarifas en la
     moneda del país de la sede, con montos coherentes con esa moneda.
   - Cobros mensuales de cada suscripción activa en `pago_suscripcion`.
   - Respeta las restricciones del Parcial 1 (están en el contrato, sección 2).
   - **Semilla fija** (`setseed`) para que a todos les salgan los mismos datos.
   *Aprendes:* datos sintéticos, integridad referencial y orden de carga (padres antes que hijos).
7. **Datos sucios** S1 a S7 del contrato. Lleva la cuenta de cuántos de cada uno generaste.
   Ojo: S5 (empresa duplicada) tiene que pasar el `UNIQUE` del Parcial 1, por eso el RUC
   duplicado va con guion o espacio.
8. **Cargar y verificar.** Ejecuta, cuenta filas y revisa que no haya errores de
   restricciones. El volcado de un millón de check-ins pesa demasiado para GitHub: se sube el
   generador, no el volcado.
9. **Pull request** con el generador (avísale a Bryan).

### Semana 3 · Calidad, seguridad e histórico

10. **`calidad_de_datos.md`**: una tabla con cada problema, cuántos registros lo tienen y la
    consulta SQL que lo detecta. Es lo que Bryan usa para comprobar su limpieza.
11. **`04_roles_oltp.sql`**: el rol `rol_etl_lectura_oltp` con solo `SELECT` sobre el esquema
    `wellhub`, una política `p_etl_lectura` (`FOR SELECT ... USING (true)`) en cada tabla con
    RLS, y el usuario `etl_pentaho`. Prueba que vea todas las filas y que no pueda hacer
    `INSERT`.
    *Aprendes:* autorización, mínimo privilegio y RLS; sin la política el ETL vería cero filas.
12. **`05_cambios_para_historico.sql`**: unos 30 usuarios pasan a `SUSPENDIDO`, 3 empresas
    a `SUSPENDIDA`, los planes `GOLD` y `DIAMOND` suben su `precio_base` un 8 % y 10 sedes
    pasan a `CERRADA`. Agrega también los datos de diciembre 2026 (unos 30 000 check-ins,
    reservas y los cobros del mes) para probar la carga incremental.
    *Aprendes:* por qué el DW guarda historia y el OLTP no (característica "variante en el tiempo").
13. **Plantilla del documento general**: parte de `docs/plantillas/Plantilla_APA7_Documento.docx`,
    pon portada, índice y los títulos de cada sección con el nombre del responsable.

### Semana 4 · Documento general

14. Escribe tu sección (introducción, negocio, fuente OLTP, volumen, calidad de datos).
15. Recibe las secciones de Allan, Bryan y Jeremy, pégalas en la plantilla y revisa que todo
    siga el formato APA: numeración continua de tablas y figuras, referencias unidas en una
    sola lista y el mismo tono en todo el documento.
16. Exporta a PDF. Tu bitácora final.

## 6. Avanzar sin esperar a nadie

Tú estás al principio de la cadena: no dependes de nadie. Lo único que esperas son las
secciones del documento en la semana 4; mientras tanto deja lista la plantilla.

## 7. Capturas que vas a necesitar

- Conteo de filas por tabla antes y después del generador.
- Check-ins por mes (para mostrar la historia y la temporada).
- Ejemplo de datos sucios (consulta que muestre la empresa duplicada o las ciudades mal escritas).
- El rol del ETL viendo todas las filas y rechazando un `INSERT`.
- Resultado del script de cambios (antes y después de un usuario o un plan).

## 8. Ideas para tus decisiones técnicas (bitácora)

- Por qué ese volumen y ese rango de fechas.
- Cómo hiciste que los datos sintéticos respetaran las restricciones del Parcial 1.
- Por qué la semilla fija.
- Qué tipo de suciedad elegiste y por qué es realista en un negocio como Wellhub.
- Por qué una política RLS para el ETL y no `BYPASSRLS`.
