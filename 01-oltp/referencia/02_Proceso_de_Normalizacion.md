# Proceso de Normalización

**De la hoja de cálculo plana al modelo relacional en Tercera Forma Normal (3FN)**

| | Archivo |
|---|---|
| Entregable 1 — origen | `Entregable_1_HomeStaging_NoNormalizado.xlsx` — 1 hoja, 76 columnas × 113 filas |
| Entregable 2 — resultado | `Entregable_2_HomeStaging_Normalizado_3FN.xlsx` — 10 hojas, 257 registros |
| Implementación | `schema.sql` / `HomeStaging_Backup.sql` del repositorio |

Los dos archivos contienen **exactamente los mismos datos**. Normalizar el primero produce
el segundo, tabla por tabla, sin perder ni inventar un solo registro.

---

## 1. Punto de partida: la tabla no normalizada

El archivo de origen es **una sola hoja** (`HomeStagingDatos`) donde cada fila representa
*un artículo utilizado dentro de una línea de servicio de un proyecto*. Las líneas de
servicio que no consumen artículos ocupan igualmente una fila, con las columnas de
artículo vacías.

Consecuencia directa de ese diseño: cada fila arrastra **repetida** toda la información
del cliente, la propiedad, el proyecto, la diseñadora, el servicio, el proveedor y el
fotógrafo.

Las 76 columnas, agrupadas por el concepto al que pertenecen:

| Grupo | N.º | Columnas |
|---|---|---|
| Registro | 1 | `id_registro` |
| Cliente | 10 | `cliente_tipo_documento`, `cliente_documento`, `cliente_nombre`, `cliente_apellido`, `cliente_tipo`, `cliente_telefono`, `cliente_email`, `cliente_ciudad`, `cliente_direccion`, `cliente_fecha_registro` |
| Propiedad | 12 | `propiedad_direccion`, `propiedad_ciudad`, `propiedad_barrio`, `propiedad_tipo`, `propiedad_m2`, `propiedad_habitaciones`, `propiedad_banos`, `propiedad_estrato`, `propiedad_estado`, `propiedad_amoblada`, `propiedad_objetivo`, `propiedad_valor_estimado` |
| Proyecto | 11 | `proyecto_codigo`, `proyecto_fecha_solicitud`, `proyecto_fecha_visita`, `proyecto_fecha_inicio`, `proyecto_fecha_fin`, `proyecto_duracion_dias`, `proyecto_estado`, `proyecto_presupuesto`, `proyecto_costo_final`, `proyecto_prioridad`, `proyecto_observaciones` |
| Diseñadora | 8 | `disenadora_documento`, `disenadora_nombre`, `disenadora_apellido`, `disenadora_especialidad`, `disenadora_telefono`, `disenadora_email`, `disenadora_fecha_ingreso`, `disenadora_tarifa_hora` |
| Servicio | 7 | `servicio_nombre`, `servicio_categoria`, `servicio_precio_base`, `servicio_duracion_estimada_dias`, `servicio_costo`, `servicio_fecha_ejecucion`, `servicio_estado` |
| Artículo | 7 | `articulo_nombre`, `articulo_categoria`, `articulo_ambiente`, `articulo_cantidad`, `articulo_precio_unitario`, `articulo_estado_compra`, `articulo_subtotal` |
| Proveedor | 7 | `proveedor_nit`, `proveedor_nombre`, `proveedor_categoria`, `proveedor_ciudad`, `proveedor_telefono`, `proveedor_email`, `proveedor_calificacion` |
| Fotógrafo | 6 | `fotografo_documento`, `fotografo_nombre`, `fotografo_telefono`, `fotografo_email`, `fotografo_tarifa_sesion`, `fotografo_portafolio_url` |
| Pago | 7 | `pago_numero_factura`, `pago_monto`, `pago_metodo`, `pago_fecha`, `pago_tipo`, `pago_estado`, `pago_total_proyecto` |

### La redundancia, medida

No es una afirmación teórica. Sobre el archivo real:

| Dato | Veces que se repite |
|---|---|
| La diseñadora Gabriela Andrade Vera y sus 8 atributos | 31 filas |
| El cliente Constructora Puerta del Sol y sus 10 atributos | 15 filas |
| El proyecto PRJ-2026-004 y sus 11 atributos | 9 filas |

