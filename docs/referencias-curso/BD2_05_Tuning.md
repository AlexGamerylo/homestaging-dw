# Módulo 11 — Tuning (afinamiento) de bases de datos

> Fuente: diapositivas `01_Tuning_` (fundamentos, beneficios y proceso) y `01_Tuning_2` (tipos de afinamiento).

---

## PARTE 1 — Fundamentos

### 1. Definición
**Tuning (afinamiento):** el arte de **ajustar cada componente** de la base de datos para obtener el **máximo rendimiento posible**.

**Ajuste del rendimiento de la BD:** conjunto de actividades y procedimientos para **reducir el tiempo de respuesta** del sistema,
garantizando que el DBMS procese una consulta en el **mínimo tiempo**. Depende de factores que varían entre entornos y proveedores.

### 2. El rol del DBA
El **Administrador de Base de Datos (DBA)** lidera el área de BD. Funciones:
- Diseñar la BD · Establecer las restricciones de los datos · Establecer las políticas de respaldo · Implementar la BD · Mantenerla operativa.
Se apoya en el **DBMS** y en el lenguaje **SQL**.

> 📌 Dato clave: **el 80 % de las razones por las que aumentan los tiempos de respuesta se deben a un uso inapropiado de las cláusulas de SQL.**

### 3. Secuencia de una consulta al DBMS
1. La aplicación cliente **genera** la consulta → 2. Se **envía** al DBMS (servidor) → 3. El DBMS la **ejecuta** → 4. Envía el **resultado** al cliente.

### 4. ¿Por qué afinar SQL es exigente?
- Requiere conocer los **fundamentos teóricos de la optimización**.
- Hay que pensar en el **tamaño futuro** de la BD (con pocos datos todo es rápido).
- **Depende del producto y versión** (lo recomendable en uno puede ser obsoleto o inexistente en otro).
- Requiere **gran conocimiento de SQL**.

### 5. Los 3 factores que limitan el rendimiento
| CPU | RAM | E/S |
|---|---|---|
| Potencia del procesador | Memoria primaria disponible | Rendimiento de disco y red |

### 6. Lineamientos por componente
| Recurso | Cliente | Servidor |
|---|---|---|
| CPU | La más rápida posible; doble núcleo o más | La más rápida; múltiples procesadores, clúster |
| RAM | La máxima, para evitar *swapping* | La máxima, para evitar *swapping* |
| Almacenamiento | Disco rápido con espacio libre; SSD | Discos múltiples de alta velocidad; **RAID**; SSD |
| Red | Conexión de alta velocidad | Conexión de alta velocidad |
| Sistema operativo | 64 bits, afinado para el cliente | 64 bits, afinado para el servidor |
| Aplicación | **Optimizar el SQL** en la app cliente | **Optimizar el servidor DBMS** |

### 7. Beneficios del afinamiento
1. Mejorar el **tiempo de respuesta** de las aplicaciones en línea.
2. Mejorar el tiempo de los procesos **batch** (no pasar de "h horas").
3. Garantizar la **escalabilidad**.
4. **Reducir la carga** del sistema, liberando recursos.
5. **Evitar compras innecesarias de hardware.**

### 8. Tipos de degradación del rendimiento
Al crecer el volumen de datos, el tiempo de respuesta puede crecer de forma **exponencial** (sin afinar), **lineal**, o mantenerse **controlado** (afinado: cuello de botella controlado).

### 9. ¿Cuándo afinar?
- **Idealmente al escribir** la sentencia SQL.
- Mientras más avanzado el proyecto, **más difícil**: un cambio arrastra otros; en producción, añadir un índice a una tabla de millones de filas es complejo.
- **Costo-beneficio en el ciclo de vida (Diseño → Desarrollo → Pruebas → Producción):** el **costo** de afinar **crece** y el **beneficio disminuye**. Afinar temprano siempre es más rentable.

### 10. Impacto de cada tipo de afinamiento (de mayor a menor mejora posible)
1. **Diseño de la BD**
2. **Afinamiento SQL**
3. Afinamiento del servidor de BD
4. Afinamiento del sistema operativo
5. Afinamiento de la aplicación (sin SQL)
6. Compra de nuevo hardware (la que menos mejora aporta)

