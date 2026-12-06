# 02 · Data Warehouse (Almacén de datos)

**Archivo:** `10_Data Warehouse.pdf` · 44 láminas
**Subtítulo:** Almacenes de datos: fundamentos, arquitectura y análisis OLAP

**Objetivo:** entender qué es un almacén de datos, cómo es su arquitectura y cómo se explota con herramientas OLAP.

---

## 1. Introducción y motivación
- La tecnología avanza por I+D en hardware y software, pero se orienta a lo que **los usuarios necesitan resolver**.
- Hoy los SGBD son eficientes y robustos, y soportan las funciones básicas: son los **sistemas operacionales (OLTP)**. Las empresas acumulan mucha información histórica.
- Evolución: primero **sistemas de información para la gestión** → después **sistemas para la toma de decisiones** (analizar, prever, decidir).
- **Motivación del DW:** tener sistemas de apoyo a la decisión (**DSS**) y bases que permitan extraer conocimiento de la historia. **Objetivos:** analizar la organización, prever su evolución y diseñar estrategias.
- **Avances que lo hicieron posible:** paralelismo, VLDB (bases muy grandes), arquitecturas de 64 bits, índices bitmap y de unión, sistemas abiertos, herramientas de carga y de análisis; hoy, **nube, almacenamiento columnar y MPP**.

## 2. ¿Qué es un almacén de datos?
> **Inmon:** «Colección de datos **orientada a temas, integrada, no volátil y variante en el tiempo**, organizada para apoyar las necesidades de la administración.»
>
> **Informix:** «Un data warehouse no es un producto que se compra, sino un concepto que debe construirse.»

DW = almacén de datos (AD). Es una BD con un **objetivo de explotación distinto**: OLTP está orientado al proceso; el DW, al análisis.

### Las 4 características (¡pregunta típica de examen!)
| Característica | Significado | Ejemplo de la clase |
|---|---|---|
| **Orientado a temas** | Se organiza por la información relevante (ventas, compras), no por procesos/aplicaciones | Las apps de ahorros, préstamos, seguros… → un tema: «información financiera de clientes» |
| **Integrado** | Unifica datos de varios sistemas y fuentes externas, resolviendo formatos, códigos y unidades | Sexo: `M/F`, `1/0`, `Hombre/Mujer` → en el DW un solo formato `M/F` |
| **Variable en el tiempo** | Los datos corresponden a periodos; se guardan como **snapshots** | Enero, febrero, marzo… Un DW cubre típicamente **2–10 años** |
| **No volátil** | No se actualiza: solo se **carga** y se **consulta** | OLTP usa INSERT/UPDATE/DELETE/SELECT; el DW solo SELECT + cargas periódicas |

**Objetivo último:** integrar los datos corporativos en un único repositorio para consultas, informes y análisis. Une **técnicas de bases de datos** + **técnicas de análisis de datos**.

**Ventajas:** rentabilidad de la inversión, más competitividad, más productividad de los directivos.
**Problemas:** se subestima el esfuerzo de diseño y los recursos de carga/almacenamiento; los requisitos crecen sin parar; privacidad de datos.

### OLTP vs. DW
| Aspecto | OLTP | DW |
|---|---|---|
| Datos | Actuales | Históricos |
| Detalle | Detalle | Detalle + agregados |
| Tamaño | Mediano | Grande |
| Dinámica | Actualizables | Estáticos (solo carga) |
| Procesos | Repetitivos, previsibles | No previsibles |
| N.º transacciones | Elevado | Bajo/medio |
| Tiempo de respuesta | Segundos | Segundos a horas |
| Orientación | Procesos | Información relevante |
| Decisiones | Diarias | Estratégicas |
| Usuarios | Muchos (administrativos) | Directivos y analistas |

## 3. Arquitectura
**Fuentes** (datos operacionales) → **Gestor de carga (ETL)** → **área intermedia (staging)** → **Almacén** (metadatos, datos de detalle, datos agregados) administrado por el **gestor del AD** y el **gestor de consultas** → **Herramientas**: consultas e informes, OLAP, EIS/dashboards, minería de datos.

### Proceso ETL (gestor de carga)
1. **Extracción** de fuentes operacionales y externas.
2. **Transformación:** limpieza, estandarización e integración.
3. **Carga inicial:** ordenación, agregaciones, índices.
4. **Refresco:** propaga periódicamente los cambios.

> ETL = extracción, transformación y carga. ETT = extracción, transformación y **transporte**. En la nube se usa **ELT** (primero carga, luego transforma).

### Otros componentes
- **Gestor del AD:** agregaciones, vistas, índices, backups (lo provee el fabricante).
- **Gestor de consultas:** ejecuta las consultas.
- **Metadatos:** documentación del origen, descripción y nivel de agregación de los datos.
- **Herramientas de consulta:** informes, OLAP, minería, EIS (sistemas para ejecutivos).

