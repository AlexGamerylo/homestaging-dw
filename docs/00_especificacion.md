# Especificación Técnica: Implementación y Consumo de un Data Warehouse

## 1. Objetivo General
Diseñar, implementar y consumir un Data Warehouse (DW) a través de una aplicación interactiva que facilite el análisis histórico y la toma de decisiones estratégicas.

## 2. Contexto y Alcance
* **Base de datos origen (OLTP):** Se parte de un modelo de negocio existente (base de datos relacional normalizada y revisada).
* **Poblado de datos:** La base de datos OLTP debe poblarse con un volumen de datos adecuado (se permite usar datos sintéticos generados con IA y fuentes de diversos tipos si se desea).
* **Arquitectura destino (OLAP):** Construir un Data Warehouse que integre, consolide y organice la información bajo un modelo dimensional (estrella o copo de nieve).
* **Capa de presentación:** Desarrollar una aplicación (web, móvil o de escritorio) que consuma el DW para realizar consultas, generar reportes y visualizar dashboards con indicadores clave del negocio (KPIs).

---

## 3. Requerimientos Técnicos y Criterios de Calidad

### Fase 1: Diseño Dimensional del Data Warehouse
* Seleccionar y diseñar el modelo dimensional adecuado para el negocio (**modelo estrella** o **copo de nieve**).
* Identificar claramente las **tablas de hechos** y las **dimensiones** relevantes.
* **Criterios de calidad:**
  * Grano de la tabla de hechos claramente definido.
  * Dimensiones estructuradas con sus respectivas jerarquías (por ejemplo, jerarquía en `dim_tiempo`).
  * Justificación técnica documentada del modelo elegido, el hecho y las dimensiones.

### Fase 2: Implementación Física del Data Warehouse
* Crear la estructura física del DW y poblarla correctamente.
* **Criterios de calidad:**
  * Estructura física completamente operativa.
  * Volumen de datos adecuado para realizar análisis realistas.
  * Integridad referencial garantizada mediante claves foráneas.
  * Uso justificado de índices en las tablas de hechos para mejorar el rendimiento.

### Fase 3: Proceso ETL (Extracción, Transformación y Carga)
* **Extracción:** Obtener los datos desde la base de datos OLTP (y fuentes adicionales si aplica).
* **Transformación:** Aplicar reglas de limpieza de datos, eliminación de duplicados y estandarización.
* **Carga:** Poblar las dimensiones y tablas de hechos en el DW.
* **Criterios de calidad:**
  * Scripts o flujos ETL 100% funcionales.
  * Procesos de limpieza y transformación bien definidos.
  * Manejo adecuado de datos históricos.

### Fase 4: Aplicación Consumidora (BI / Dashboard)
* Desarrollar una interfaz (web, móvil o escritorio) conectada al Data Warehouse.
* **Criterios de calidad:**
  * Consultas SQL optimizadas hacia el DW.
  * Visualización de reportes y dashboards con KPIs clave del negocio (ej. ventas por producto, tendencias, clientes frecuentes, inventarios, etc.).
  * Funcionalidades básicas de filtrado y exploración interactiva de datos.

---

## 4. Entregables y Documentación del Proyecto

### 4.1. Artefactos de Código
1. **Proyecto de transformación (ETL):** Scripts o paquete completo del proceso ETL.
2. **Código fuente de la aplicación:** Repositorio completo de la interfaz consumidora.

### 4.2. Documentación General de Arquitectura
* **Justificación del diseño:** Explicación de la elección del hecho, las dimensiones y el modelo dimensional (estrella/copo de nieve).
* **Documentación del proceso ETL:** Descripción detallada acompañada de capturas de pantalla y las sentencias SQL utilizadas.
* **Guía de la interfaz:** Capturas de pantalla de la aplicación explicando cada vista y los indicadores (KPIs) generados.

### 4.3. Bitácora Técnica por Desarrollador (Registro de Contribución)
Para documentar el trabajo de cada integrante del equipo, se debe mantener una bitácora con las siguientes secciones:
1. **Contribución específica (1 página):** Detalle de los componentes desarrollados (ej. tablas creadas como `dim_cliente` o `fact_ventas`, procesos ETL desarrollados como limpieza de duplicados).
2. **Decisiones técnicas personales (2 páginas):** Justificación de decisiones de diseño y rendimiento (ej. por qué se eligió cierta jerarquía en `dim_tiempo`, por qué se agregó un índice específico en la tabla de hechos), respaldado con capturas de pantalla.
3. **Resolución de problemas (1 página):** Registro de errores específicos encontrados durante el desarrollo, la solución aplicada y el *commit* de Git que lo evidencia.
4. **Resultados del trabajo (1 página):** Demostración del dashboard o KPI que alimentan las tablas desarrolladas y ejemplo de consulta SQL optimizada.

---

## 5. Instrucciones de Trabajo Paso a Paso
> *Nota para el asistente:* Vamos a construir este proyecto de forma iterativa. Ayúdame a avanzar fase por fase (primero el diseño dimensional a partir de mi esquema OLTP, luego la implementación física, después el ETL y finalmente la aplicación y documentación).