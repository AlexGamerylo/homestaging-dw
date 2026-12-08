# 01 · Inteligencia de Negocios (BI)

**Archivo:** `09_Inteligencia_de_Negocios.pptx.pdf` · 21 láminas
**Subtítulo:** Del dato a la decisión: conceptos, beneficios y BI en la era de la IA

**Objetivo de la clase:** entender qué es la inteligencia de negocios, qué beneficios trae y cuándo una organización la necesita.

---

## 1. Fundamentos

### Pirámide DIKW (del dato a la sabiduría)
| Nivel | Qué es | Ejemplo |
|---|---|---|
| **Dato** | Representación simbólica de un atributo | «1520» |
| **Información** | Datos organizados y con contexto | «Ventas de enero en Guayaquil: $1.520» |
| **Conocimiento** | Información interpretada con experiencia | «Las ventas caen cada enero tras las fiestas» |
| **Sabiduría** | Usar el conocimiento para decidir | «Lanzar una promoción la primera semana de enero» |

### ¿Por qué surge el BI?
Las empresas necesitan sacar los datos de sus sistemas, convertirlos en información y repartirla por toda la cadena de valor. El BI es la **evolución de los DSS (Decision Support Systems)**.

Flujo: **Datos operativos** (ERP, CRM, Excel) → **Transformación** (integración, limpieza, modelado) → **Información** (reportes, KPIs, tableros) → **Decisión**.

### Línea de tiempo
- **1958** – Hans Peter Luhn (IBM) acuña el término en *«A Business Intelligence System»*.
- **1989** – Howard Dresner (Gartner) da la definición formal.
- **1990s** – Inmon y Kimball formalizan el data warehouse y el modelado dimensional.
- **2010s** – BI de autoservicio: Tableau, Qlik, Power BI (2015).
- **2020s** – Nube y lakehouse: Snowflake, Databricks, BigQuery, Microsoft Fabric (2023).
- **2025–26** – IA generativa y agentes que consultan modelos semánticos en lenguaje natural.

### Definiciones
- **Luhn (1958):** habilidad de captar las relaciones entre hechos para guiar acciones hacia una meta.
- **Dresner (1989):** conceptos y métodos para mejorar decisiones con sistemas basados en hechos.
- **Definición de trabajo (Josep Curto, UOC):** BI es el conjunto de metodologías, aplicaciones, prácticas y capacidades para crear y administrar información que permite a los usuarios tomar mejores decisiones.

## 2. Arquitectura y tecnologías

**Capas de un sistema BI:**
1. **Fuentes:** ERP, CRM, bases transaccionales, Excel, APIs, IoT.
2. **Integración:** ETL/ELT, limpieza y calidad, carga programada.
3. **Almacenamiento:** data warehouse, data marts, data lakehouse.
4. **Modelo y análisis:** OLAP, modelo dimensional, modelo semántico, KPIs y medidas.
5. **Consumo:** reportes, dashboards, preguntas en lenguaje natural.

> **ETL** = Extract, Transform, Load. **ELT** = se carga primero y se transforma dentro del almacén (lo habitual en la nube).

**Tecnologías bajo el «paraguas» del BI:**
- *Datos:* data warehouse, ETL/ELT, calidad de datos.
- *Análisis:* OLAP, minería de datos, análisis predictivo, previsiones.
- *Visualización:* reporting, dashboards, análisis visual, cuadro de mando.
- *Gestión:* cuadro de mando integral, gestión del rendimiento, reglas de negocio.

## 3. Beneficios

**Círculo virtuoso:** Datos → Información → Conocimiento → Decisiones → Resultados → (nuevos datos).

**Seis beneficios:**
- **Visión única:** una versión única, histórica y de calidad de la información.
- **Métricas clave:** crear y mantener **KPI** (Key Performance Indicators) y **KGI** (Key Goal Indicators).
- **Resumen y detalle:** ver datos agregados y bajar al detalle.
- **TI + negocio:** acerca a TI y al resto de la organización.
- **Documentación:** se entienden mejor los sistemas de información.
- **Competitividad:** acceso más rápido y decisiones más ágiles.

**Impacto en la operación (CUAED-UNAM):** mejora la toma de decisiones, facilita compartir información, permite análisis en tiempo real, ayuda a conocer el negocio, reduce cuellos de botella e identifica desperdicios.

## 4. ¿Cuándo es necesario el BI? — 8 señales
1. Se decide por **intuición**, sin datos.
2. **Mala calidad de datos** (errores, inconsistencias).
3. **«Excel caos»:** hojas de cálculo como repositorio corporativo.
4. **Cruces lentos** entre departamentos.
5. **Silos de información.**
6. **Marketing ineficaz** por mala información base.
7. **Masa crítica de datos:** demasiados para analizarlos a mano.
8. **Procesos manuales** de extracción y distribución.

### Las preguntas que responde el BI (de menor a mayor valor y complejidad)
| Pregunta | Tipo de analítica | Herramienta típica |
|---|---|---|
| ¿Qué pasó? | Descriptiva | Reportes históricos |
| ¿Qué pasa ahora? | Monitoreo | Dashboards en tiempo real |
| ¿Por qué pasó? | Diagnóstica | OLAP, drill-down |
| ¿Qué pasará? | Predictiva | Modelos y previsiones |
| ¿Qué debemos hacer? | Prescriptiva | Optimización e IA (extensión actual) |

## 5. El BI hoy (2025–2026)

**Seis tendencias:** BI de autoservicio · nube y lakehouse · ELT y tiempo real · modelo semántico gobernado · IA generativa y agentes (ej. Copilot en Power BI) · gobierno y ética de datos (en Ecuador: **Ley Orgánica de Protección de Datos Personales**).

**Herramientas del mercado:**
| Herramienta | Proveedor | Destaca por |
|---|---|---|
| Power BI / Fabric | Microsoft | Integración con Excel/Office, DAX, Copilot |
| Tableau | Salesforce | Visualización exploratoria |
| Qlik Sense | Qlik | Motor asociativo |
| Looker | Google Cloud | Modelo semántico LookML sobre BigQuery |
| Amazon QuickSight (Quick Suite) | AWS | Dashboards en AWS con IA |
| Superset · Metabase | Código abierto | Gratis, ideal para aprender y pymes |

En las prácticas del curso se usa **Power BI Desktop** (gratuito).

## Ideas clave
- El BI transforma datos en información y conocimiento para decidir mejor.
- Su núcleo técnico sigue siendo el **data warehouse** y el **modelo dimensional**.
- Se justifica cuando hay decisiones intuitivas, silos o demasiado volumen para análisis manual.
- La IA potencia el BI, pero depende de datos de calidad y métricas bien gobernadas.

**Para discutir (lámina 20):** piensa en una organización que conozcas: ¿cuáles de las 8 señales presenta y qué pregunta del BI respondería primero?

**Referencias:** Curto Díaz (UOC); Luhn (1958); Inmon (2005); Kimball y Ross (2013); CUAED-UNAM; Microsoft Learn.