### Las tres anomalías

- **Anomalía de inserción.** No se puede registrar un proveedor nuevo, ni una diseñadora
  recién contratada, hasta que exista una línea de servicio que los use. El dato no tiene
  dónde vivir por sí solo.
- **Anomalía de actualización.** Si Gabriela Andrade cambia de teléfono hay que modificar
  **31 filas**. Si se actualizan 30, la hoja queda con dos teléfonos contradictorios para
  la misma persona.
- **Anomalía de eliminación.** Al borrar la última línea de servicio de un proyecto se
  pierde también la información del cliente y de la propiedad.

### Una anomalía adicional, propia de este caso

Un proyecto recibe **varios pagos** (anticipo, abonos y saldo), pero la fila plana solo
tiene un juego de columnas de pago. En el archivo, los pagos se anotaron en las primeras
filas de cada proyecto, **sin relación real con la línea de servicio de esa fila**. Es
decir: la hoja está mezclando dos hechos independientes —lo que se ejecutó y lo que se
cobró— en un mismo renglón. Esa es la evidencia más clara de que hacen falta dos tablas
distintas.

---

## 2. Primera Forma Normal (1FN)

> **Regla:** todos los atributos deben ser atómicos (un solo valor por celda), no deben
> existir grupos repetitivos, y la relación debe tener una clave primaria.

**Acciones aplicadas:**

1. **Verificación de atomicidad.** Los campos compuestos ya vienen descompuestos: el
   nombre está separado en `cliente_nombre` / `cliente_apellido`, y la identificación en
   `cliente_tipo_documento` / `cliente_documento`. No fue necesario dividir columnas.

2. **Eliminación de grupos repetitivos.** La hoja no usa columnas del tipo `servicio_1`,
   `servicio_2`, `servicio_3`: los servicios múltiples de un proyecto se representan en
   **filas separadas**. Ese es el formato correcto para 1FN, aunque es justamente lo que
   genera la redundancia medida arriba.

3. **Definición de clave primaria.** Se estableció `id_registro` como identificador de
   cada línea.

Resultado: una única relación en 1FN
`REGISTRO_PLANO(id_registro, cliente_*, propiedad_*, proyecto_*, disenadora_*, servicio_*,
articulo_*, proveedor_*, fotografo_*, pago_*)`, con toda la redundancia intacta.

---

## 3. Segunda Forma Normal (2FN)

> **Regla:** estar en 1FN y que todo atributo no clave dependa de la **totalidad** de la
> clave, no de una parte de ella. (Se eliminan las dependencias funcionales parciales.)

**Identificación de la clave candidata real.** `id_registro` es una clave artificial que
oculta el problema. La clave natural de cada fila es compuesta:

```
CLAVE = { proyecto_codigo , servicio_nombre , articulo_nombre }
```

Sobre esa clave aparecen las dependencias parciales:

| Dependencia parcial detectada | Depende solo de | Se extrae a |
|---|---|---|
| `servicio_categoria`, `servicio_precio_base`, `servicio_duracion_estimada_dias` | `servicio_nombre` | SERVICIO |
| `proyecto_fecha_*`, `proyecto_estado`, `proyecto_presupuesto`, `proyecto_prioridad`, `proyecto_observaciones`, y los datos de cliente, propiedad y diseñadora | `proyecto_codigo` | PROYECTO (y de ahí se sigue descomponiendo en 3FN) |
| `pago_numero_factura`, `pago_monto`, `pago_metodo`, `pago_fecha`, `pago_tipo`, `pago_estado` | `proyecto_codigo` | PAGO |
| `articulo_categoria`, `articulo_ambiente`, `articulo_cantidad`, `articulo_precio_unitario`, `articulo_estado_compra` | `{proyecto, servicio, articulo}` — la clave completa | ARTICULO |

### La decisión de diseño que sostiene el modelo

El atributo `servicio_costo` **sí depende de la clave completa**: el costo cobrado por
"Limpieza profunda" no es el mismo en un loft de 62 m² en Quito que en una casa de 310 m²
en Samborondón. En el archivo real, ese mismo servicio se cobró entre **$160 y $240** según
el proyecto. Por eso se separó en dos conceptos que la hoja plana confundía:

| Concepto | Dónde queda | De qué depende |
|---|---|---|
| Precio de catálogo | `SERVICIO.precio_base` | Solo del servicio |
| Precio realmente cobrado | `PROYECTO_SERVICIO.costo` | Del par (proyecto, servicio) |

Lo mismo ocurre con `servicio_fecha_ejecucion` y `servicio_estado`: son propiedades de la
*ejecución*, no del catálogo.

Resultado: aparece la entidad asociativa **PROYECTO_SERVICIO**, que resuelve la
relación muchos-a-muchos entre `PROYECTO` y `SERVICIO` y carga los atributos propios de esa
relación (`costo`, `fecha_ejecucion`, `estado`, `fotografo_documento`).

Los atributos de artículo se extraen a **ARTICULO** colgando de `PROYECTO_SERVICIO` y no
de `PROYECTO`: un sofá se adquiere para *esa ejecución de servicio concreta*, lo que
permite saber en qué intervención se usó cada pieza.

---

## 4. Tercera Forma Normal (3FN)

> **Regla:** estar en 2FN y que ningún atributo no clave dependa de otro atributo no
> clave. (Se eliminan las dependencias funcionales transitivas.)

Dentro de las relaciones obtenidas en 2FN persisten dependencias transitivas:

| Dependencia transitiva | Cadena | Se extrae a |
|---|---|---|
| Datos del cliente | `proyecto_codigo` → `cliente_documento` → `nombre`, `telefono`, `email`… | CLIENTE |
| Datos de la propiedad | `proyecto_codigo` → `id_propiedad` → `direccion`, `m2`, `habitaciones`… | PROPIEDAD |
| Datos de la diseñadora | `proyecto_codigo` → `disenadora_documento` → `nombre`, `tarifa_hora`… | DISENADORA |
| Datos del proveedor | `id_articulo` → `proveedor_nit` → `nombre`, `categoria`, `calificacion`… | PROVEEDOR |
| Datos del fotógrafo | `id_proyecto_servicio` → `fotografo_documento` → `nombre`, `tarifa_sesion`… | FOTOGRAFO |

### Atributos derivados eliminados

Un atributo calculable a partir de otros es una dependencia que la 3FN obliga a eliminar.
Se retiraron **tres**, y ninguno existe en el modelo final:

| Columna del archivo plano | Cómo se recalcula |
|---|---|
| `proyecto_duracion_dias` | `fecha_fin − fecha_inicio` |
| `articulo_subtotal` | `cantidad × precio_unitario` |
| `pago_total_proyecto` | Suma de los registros de `PAGO` del proyecto |

`pago_total_proyecto` merece una nota aparte: al reemplazarlo por la tabla `PAGO` con
montos individuales, el modelo pasó a poder representar **anticipos y abonos parciales**,
que el campo único no permitía. En el archivo hay 36 pagos repartidos en 20 proyectos —
hasta 3 pagos sobre un mismo contrato.

### Relación cliente ↔ propiedad

Se decidió que la propiedad apunte al cliente (`propiedad.cliente_documento`) y no al
revés, porque **un cliente puede tener varias propiedades**. En los datos hay tres casos
reales: Inmobiliaria Costa Azul con 2 departamentos, Grupo Vivienda Sur con 2 casas y
Constructora Puerta del Sol con 2 casas.

---

## 5. Resultado: el modelo en 3FN

Diez tablas de negocio, más la tabla de auditoría exigida por el enunciado.

| # | Tabla | Clave primaria | Claves foráneas | Registros |
|---|---|---|---|---|
| 1 | `cliente` | `documento` | — | 15 |
| 2 | `propiedad` | `id_propiedad` | `cliente_documento` | 18 |
| 3 | `disenadora` | `documento` | — | 5 |
| 4 | `fotografo` | `documento` | — | 4 |
| 5 | `proveedor` | `nit` | — | 8 |
| 6 | `servicio` | `id_servicio` | — | 10 |
| 7 | `proyecto` | `codigo` | `id_propiedad`, `disenadora_documento` | 21 |
| 8 | `proyecto_servicio` | `id_proyecto_servicio` | `proyecto_codigo`, `id_servicio`, `fotografo_documento` | 82 |
| 9 | `articulo` | `id_articulo` | `id_proyecto_servicio`, `proveedor_nit` | 58 |
| 10 | `pago` | `numero_factura` | `proyecto_codigo` | 36 |
| | | | Total | 257 |
| 11 | `control_cambio` | `id_cambio` | *(ninguna, por diseño)* | — |