### 11. El proceso de afinamiento de SQL (iterativo)
```
Sentencia SQL inicial → Generar plan de ejecución → ¿Se lograron los objetivos?
     Sí → Terminar
     No → Afinar SQL → Formular un nuevo plan de ejecución → (repetir)
```
Acciones para afinar: **añadir o quitar índices, reescribir la sentencia, usar hints, usar paralelismo, generar estadísticas, rediseñar tablas.**

### 12. Condiciones para afinar
- **Volúmenes de datos reales** (con tablas vacías es inútil). Alternativas: probar en ambiente real antes de producción, o un ambiente a escala (**25 % de las tablas grandes y 100 % de las pequeñas**).
- Disponer de la **documentación de los modelos** y conocer los **requisitos**.
- **Si el diseño está mal, el afinamiento puede ser inútil.**
- Aunque el SQL esté afinado, si otros aspectos no lo están, puede no alcanzarse el objetivo.

### 13. Cliente vs. servidor
| Lado del cliente → **Ajuste del rendimiento de SQL** | Lado del servidor → **Ajuste del rendimiento del DBMS** |
|---|---|
| Generar una consulta que devuelva la respuesta correcta en el menor tiempo | El DBMS configurado para responder lo más rápido posible |
| Usar la mínima cantidad de recursos del servidor | Uso óptimo de los recursos existentes |

### 14. Arquitectura básica de un DBMS
Cliente → *SQL query* → **Listener** → **User process** → **Scheduler**, **Lock manager**, **Optimizer** → **SQL cache** y **Data cache** (en RAM) → **I/O process** → archivos de datos / table spaces (en disco) → resultado al cliente.

### 15. Modos de optimización de consultas
Dos principios: (1) elegir el **orden de ejecución** óptimo; (2) elegir los **sitios** a acceder para **minimizar costos de comunicación** (¡clave en BDD!).
| Automática | Manual |
|---|---|
| El DBMS encuentra la ruta más rentable sin intervención | El programador/usuario selecciona y programa la optimización |
| Más deseable para el usuario | Exige más conocimiento técnico |
| Costo: más gastos generales (overhead) en el DBMS | Da más control sobre la ejecución |

### 16. Estadísticas de la BD
Medidas sobre los objetos de la BD (nº de procesadores, velocidad, espacio temporal, nº de filas, etc.) que dan una **instantánea**.
El DBMS las usa para decidir cómo procesar consultas. Las recopila el **DBA manualmente** o el **DBMS automáticamente**.

### 17. Actividad de exposición grupal
Investigar el tuning en: Oracle, MariaDB, SQL Server, DB2, **Cassandra** (el grupo del estudiante, ver módulo 15), MongoDB, Redis.

---

## PARTE 2 — Tipos de tuning

El uso real de la BD sirve para refinar el diseño inicial: suposiciones sobre la carga de trabajo se reemplazan por **patrones de uso observados**;
los tamaños estimados se cambian por los valores reales de los **catálogos del sistema**.

### Dos grandes tipos
| **Ajuste al rendimiento del SQL** | **Ajuste del rendimiento del DBMS** |
|---|---|
| Sentencias SQL, índices y esquema conceptual (lado cliente) | Configuración del motor y sus recursos (lado servidor) |

### A. Ajuste al rendimiento del SQL — tres tipos
1. **Ajuste de índices**
2. **Ajuste del esquema conceptual**
3. **Ajuste de consultas y vistas**

#### A.1 Ajuste de índices
- Los índices iniciales se refinan porque algunas consultas consideradas importantes **no ocurren** y otras nuevas **sí**.
- Es el desafío más difícil: un uso desordenado **perjudica tanto como ayuda**.
- Un índice **mejora los SELECT** pero **ralentiza INSERT y UPDATE**.
- El DBA debe **monitorear estadísticas** continuamente para crear/eliminar índices.