### MOLAP vs. ROLAP
- **MOLAP:** SGBD multidimensional propio (ej. Oracle Essbase, cubos de SQL Server Analysis Services).
- **ROLAP:** SGBD relacional + herramienta OLAP encima (ej. MicroStrategy sobre Oracle/SQL Server/PostgreSQL).
- **HOLAP:** combina ambos. Hoy predominan motores **columnares en la nube** con modelos semánticos (Power BI).

### Data mart
Subconjunto del almacén para **un departamento**; menos detalle y más agregados.
- **Top-down (Inmon):** primero el DW corporativo y luego los data marts.
- **Bottom-up (Kimball):** primero los data marts y luego se integran en el DW.

## 4. Explotación con OLAP
**OLAP = On-Line Analytical Processing**: visión **multidimensional** de los datos.

**Ejemplo guía — cadena de supermercados:** se analizan las ventas diarias de cada producto en cada almacén. Registro: «Coca-Cola 330 ml, Almacén n.º 1, 12/01/2026, 50 unidades, $35». **Granularidad:** ventas diarias por producto y almacén (no cada ticket).

### Modelo en estrella
- **Hecho** (centro): VENTAS, con **medidas** `importe` y `unidades`.
- **Dimensiones** (puntas): Producto, Tiempo (día), Almacén.
- Representación en **estrella** (hecho al centro) o en **cubo** (hecho en cada celda, dimensiones en los ejes). Con 4+ dimensiones → **hipercubo**.

### Atributos de dimensión y jerarquías
- Producto: nro_producto → tipo / categoría → departamento (+ descripción, marca).
- Tiempo: día → mes → trimestre → año (+ día de la semana).
- Almacén: nro_almacén → ciudad → región (+ nombre, tipo).
- El **identificador** de cada dimensión es la clave primaria de su tabla (en ROLAP); sus valores son las **instancias**.
- Las jerarquías se basan en **dependencias funcionales** (detalle → agregado).

### Terminología
| Término | Qué es | Ejemplo |
|---|---|---|
| Hecho | Actividad que se analiza | Ventas |
| Dimensiones | Caracterizan la actividad | Producto, Tiempo, Almacén |
| Medidas | Indicadores del hecho | importe, unidades |
| Atributos de dimensión | Información descriptiva | Marca, Mes, Ciudad |

**Para qué sirven los atributos:** **selección** (filtrar, ej. tipo = "gran superficie"), **agrupación** (nivel de detalle, ej. nro_almacén), **descripción** (ej. nombre) y **navegación** (jerarquías).

### Operaciones OLAP
| Operación | Qué hace | Ejemplo |
|---|---|---|
| **Roll-up** | Sube en la jerarquía y agrega | mes → trimestre |
| **Drill-down** | Baja y detalla | año → mes |
| **Slice** | Fija un valor de una dimensión | solo 2026 |
| **Dice** | Restringe varias dimensiones | 2026 + Costa + Bebidas |
| **Pivot** | Rota los ejes | ver desde otro ángulo |

### De la consulta OLAP a SQL (ROLAP)
Una consulta = **medidas** sobre un **hecho**, **parametrizadas** por atributos de dimensión y **restringidas** por condiciones.

«Importe total de ventas de este año, departamento Bebidas, por trimestre y categoría»:
```sql
SELECT P.categoria, T.trimestre, SUM(V.importe)
FROM Ventas V, Tiempo T, Producto P
WHERE V.nro_producto = P.nro_producto
  AND V.fecha = T.fecha
  AND P.departamento = 'Bebidas'
  AND T.anio = EXTRACT(YEAR FROM CURRENT_DATE)
GROUP BY T.trimestre, P.categoria;
```
Almacén no aparece → se suma sobre todos los almacenes.

## 5. El DW hoy
- **DW en la nube:** Snowflake, BigQuery, Redshift, Fabric (pago por uso).
- **ELT en vez de ETL** (ej. con dbt).
- **Data lake y lakehouse** (Databricks, Fabric).
- **El modelado dimensional sigue vigente.**
- **Casi tiempo real** con streaming.
- **Autoservicio e IA** (consultas en lenguaje natural en Power BI).

## Ideas clave
- DW = colección **orientada a temas, integrada, variable en el tiempo y no volátil**.
- Arquitectura: fuentes + ETL + almacén (detalle, agregados, metadatos) + herramientas.
- OLAP presenta hechos, medidas y dimensiones con jerarquías; cada consulta se traduce a SQL sobre la estrella.

**Actividad (lámina 43):** diseñar el esquema en estrella para analizar **matrículas de una universidad**: hecho, medidas, dimensiones y una jerarquía por dimensión.

**Referencias:** Inmon (2005); Kimball y Ross (2013); Connolly y Begg (2015).
