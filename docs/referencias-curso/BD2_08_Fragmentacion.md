# Módulo 05 — Fragmentación de datos (EL TEMA MÁS EVALUADO)

> Este tema **no tiene diapositiva propia** en la carpeta, pero es el corazón del taller "Bases de Datos Distribuidas"
> (Partes 1, 2 y 3 = 11 de 20 puntos). Teoría estándar de Coronel & Morris (cap. 12, "Data Fragmentation")
> y Özsu & Valduriez. También conecta con las diapositivas de **Desnormalización** ("Relaciones de partición")
> y **Tuning 2** ("Descomposición horizontal / vertical").

---

## 0. Repaso de álgebra relacional (la notación que piden)

| Símbolo | Nombre | Qué hace | SQL equivalente |
|---|---|---|---|
| **σ** (sigma) | Selección | Filtra **filas** | `WHERE` |
| **π** (pi) | Proyección | Elige **columnas** | `SELECT col1, col2` |
| **∪** | Unión | Junta filas de dos relaciones compatibles | `UNION` / `UNION ALL` |
| **∩** | Intersección | Filas comunes | `INTERSECT` |
| **⋈** | Reunión natural (join) | Combina filas que coinciden en atributos | `JOIN ... ON` |
| **⋉** | **Semirreunión** (semijoin) | Filas de la **izquierda** que tienen pareja en la derecha; **solo devuelve columnas de la izquierda** | `WHERE x IN (SELECT x FROM ...)` |
| **∧ / ∨ / ¬** | Y / O / NO | Conectores lógicos dentro de σ | `AND / OR / NOT` |
| **∅** | Conjunto vacío | Sin filas | — |

Forma de escribir:
- `σ ciudad='Quito' (SUCURSAL)` → filas de SUCURSAL con ciudad Quito.
- `π id_cli, nombre (CLIENTE)` → solo esas columnas.
- `VENTA ⋉ id_suc SUC1` → ventas cuya id_suc aparece en SUC1.

> ⚠️ El símbolo de semirreunión es **⋉** (un "moño" abierto a la derecha). No es α (alfa) ni ⋈.
> En el taller el enunciado lo pone entre paréntesis como `()` porque el PDF no renderizó el símbolo; escríbelo como **⋉**.

---

## 1. ¿Qué es fragmentar?
**Fragmentar** = dividir una relación (tabla) global en partes más pequeñas llamadas **fragmentos**, que se guardan en distintos sitios.
- Se fragmenta para poner los datos **cerca de donde se usan** (rendimiento, autonomía local, menos tráfico).
- El usuario sigue viendo la tabla global (transparencia de fragmentación).
- La información de qué fragmento está en qué sitio se guarda en el **catálogo / diccionario de datos distribuido (DDC)**.

**Tres tipos:**
| Tipo | Divide por | Operador para crear | Operador para reconstruir |
|---|---|---|---|
| **Horizontal** | **Filas** (tuplas) | **σ** (selección) | **∪** (unión) |
| **Vertical** | **Columnas** (atributos) | **π** (proyección) | **⋈** (join por la clave) |
| **Mixta / híbrida** | Ambas | σ y π combinadas | ∪ y ⋈ combinadas |

La horizontal tiene dos variantes: **primaria** (por un atributo de la propia tabla) y **derivada** (según la fragmentación de otra tabla relacionada).

---

## 2. Reglas de corrección (aplican a TODA fragmentación) — ¡siempre las piden!

| Regla | Significado | Cómo se demuestra en horizontal | Cómo se demuestra en vertical |
|---|---|---|---|
| **Completitud** | Ningún dato se pierde: **cada fila (o atributo) de la relación global está en al menos un fragmento** | Los predicados cubren **todos** los valores posibles del atributo | Cada atributo aparece en algún fragmento |
| **Reconstrucción** | Se puede **volver a obtener la relación original** con un operador | `R = R1 ∪ R2 ∪ … ∪ Rn` | `R = R1 ⋈ clave R2 ⋈ … ` |
| **Disyunción** (disjointness) | **No hay solapamiento**: cada fila está en **un solo** fragmento | `Ri ∩ Rj = ∅` para todo i ≠ j | Los fragmentos **solo comparten la clave primaria** (que se repite a propósito) |

> Truco: en la vertical, la clave primaria **sí** se repite y eso **no** viola la disyunción; es necesario para reconstruir.

---

## 3. Fragmentación horizontal primaria

### 3.1 Idea
Se divide la tabla por **filas** usando **predicados sobre atributos de la propia tabla**.
Cada fragmento tiene **todas las columnas** pero solo **algunas filas**.

