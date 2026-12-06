# Módulo 12 — Desnormalización

> Fuente: diapositivas `Desnormalizacion_` (Connolly & Begg, caso DreamHome).
> Objetivos: conceptualizar la desnormalización, entender cuándo es apropiada, analizar las situaciones para desnormalizar
> y reconocer los escenarios comunes en el diseño físico.

---

## 1. Idea central
A veces hay que **aceptar perder algunos beneficios de un diseño totalmente normalizado a cambio de rendimiento**.
Solo se considera cuando se estima que el sistema **no podrá cumplir sus requisitos de rendimiento**.

> **La normalización NO se omite del diseño lógico:** obliga a entender cada atributo. Se desnormaliza después, en el diseño **físico**.

### Factores a considerar (costos)
| Mayor complejidad | Menor flexibilidad | Trade-off de rendimiento |
|---|---|---|
| La implementación se vuelve más compleja | Se sacrifica flexibilidad | **Acelera las consultas pero ralentiza las actualizaciones** |

## 2. Definición
**Desnormalización:** refinamiento del esquema relacional tal que el **grado de normalización** de una relación modificada es **menor** que el de al menos
una de las relaciones originales. También se usa cuando se combinan dos relaciones en una nueva que, aunque sigue normalizada, tiene **más nulos**.

**Regla general:** si el rendimiento no es satisfactorio y una relación tiene **baja tasa de actualización** y **muy alta tasa de consulta**,
la desnormalización puede ser viable. Algunos autores la llaman **"refinamiento de uso"**.

## 3. Las 7 situaciones comunes para desnormalizar (memorizar la lista)
1. **Combinar relaciones uno a uno (1:1)**
2. **Duplicar atributos NO clave en relaciones 1:\*** para reducir uniones
3. **Duplicar atributos de CLAVE EXTERNA en relaciones 1:\*** para reducir uniones
4. **Duplicar atributos en relaciones \*:\*** para reducir uniones
5. **Introducir grupos repetitivos**
6. **Crear tablas de extracción**
7. **Relaciones de partición** (horizontal / vertical)

---

## 4. Caso de referencia: DreamHome (inmobiliaria)
Relaciones: Client(clientNo, fName, lName, telNo, prefType, maxRent, eMail) · Interview(clientNo, staffNo, dateInterview, comment) ·
Telephone(telNo, branchNo) · Branch(branchNo, street, city, postcode) · PrivateOwner(ownerNo, fName, lName, address, telNo) ·
PropertyForRent(propertyNo, street, city, postcode, type, rooms, rent, ownerNo, staffNo, branchNo) · Viewing(clientNo, propertyNo, viewDate, comment).

### 4.1 Combinar relaciones 1:1
Solo si se consultan **juntas con frecuencia y rara vez por separado**.
Ejemplo: **Client** (1:1, participación opcional) **Interview** → se combinan en **ClientInterview**(clientNo, fName, lName, telNo, prefType, maxRent, eMail, staffNo, dateInterview, comment).
Costo: los clientes sin entrevista tienen nulos en staffNo, dateInterview y comment.

### 4.2 Duplicar atributos no clave en 1:\*
Se copia un atributo no clave del **padre** en el **hijo** para evitar el join en consultas frecuentes.
Ejemplo: al consultar PropertyForRent casi siempre se necesita el apellido del propietario → se duplica **lName** de PrivateOwner en PropertyForRent.
```sql
-- ANTES (con unión)
SELECT p.*, o.lName FROM PropertyForRent p, PrivateOwner o
WHERE p.ownerNo = o.ownerNo AND branchNo = 'B003';
-- DESPUÉS (sin unión)
SELECT p.* FROM PropertyForRent p WHERE branchNo = 'B003';
```
Costo: si el propietario cambia de apellido, hay que actualizarlo en todas sus propiedades (riesgo de inconsistencia; se controla con triggers).

