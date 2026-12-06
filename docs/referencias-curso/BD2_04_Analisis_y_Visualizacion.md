# 04 · Análisis y Visualización de Datos

**Archivo:** `Analisis_y_Visualizacion_de_Datos.pdf` · 29 láminas
**Contexto:** parte de Inteligencia de Negocios (BI)

**Objetivos:** conceptualizar el análisis de datos, ver qué es la minería de datos y sus fases, qué es el análisis predictivo (Parte 1); qué es la visualización de datos, por qué hace falta y qué implica su ciencia (Parte 2).

---

## Parte 1 · Análisis de datos

### ¿Qué es?
Un **subconjunto del BI** que usa técnicas matemáticas, estadísticas y de modelado para **extraer conocimiento de los datos**. Es un servicio **«compartido»**: se usa en todos los niveles del BI (consultas e informes, monitoreo y alertas, visualización).
Lo que los gerentes quieren: información procesable sobre lo que pasa hoy y prever problemas u oportunidades.

**Espectro del conocimiento:** **Descubrimiento** (características, relaciones, tendencias) → **Explicación** (cómo y por qué) → **Predicción** (eventos futuros).

### Explicativo vs. predictivo
| | Análisis explicativo | Análisis predictivo |
|---|---|---|
| Tiempo | Pasado y presente | Futuro |
| Qué hace | Descubre y explica relaciones; formula y prueba hipótesis | Predice resultados con alta precisión mediante modelos avanzados |
| Ejemplo | ¿Cómo se relacionan las ventas pasadas con las promociones? | ¿Cuánto venderemos el próximo mes con tal promoción? |

Trabajan juntos: el predictivo usa al explicativo como trampolín.

**Evolución:** análisis estadístico → análisis dimensional (OLAP) → minería de datos → **análisis predictivo** (estado actual).

## Minería de datos
Análisis de cantidades masivas de datos en tres pasos: **Descubrir** (patrones ocultos) → **Modelar** (modelos que simulan y explican) → **Decidir** (apoyar decisiones). Se enfoca en el **descubrimiento y la explicación**.

**Pirámide datos → información → conocimiento:**
- *Datos:* reportes gerenciales, OLTP, BD operacional (bajo procesamiento).
- *Información:* minería, OLAP, data warehouse, DSS.
- *Conocimiento:* minería de datos y análisis predictivo (alto procesamiento).

**Dominios:** banca, seguros, marketing, comercio minorista, finanzas, atención médica.

### Las 4 fases de la minería de datos
1. **Preparación de datos:** identificar, limpiar e integrar el conjunto de datos.
2. **Análisis y clasificación:** clasificación, agrupamiento y secuencias, análisis de vínculos, tendencias y desviaciones.
3. **Adquisición de conocimiento:** elegir y aplicar algoritmos — redes neuronales, lógica inductiva, árboles de decisión, clustering, árbol de regresión, vecino más cercano, visualización.
4. **Pronóstico:** modelado, pronóstico, predicción.

## Análisis predictivo
Uso de herramientas matemáticas, estadísticas y de modelado avanzadas para **predecir resultados comerciales futuros** con alta precisión. Recibe mucho marketing y los proveedores usan el término para cosas muy distintas.

- **Minería:** responde el «cómo» y el «qué» del pasado.
- **Predictivo:** crea **modelos procesables** para el futuro.

**Orígenes:** banca y tarjetas de crédito (¿qué límite de crédito dar?, ¿qué ofertas aceptará?, ¿cuándo enviarlas?). **Impulso de las redes sociales:** anuncios dirigidos (Google), fidelización (aerolíneas, tarjetas de afinidad), perfilar clientes.

**Cómo construye modelos:** algoritmos matemáticos y estadísticos, redes neuronales, IA y otras herramientas. Cada algoritmo sirve para cierto tipo de problema; hoy las herramientas prueban varios automáticamente para hallar el óptimo.

**Aplicaciones:** relaciones con clientes, servicio al cliente, retención, **detección de fraudes**, marketing dirigido, precios optimizados.
**Valor:** optimiza procesos, identifica problemas ocultos, anticipa problemas/oportunidades. **No es la «salsa secreta»:** hay que medir su retorno de inversión.

## Parte 2 · Visualización de datos

### ¿Qué es?
El proceso de **abstraer los datos en una representación visual** que mejore su comprensión. Objetivo: ver rápido el panorama general — **tendencias, patrones y relaciones**. «Una imagen vale más que mil palabras»: nadie entiende tablas de millones de filas.

**Técnicas:** circular, líneas, barras, burbujas, mapa de burbujas, anillos, dispersión, Gantt, mapa de calor, histograma, series temporales, pasos, cascada…

### ¿Por qué hace falta?
Lo que cambió la visualización fue el **Big Data** y el **BI**. «Nos estamos ahogando en datos»: el problema real es que las personas no pueden entender tanto dato tan rápido.

### La ciencia de la visualización
Nace de las **ciencias cognitivas** (cómo el cerebro recibe y procesa información). Es multidisciplinaria: lingüística, neurociencia, neurología, psicología, filosofía, antropología.

**Ejercicio de los balones:** casi todos cuentan más rápido en el panel con objetos **agrupados** → agrupar acelera la comprensión.

Una buena visualización es arte y ciencia:
- **Forma:** usar la construcción visual adecuada.
- **Función:** aplicar las transformaciones de datos correctas.

**Como disciplina** usa reconocimiento de patrones, conciencia espacial (tamaño, orientación) y estética (formas y colores).

**5 características para transmitir significado:** **forma, color, tamaño, posición, agrupación/orden.**

## Ideas clave
- El análisis va de **descubrir → explicar → predecir** y es un servicio compartido en todo el BI.
- La minería tiene 4 fases: preparación, análisis, adquisición de conocimiento y pronóstico.
- El predictivo crea modelos procesables; su valor se mide por su retorno.
- La visualización aprovecha cómo el cerebro procesa lo visual.