### 3.2 Predicados simples y predicados minitérmino
- **Predicado simple:** una comparación `atributo θ valor` donde θ ∈ {=, <, >, ≤, ≥, ≠}.
  Ej.: `p1: ciudad = 'Guayaquil'`.
- **Predicado minitérmino:** conjunción (∧) o combinación de predicados simples que define **un fragmento**.
  Ej.: `ciudad = 'Guayaquil' ∨ ciudad = 'Manta'` define el fragmento de N1.
- Propiedades deseables del conjunto de predicados:
  - **Completo:** todas las filas que se acceden igual quedan en el mismo fragmento (y se cubren todos los valores).
  - **Mínimo:** cada predicado es **relevante** (sirve para separar filas que se usan distinto); no sobran predicados.

### 3.3 Procedimiento para resolver un ejercicio
1. Identifica el **atributo de fragmentación** (el que decide a qué sitio va cada fila; casi siempre ciudad, región, sucursal, departamento).
2. Escribe los **predicados simples** (uno por valor relevante).
3. Agrupa los predicados por sitio y escribe cada fragmento con **σ**.
4. Lista las filas que quedan en cada fragmento (con los datos del caso).
5. Demuestra **completitud, disyunción y reconstrucción**.
6. (Opcional/si piden SQL) escribe `CREATE TABLE ... AS SELECT ... WHERE ...` en cada nodo.

### 3.4 Ejemplo resuelto (FarmaCosta, Parte 1)
Nodos: N1 (Guayaquil, Manta), N2 (Quito, Ambato), N3 (Cuenca, Loja).

Predicados simples:
```
p1: ciudad = 'Guayaquil'    p2: ciudad = 'Manta'
p3: ciudad = 'Quito'        p4: ciudad = 'Ambato'
p5: ciudad = 'Cuenca'       p6: ciudad = 'Loja'
```
Fragmentos:
```
SUC1 = σ ciudad='Guayaquil' ∨ ciudad='Manta' (SUCURSAL)   → N1
SUC2 = σ ciudad='Quito' ∨ ciudad='Ambato'    (SUCURSAL)   → N2
SUC3 = σ ciudad='Cuenca' ∨ ciudad='Loja'     (SUCURSAL)   → N3
```
Filas: SUC1 = {S01, S02, S03}; SUC2 = {S04, S05, S06}; SUC3 = {S07, S08}.

Reglas:
- **Completitud:** las 6 ciudades están cubiertas; 3 + 3 + 2 = 8 sucursales = todas.
- **Disyunción:** cada sucursal tiene una sola ciudad y ninguna ciudad está en dos predicados → SUC1 ∩ SUC2 = SUC1 ∩ SUC3 = SUC2 ∩ SUC3 = ∅.
- **Reconstrucción:** `SUCURSAL = SUC1 ∪ SUC2 ∪ SUC3`.

SQL (PostgreSQL):
```sql
-- En N1
CREATE TABLE suc1 AS SELECT * FROM sucursal WHERE ciudad IN ('Guayaquil','Manta');
-- Reconstrucción
SELECT * FROM suc1 UNION ALL SELECT * FROM suc2 UNION ALL SELECT * FROM suc3;
```

### 3.5 Ejemplo clásico de Coronel & Morris (CUSTOMER por estado)
| Fragmento | Sitio | Condición |
|---|---|---|
| CUST_H1 | Tennessee | `CUS_STATE = 'TN'` |
| CUST_H2 | Georgia | `CUS_STATE = 'GA'` |
| CUST_H3 | Florida | `CUS_STATE = 'FL'` |
Cada fragmento tiene las mismas columnas que CUSTOMER y un subconjunto de filas.

### 3.6 Error frecuente
Usar predicados que dejan valores sin cubrir (viola completitud) o que se solapan, por ejemplo `total > 50` y `total > 20` (viola disyunción).
Si los valores son rangos, usa intervalos cerrados/abiertos sin huecos: `total < 20`, `20 ≤ total < 50`, `total ≥ 50`.

---

## 4. Fragmentación horizontal derivada

### 4.1 Idea
Una tabla **hija** (con clave foránea) se fragmenta **siguiendo la fragmentación de la tabla padre**, aunque la hija **no tenga** el atributo de fragmentación.
Se usa la **semirreunión (⋉)** por la clave foránea.

> "Las ventas deben quedar en el mismo nodo que la sucursal donde se hicieron, aunque VENTA no tiene ciudad."
> → VENTA se fragmenta **derivada** de SUCURSAL a través de `id_suc`.

### 4.2 Fórmula general
```
HIJAi = HIJA ⋉ clave_foránea PADREi
```