### 4.3 Duplicar atributos de clave externa en 1:\*
Se crea una relación **directa** que no existía.
Ejemplo: no hay relación directa PrivateOwner–Branch; para listar propietarios de una sucursal hay que pasar por PropertyForRent.
Se duplica **branchNo** en PrivateOwner (nueva FK).
```sql
-- ANTES
SELECT o.lName FROM PropertyForRent p, PrivateOwner o
WHERE p.ownerNo = o.ownerNo AND branchNo = 'B003';
-- DESPUÉS
SELECT o.lName FROM PrivateOwner o WHERE branchNo = 'B003';
```

### 4.4 Duplicar atributos en \*:\*
Una relación \*:\* se mapea en tres tablas (dos entidades + tabla intermedia). Si solo se necesita un atributo de una de ellas, se copia en la intermedia.
Ejemplo: el personal de ventas solo necesita **street** de la propiedad al hablar con clientes → se duplica street en **Viewing**.
```sql
-- ANTES (3 tablas)
SELECT p.street, c.*, v.viewDate FROM Client c, Viewing v, PropertyForRent p
WHERE v.propertyNo = p.propertyNo AND c.clientNo = v.clientNo AND comment IS NULL;
-- DESPUÉS (2 tablas)
SELECT c.*, v.street, v.viewDate FROM Client c, Viewing v
WHERE c.clientNo = v.clientNo AND comment IS NULL;
```

### 4.5 Introducir grupos repetitivos
Los grupos repetidos se eliminaron en **1FN**; reintroducirlos puede mejorar el rendimiento.
Ejemplo: cada sucursal tiene **máximo 3 teléfonos** → en vez de la tabla Telephone, se ponen **telNo1 {AK}, telNo2, telNo3** en Branch.
**Solo cuando:**
- Se conoce el **número absoluto** de elementos (máx. 3).
- El número es **estático** (no cambiará).
- El número **no es grande** (típicamente **≤ 10**).

### 4.6 Crear tablas de extracción
- Informes que deben correr en **horas pico**.
- Acceden a **datos derivados** y hacen **múltiples uniones** sobre las mismas relaciones, y **no necesitan estar siempre actualizados** (datos relativamente estáticos).
- Solución: una **tabla única altamente desnormalizada**, poblada normalmente por un **proceso batch nocturno**; los usuarios consultan directamente esa tabla.

### 4.7 Relaciones de partición
En vez de combinar, para relaciones (e índices) **muy grandes** se descomponen en **particiones**:
| Partición horizontal | Partición vertical |
|---|---|
| Distribuye las **tuplas** en varias relaciones más pequeñas | Distribuye los **atributos** en varias relaciones; **la clave primaria se duplica** para reconstruir |
(Es la misma idea de la fragmentación de BDD, módulo 05.)

---

## 5. Cómo elegir una técnica (guía para ejercicios)
| Síntoma del problema | Técnica recomendada |
|---|---|
| Dos tablas 1:1 siempre se consultan juntas | Combinar 1:1 |
| Consulta frecuente hace join solo para traer un nombre/descripción del padre | Duplicar atributo no clave en 1:\* |
| Hay que pasar por una tabla intermedia para relacionar dos entidades | Duplicar clave externa |
| Join de 3 tablas en \*:\* para traer 1 atributo | Duplicar atributo en la intermedia |
| Cantidad fija y pequeña de valores multivaluados (teléfonos, cuotas) | Grupo repetitivo |
| Reporte pesado con muchos joins y agregaciones, no necesita datos al segundo | Tabla de extracción (batch) |
| Tabla gigantesca con filas/atributos usados por grupos distintos | Partición horizontal/vertical |

## Preguntas de control
1. ¿Cuándo es apropiado desnormalizar (regla general)?
2. Nombra las 7 situaciones.
3. ¿Qué condiciones deben cumplirse para introducir grupos repetitivos?
4. ¿Qué desventaja tiene duplicar un atributo no clave y cómo se mitiga?
5. ¿Por qué la tabla de extracción se llena en batch nocturno?
6. ¿En qué se diferencia una partición vertical de una horizontal?

### Respuestas
4. Si cambia el valor original hay que actualizar todas las copias; se mitiga con triggers o procedimientos de sincronización.
5. Porque los datos no necesitan estar al segundo y así no se carga el sistema en horas pico.