### Verificación de las anomalías

| Anomalía original | Estado tras la normalización |
|---|---|
| Insertar un proveedor sin operación asociada | Resuelta — `proveedor` es una tabla independiente |
| Cambiar el teléfono de una diseñadora en 31 filas | Resuelta — el dato existe una sola vez en `disenadora` |
| Perder al cliente al borrar la última línea de servicio | Resuelta — `cliente` no depende de `proyecto_servicio` |
| Duplicación de los datos de proyecto en hasta 9 filas | Resuelta — `proyecto` tiene una fila por proyecto |
| Imposibilidad de registrar varios pagos por proyecto | Resuelta — `pago` admite N registros por contrato |

### Comprobación de integridad

Se verificó que **derivar las tablas desde el archivo plano reproduce exactamente el
archivo normalizado**:

```
TABLA                   DERIVADO DEL PLANO    EN ARCHIVO 3FN
----------------------------------------------------------------
CLIENTE                                 15                15   OK
PROPIEDAD                               18                18   OK
DISENADORA                               5                 5   OK
FOTOGRAFO                                4                 4   OK
PROVEEDOR                                8                 8   OK
SERVICIO                                10                10   OK
PROYECTO                                21                21   OK
PROYECTO_SERVICIO                       82                82   OK
ARTICULO                                58                58   OK
PAGO                                    36                36   OK
```

### Sobre `control_cambio`

La tabla de auditoría se añade **por requerimiento del enunciado**, no por el proceso de
normalización. Deliberadamente **no tiene claves foráneas**: una bitácora debe sobrevivir
al borrado de los registros que audita. Si tuviera FK hacia `cliente`, borrar un cliente
obligaría a borrar su historial — justo lo contrario de lo que busca una auditoría.

---

## 6. Estrategia de claves primarias

Criterio mixto, según si el negocio ya provee un identificador confiable:

| Tipo | Tablas | Justificación |
|---|---|---|
| Clave natural | `cliente.documento`, `disenadora.documento`, `fotografo.documento`, `proveedor.nit`, `proyecto.codigo`, `pago.numero_factura` | El identificador ya existe fuera del sistema (cédula, RUC, código de contrato, número de factura) y es único y estable. |
| Clave sustituta | `propiedad.id_propiedad`, `servicio.id_servicio`, `proyecto_servicio.id_proyecto_servicio`, `articulo.id_articulo`, `control_cambio.id_cambio` | No existe identificador natural confiable. La dirección de una propiedad no es única ni estable como clave. |

---

## 7. Control de dominios mediante tipos ENUM

Como refuerzo de la normalización, los atributos de dominio cerrado no quedaron como
`VARCHAR` libre: se declararon **17 tipos `ENUM` en PostgreSQL**. Esto evita la
inconsistencia clásica de tener `"Pagado"`, `"PAGADO"` y `"pagado"` conviviendo como
valores distintos del mismo concepto.

Todos los valores del archivo normalizado corresponden **uno a uno** con los valores
declarados en `schema.sql`. El detalle está en `03_Diccionario_de_Datos.md`, sección 12.

---

## 8. Saneamiento aplicado al normalizar

Una transformación de formato entre los dos archivos, documentada para trazabilidad:

| Columna | En el archivo plano | En el archivo 3FN | Motivo |
|---|---|---|---|
| `propiedad.amoblada` | `Sí` / `No` | `TRUE` / `FALSE` | La columna es `boolean` en PostgreSQL; el valor booleano se carga sin conversión. |

Los nombres de las hojas y de las columnas del archivo normalizado coinciden
**exactamente** con los de `schema.sql`, de modo que cada hoja se exporta a CSV y se carga
en la tabla correspondiente sin transformación adicional.

---

## 9. Orden de carga

Las claves foráneas imponen el orden en que las diez tablas deben cargarse:

```
  1. cliente          6. servicio
  2. propiedad        7. proyecto
  3. disenadora       8. proyecto_servicio
  4. fotografo        9. articulo
  5. proveedor       10. pago
```

Las cinco primeras son entidades independientes y pueden cargarse en cualquier orden entre
sí. A partir de `propiedad`, cada tabla depende de una anterior.