### 4.3 Ejemplo resuelto (FarmaCosta, Parte 2)
```
VENTA1 = VENTA ⋉ id_suc SUC1   → N1
VENTA2 = VENTA ⋉ id_suc SUC2   → N2
VENTA3 = VENTA ⋉ id_suc SUC3   → N3
```
SQL:
```sql
CREATE TABLE venta1 AS SELECT * FROM venta WHERE id_suc IN (SELECT id_suc FROM suc1);
-- o equivalente con EXISTS / JOIN
```
Asignación de filas (mirar el id_suc de cada venta y en qué fragmento quedó esa sucursal):
| id_venta | id_suc | Fragmento |
|---|---|---|
| V001 | S01 | VENTA1 |
| V002 | S04 | VENTA2 |
| V003 | S07 | VENTA3 |
| V004 | S02 | VENTA1 |
| V005 | S06 | VENTA2 |
| V006 | S03 | VENTA1 |
| V007 | S08 | VENTA3 |
| V008 | S05 | VENTA2 |
| V009 | S01 | VENTA1 |
| V010 | S07 | VENTA3 |

→ VENTA1 = {V001, V004, V006, V009}; VENTA2 = {V002, V005, V008}; VENTA3 = {V003, V007, V010}.

### 4.4 Ventaja (pregunta típica: "explique en máximo tres líneas")
Cada venta queda **en el mismo nodo que su sucursal**, así que el **JOIN VENTA–SUCURSAL se hace localmente** en cada nodo,
sin mover datos por la red; solo se unen (∪) los resultados. Se llama **join distribuido entre fragmentos co-ubicados**.

### 4.5 Reglas de corrección en la derivada
- **Completitud:** se cumple si **toda fila hija tiene un padre válido** (integridad referencial: id_suc siempre existe en SUCURSAL).
- **Disyunción:** se cumple si la fragmentación del padre es disjunta y cada hija tiene **un solo** padre (id_suc es un solo valor).
- **Reconstrucción:** `VENTA = VENTA1 ∪ VENTA2 ∪ VENTA3`.

### 4.6 Otras tablas que suelen ser derivadas
INVENTARIO(id_suc, id_prod, stock) → derivada de SUCURSAL por id_suc. DETALLE_FACTURA → derivada de FACTURA. EMPLEADO → derivada de DEPARTAMENTO.

---

## 5. Fragmentación vertical

### 5.1 Idea
Se divide la tabla por **columnas** según **qué aplicaciones usan qué atributos** (matriz de uso de atributos).
Cada fragmento lleva **la clave primaria** + un grupo de atributos.

### 5.2 Procedimiento
1. Mira la **matriz de uso** (qué app usa qué atributo).
2. Agrupa los atributos que se **usan juntos** por la misma aplicación.
3. Atributos usados por **ambas** apps (además de la clave): ponlos donde se usen **con más frecuencia** o donde los use la app **crítica/operativa**, y justifica.
4. **Repite la clave primaria** en todos los fragmentos.
5. Reconstrucción con **⋈** por la clave.

### 5.3 Ejemplo resuelto (FarmaCosta, Parte 3)
Matriz:
| Atributo | App caja (todas las sucursales) | App marketing (Quito) |
|---|---|---|
| id_cli | X | X |
| cedula | X | |
| nombre | X | X |
| ciudad | X | |
| telefono | | X |
| email | | X |
| puntos | | X |
| nivel_fidelidad | | X |
| fecha_registro | | X |

Fragmentos:
```
CLI_A = π id_cli, cedula, nombre, ciudad (CLIENTE)                                   → caja
CLI_B = π id_cli, telefono, email, puntos, nivel_fidelidad, fecha_registro (CLIENTE) → marketing (N2)
```
- **¿Dónde va nombre?** En CLI_A: la caja lo usa en **cada venta en todas las sucursales** (alta frecuencia, operación crítica).
  Marketing lo usa menos y puede obtenerlo con un join por id_cli. (Es aceptable también replicarlo en ambos, pero eso viola la disyunción
  estricta; la respuesta más limpia es ponerlo en un solo fragmento y justificar.)
- **Atributo repetido:** `id_cli`, porque es la **clave primaria** y sin ella no se pueden volver a unir los fragmentos.
- **Reconstrucción:** `CLIENTE = CLI_A ⋈ id_cli CLI_B`.

SQL de reconstrucción:
```sql
SELECT a.id_cli, a.cedula, a.nombre, a.ciudad,
       b.telefono, b.email, b.puntos, b.nivel_fidelidad, b.fecha_registro
FROM cli_a a JOIN cli_b b ON b.id_cli = a.id_cli;
```