#### A.2 Ajuste del esquema conceptual — 5 opciones
Si con **ningún** diseño físico se cumplen los objetivos, hay que rediseñar el esquema (esfuerzo importante):
1. **Conformarse con una forma normal más débil:** p. ej. quedarse en **3FN** en vez de **FNBC** si una consulta frecuente se responde mejor así.
2. **Desnormalización:** pasar a formas normales más bajas combinando tablas para minimizar joins. Provoca **redundancia** e inconsistencias (ver módulo 12).
3. **Elección de descomposición:** aceptar la redundancia o descomponer para eliminar anomalías; descomposición **sin pérdida**, con o sin **preservación de dependencias**.
4. **Descomposición vertical:** dividir la relación en relaciones con **mínimos atributos en común** según las consultas.
5. **Descomposición horizontal:** reemplazar una relación por varias con **los mismos atributos** y un **subconjunto de tuplas** cada una.

(Las opciones 4 y 5 son la misma idea que la fragmentación vertical/horizontal de BDD, módulo 05.)

#### A.3 Ajuste de consultas y vistas — formas
- Entender primero el **plan de ejecución**; elegir otros índices o agrupar relaciones para joins.
- Reescribir para evitar operaciones costosas como **DISTINCT**.
- Partir consultas complejas en pasos (con o sin tablas temporales).
- **Las consultas anidadas son ineficientes:** reescribir sin anidar, y las correlacionadas sin correlación.

Ejemplo:
```sql
-- Anidada correlacionada (lenta)
SELECT c.nombre FROM cliente c
WHERE EXISTS (SELECT 1 FROM venta v WHERE v.id_cli = c.id_cli AND v.total > 100);
-- Reescrita con JOIN
SELECT DISTINCT c.nombre FROM cliente c JOIN venta v ON v.id_cli = c.id_cli WHERE v.total > 100;
```
(Ojo: la reescritura con JOIN puede requerir DISTINCT; hay que verificar con el plan cuál conviene en cada motor.)

### B. Ajuste del rendimiento del DBMS
Tareas globales: gestión de procesos en **memoria** (caché) y de estructuras en **almacenamiento físico** (espacio para archivos).
El DBA trabaja con los desarrolladores, crea índices y genera **estadísticas** para el optimizador basado en costos.

Parámetros del servidor:
| Parámetro | Qué es |
|---|---|
| **Caché de datos** | Debe ser lo bastante grande para atender la mayoría de solicitudes desde memoria. Compartida por todos los usuarios; recibe la mayor parte de la RAM. Algunos DBMS requieren reinicio para cambiarla. |
| **Caché de SQL** | Guarda las sentencias SQL recientes **ya analizadas** por el optimizador. Si muchos usuarios mandan la misma consulta, se analiza **una vez** y se ejecuta muchas con el mismo plan. |
| **Caché de ordenamiento** | Área temporal para **ORDER BY**, **GROUP BY** y creación de índices. |
| **Modo del optimizador** | **Basado en costos** (usa estadísticas que genera el DBA) o **basado en reglas** (si no hay estadísticas); algunos lo eligen automáticamente. |

### C. Bases de datos en memoria
Lo óptimo sería tener toda la BD en **RAM** (RAM > disco: menos acceso a disco, más velocidad). Se popularizan por Business Analytics, Big Data,
menor costo de memoria y avances en flash/SSD. **Pero** siguen sujetas a las reglas de optimización: un mal diseño o SQL mal escrito sigue siendo lento.

---

## Preguntas de control
1. ¿Qué porcentaje de los problemas de tiempo de respuesta se debe a SQL mal usado?
2. Ordena por impacto: compra de hardware, diseño de BD, afinamiento SQL, afinamiento del SO.
3. ¿Por qué es más barato afinar en la fase de diseño?
4. ¿Qué proporción se usa en un ambiente de pruebas a escala?
5. Diferencia entre ajuste de SQL y ajuste de DBMS.
6. ¿Por qué un índice puede empeorar el rendimiento?
7. Nombra las 5 opciones de ajuste del esquema conceptual.
8. ¿Qué guarda la caché de SQL y qué ventaja da?
9. ¿Qué pasa con el optimizador si no hay estadísticas?

### Respuestas
1. 80 %. 2. Diseño > SQL > SO > hardware. 4. 25 % de las grandes, 100 % de las pequeñas.
6. Porque cada INSERT/UPDATE debe actualizar también el índice. 9. Se usa el optimizador basado en reglas.
