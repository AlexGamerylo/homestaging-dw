# Instrucciones · Mateo Chávez

**Rol:** responsable de la fuente de datos (OLTP), del volumen de datos y del documento general.
**Rama:** `mateo-chavez`

## 1. Tu parte en el proyecto

Todo el data warehouse depende de los datos de origen. Tú preparas la base `HomeStaging`
para que tenga historia suficiente (casi cinco años de operación), datos sucios realistas
para que el ETL tenga qué limpiar y dos fuentes externas. También preparas los cambios que
permiten demostrar el manejo de históricos. Al final juntas las secciones de todos en el
documento general con formato APA.

No estuviste en el proyecto de BD I, así que la primera semana incluye conocer la base: es
una ventaja, porque la revisas con ojos nuevos.

## 2. Tus carpetas

- `01-oltp/` (todo)
- `05-documentacion/` (el documento general consolidado)
- `05-documentacion/secciones/01_02_oltp_Chavez.docx` (tu sección)
- `05-documentacion/capturas/mateo/`
- `equipo/mateo-chavez/bitacora.md`

## 3. Lo que entregas

- [ ] `01-oltp/sql/01_revision_3fn.sql` y notas de la revisión de normalización
- [ ] `01-oltp/fuentes-externas/ubicaciones_ecuador.csv`
- [ ] `01-oltp/fuentes-externas/feriados_ecuador.json` (2022 a 2027)
- [ ] `01-oltp/generador/` script en Python que genera el volumen con datos sucios
- [ ] `01-oltp/base/HomeStaging_Volumen.sql` (volcado con el volumen; si pesa más de 50 MB, solo el generador)
- [ ] `01-oltp/calidad_de_datos.md` con los conteos de cada problema S1 a S7
- [ ] `01-oltp/sql/04_roles_oltp.sql` (rol de solo lectura para el ETL)
- [ ] `01-oltp/sql/05_cambios_para_historico.sql`
- [ ] Sección del documento: introducción, negocio y fuente OLTP
- [ ] Documento general consolidado en APA (Word y PDF)
- [ ] Tu bitácora final

## 4. Entregas para el equipo

| Fecha | Qué | Para quién |
|---|---|---|
| 13 dic | Fuentes externas (CSV y JSON) | Bryan |
| 20 dic | Base poblada con volumen | Bryan |
| 27 dic | Script de cambios para histórico | Bryan |
| 3 ene | Plantilla del documento general con las secciones vacías ya puestas | Todos |

## 5. Paso a paso

### Semana 1 · Conocer la base y fuentes externas

1. **Instalar y restaurar.** PostgreSQL 17, pgAdmin, Python y Git. Restaura
   `HomeStaging_Backup_Inserts.sql` y cuenta las filas de cada tabla.
   *Aprendes:* cómo está armado un volcado de `pg_dump`.
2. **Leer el negocio.** Lee `01-oltp/referencia/01_Descripcion_y_Modelo_de_Negocio.md` y el
   diccionario de datos. Dibuja a mano o en draw.io las 11 tablas y sus relaciones.
3. **Revisar la 3FN.** En `01_revision_3fn.sql` escribe consultas que comprueben que no hay
   dependencias raras (por ejemplo, que la ciudad del cliente no dependa de otra columna que
   no sea su clave). Anota lo que encuentres: si algo no está en 3FN, se documenta, no se
   rediseña la base.
   *Aprendes:* dependencias funcionales, 2FN y 3FN (repaso de BD I).
4. **Fuentes externas.**
   - `ubicaciones_ecuador.csv`: columnas `alias,ciudad,provincia,region`. Una fila por cada
     forma de escribir una ciudad (`Gye`, `guayaquil` → Guayaquil, Guayas, Costa). Incluye
     todas las ciudades del negocio (Guayaquil, Samborondón, Durán, Quito, Cuenca, Manta,
     Salinas) y algunas más.
   - `feriados_ecuador.json`: los feriados nacionales de 2022 a 2027 en el formato del contrato.
   *Aprendes:* que un DW integra fuentes de distintos formatos (característica "integrado" de Inmon).
5. **Pull request** con las fuentes externas a `main` (avísale a Bryan).

### Semana 2 · Volumen de datos

6. **Diseñar el generador** (`01-oltp/generador/generar_datos.py`, con `faker` en español y
   `psycopg`). Primero escribe en `generador/README.md` qué genera, cuántas filas y con qué reglas.
   - Respeta los triggers de BD I: fechas en orden (solicitud ≤ visita ≤ inicio ≤ fin) y pagos
     que no superen el costo del proyecto.
   - Haz que los datos tengan forma de negocio real: más proyectos en ciertos meses, clientes
     inmobiliarios que repiten, servicios con precios que suben un poco cada año.
   - Usa una **semilla fija** (`random.seed(2026)`) para que cualquiera obtenga los mismos datos.
   *Aprendes:* datos sintéticos, integridad referencial y orden de carga (padres antes que hijos).
7. **Datos sucios** S1 a S7 del contrato, en unos 5 % de los registros. Lleva la cuenta de
   cuántos de cada uno generaste.
8. **Cargar y verificar.** Ejecuta, cuenta filas, revisa que no haya errores de triggers.
   Saca el volcado: `pg_dump -U postgres -d HomeStaging --inserts -f 01-oltp/base/HomeStaging_Volumen.sql`.
9. **Pull request** con la base poblada (avísale a Bryan).

### Semana 3 · Calidad, seguridad e histórico

10. **`calidad_de_datos.md`**: una tabla con cada problema, cuántos registros lo tienen y la
    consulta SQL que lo detecta. Es lo que Bryan usa para comprobar su limpieza.
11. **`04_roles_oltp.sql`**: el rol `rol_etl_lectura_oltp` con solo `SELECT` y el usuario
    `etl_pentaho`. Prueba que no pueda hacer `INSERT`.
    *Aprendes:* autorización, mínimo privilegio (seguridad, BD II).
12. **`05_cambios_para_historico.sql`**: unos 20 clientes cambian de tipo, 15 de ciudad, 5
    servicios suben el precio base un 8 % y 3 diseñadoras cambian su tarifa. Agrega
    también unos 200 proyectos nuevos de diciembre 2026, para probar la carga incremental.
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
- Ejemplo de datos sucios (consulta que muestre los clientes duplicados).
- Prueba del rol de solo lectura rechazando un `INSERT`.
- Resultado del script de cambios (antes y después de un cliente).

## 8. Ideas para tus decisiones técnicas (bitácora)

- Por qué ese volumen y ese rango de fechas.
- Cómo hiciste que los datos sintéticos respetaran los triggers.
- Por qué la semilla fija.
- Qué tipo de suciedad elegiste y por qué es realista.