### 5.4 Reglas en la vertical
- **Completitud:** todos los atributos de CLIENTE aparecen en CLI_A o CLI_B.
- **Disyunción:** los fragmentos no comparten atributos **excepto la clave**.
- **Reconstrucción:** join por la clave (sin pérdida porque la clave identifica a cada fila).

---

## 6. Fragmentación mixta (híbrida)
Se aplica **una fragmentación sobre el resultado de otra**. Lo más común: **primero vertical y luego horizontal** (o al revés).

### Ejemplo resuelto (FarmaCosta, P3.d)
CLI_A se usa en las tres regiones → se fragmenta además horizontalmente por ciudad:
```
CLI_A1 = σ ciudad='Guayaquil' ∨ ciudad='Manta' (CLI_A)  → N1
CLI_A2 = σ ciudad='Quito' ∨ ciudad='Ambato'    (CLI_A)  → N2
CLI_A3 = σ ciudad='Cuenca' ∨ ciudad='Loja'     (CLI_A)  → N3
CLI_B se queda completo en N2.
```
Equivalente en una sola expresión: `CLI_A1 = σ ciudad∈{Guayaquil,Manta} (π id_cli,cedula,nombre,ciudad (CLIENTE))`.

**Tipo resultante:** **fragmentación mixta o híbrida** (vertical + horizontal).

**Reconstrucción:** `CLIENTE = (CLI_A1 ∪ CLI_A2 ∪ CLI_A3) ⋈ id_cli CLI_B`.

> Nota: para que CLI_A se pueda fragmentar horizontalmente por ciudad, el atributo **ciudad debe estar en CLI_A**. Por eso conviene dejarlo ahí.

---

## 7. Relación con otros temas de la materia
- **Desnormalización – Relaciones de partición:** "Partición horizontal distribuye las tuplas; partición vertical distribuye los atributos (la clave principal se duplica para permitir la reconstrucción)". Es la misma idea pero dentro de una sola BD, por rendimiento.
- **Tuning – Ajuste del esquema conceptual:** opciones 4 (descomposición vertical) y 5 (descomposición horizontal).

---

## 8. Ejercicios rápidos (el tutor debe pedir que los resuelva)

**E1.** EMPLEADO(id_emp, nombre, cargo, sueldo, id_depto). DEPARTAMENTO(id_depto, nombre, sede) con sedes Quito y Guayaquil.
a) Fragmenta DEPARTAMENTO por sede. b) Fragmenta EMPLEADO de forma derivada. c) Escribe la reconstrucción de ambas.

**E2.** PEDIDO(id_ped, fecha, total, canal) donde canal ∈ {web, tienda, telefono}. Fragmenta por canal y demuestra las tres reglas.

**E3.** PRODUCTO(id_prod, nombre, precio, stock, descripcion_larga, imagen, ficha_tecnica). La app de ventas usa id, nombre, precio, stock; el catálogo web usa id, nombre, descripcion_larga, imagen, ficha_tecnica. Propón la fragmentación vertical y justifica dónde va `nombre`.

**E4.** ¿Qué regla se viola? `F1 = σ total<100 (VENTA)`, `F2 = σ total>100 (VENTA)`.

### Soluciones
**E1.** a) `DEP1 = σ sede='Quito' (DEPARTAMENTO)`, `DEP2 = σ sede='Guayaquil' (DEPARTAMENTO)`.
b) `EMP1 = EMPLEADO ⋉ id_depto DEP1`, `EMP2 = EMPLEADO ⋉ id_depto DEP2`.
c) `DEPARTAMENTO = DEP1 ∪ DEP2`; `EMPLEADO = EMP1 ∪ EMP2`.

**E2.** `P1 = σ canal='web'`, `P2 = σ canal='tienda'`, `P3 = σ canal='telefono'`. Completitud: los 3 valores posibles cubiertos. Disyunción: cada pedido tiene un solo canal → intersecciones vacías. Reconstrucción: `PEDIDO = P1 ∪ P2 ∪ P3`.

**E3.** `PROD_V = π id_prod, nombre, precio, stock (PRODUCTO)`, `PROD_W = π id_prod, descripcion_larga, imagen, ficha_tecnica (PRODUCTO)`. `nombre` en PROD_V porque ventas lo usa en cada transacción (operación crítica); el catálogo lo obtiene por join. Reconstrucción: `PRODUCTO = PROD_V ⋈ id_prod PROD_W`.

**E4.** **Completitud**: las ventas con total = 100 exactamente no están en ningún fragmento. Corrección: `F2 = σ total≥100`.
