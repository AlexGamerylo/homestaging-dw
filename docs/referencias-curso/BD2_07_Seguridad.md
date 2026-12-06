# Módulo 14 — Seguridad en las bases de datos

> Fuente: diapositivas `05_Seguridad` (Connolly & Begg).
> Objetivos: (1) conceptualizar la seguridad de la BD; (2) revisar las amenazas y las contramedidas.

---

## 1. Introducción
- La seguridad no se aplica solo a los datos: una infracción puede afectar otras partes del sistema y, por rebote, a la BD.
- La seguridad de la BD abarca **hardware, software, personas y datos**.
- Se requieren **controles apropiados**, definidos según los objetivos de misión del sistema.
- Antes se descuidaba; hoy se reconoce porque hay cada vez más datos críticos y su **pérdida o falta de disponibilidad sería desastrosa**.

### Las 5 situaciones de pérdida que se buscan evitar
1. **Robo y fraude**
2. **Pérdida de confidencialidad** (secreto)
3. **Pérdida de privacidad**
4. **Pérdida de integridad**
5. **Pérdida de disponibilidad**

## 2. Amenazas
- **Amenaza:** situación o evento (persona, acción o circunstancia) que **probablemente cause daño** a la organización.
- El daño puede ser **tangible** (pérdida de hardware, software, datos) o **intangible** (pérdida de credibilidad o confianza de clientes).
- Es difícil identificar todas; **como mínimo** hay que identificar las **más graves**.
- Pueden ser **intencionales o no**; el impacto es el mismo.
- Las intencionales las cometen **usuarios autorizados, no autorizados y externos**.
- Cada amenaza es una posible **violación de seguridad** con cierto impacto. Ejemplo: "ver y divulgar datos no autorizados" → robo y fraude, pérdida de confidencialidad y de privacidad.
- Cuánto sufre la organización depende de las **contramedidas y planes de contingencia**. Ej.: si falla el disco, todo se detiene hasta resolverlo; la recuperación depende de **cuándo fue el último backup** y del **tiempo de restauración**.

### Ejemplos de amenazas (tabla de la clase, traducida)
| Amenaza | Impacta en |
|---|---|
| Usar los medios de acceso de otra persona | Robo/fraude, confidencialidad, privacidad |
| Modificación o copia no autorizada de datos | Robo/fraude, confidencialidad, privacidad, integridad |
| Alteración de programas | Robo/fraude, confidencialidad, privacidad, integridad, disponibilidad |
| Políticas inadecuadas que mezclan salida confidencial y normal | Robo/fraude, confidencialidad, privacidad |
| Intervención de líneas (wire tapping) | Robo/fraude, confidencialidad, privacidad |
| Entrada ilegal de hackers | Robo/fraude, confidencialidad, privacidad |
| Chantaje | Robo/fraude, confidencialidad, privacidad |
| Crear "puertas traseras" (trapdoor) | Robo/fraude, confidencialidad, privacidad |
| Robo de datos, programas y equipos | Robo/fraude, confidencialidad, privacidad, disponibilidad |
| Falla de los mecanismos de seguridad que da más acceso del normal | Confidencialidad, privacidad, integridad |
| Falta de personal o huelgas | Disponibilidad |
| Capacitación inadecuada del personal | Confidencialidad, privacidad, integridad, disponibilidad |
| Ver y divulgar datos no autorizados | Robo/fraude, confidencialidad, privacidad |
| Interferencia electrónica y radiación | Integridad, disponibilidad |
| Corrupción de datos por cortes o picos de energía | Integridad, disponibilidad |
| Incendio, inundación, bomba | Integridad, disponibilidad |
| Daño físico al equipo | Integridad, disponibilidad |
| Rotura o desconexión de cables | Integridad, disponibilidad |
| Introducción de virus | Integridad, disponibilidad |
(⚠️ La lista de amenazas es la de la diapositiva, pero las columnas de impacto se perdieron al extraer el PDF; los impactos de arriba son
una **aproximación razonada** — revisar contra la tabla original de Connolly & Begg. Lo importante es saber relacionar amenaza ↔ tipo de pérdida.)

## 3. Contramedidas
Van desde **controles físicos** hasta **procedimientos administrativos**.
> **La seguridad de un DBMS es tan buena como la del sistema operativo**, por su estrecha asociación.

**Controles basados en computadora (entorno multiusuario):**
1. Autorización · 2. Controles de acceso · 3. Vistas · 4. Copia de seguridad y recuperación · 5. Integridad · 6. Cifrado · 7. Tecnología RAID

### 3.1 Autorización
- **Concesión de un derecho o privilegio** que permite a un **sujeto** tener acceso legítimo a un sistema o a un objeto.
- Gobierna **a qué** puede acceder un usuario y **qué puede hacer** con ello.
- Implica **autenticación** del sujeto.
  - **Sujeto:** usuario o programa.
  - **Objeto:** tabla, vista, procedimiento, disparador u otro objeto de la BD.

### 3.2 Control de accesos
- Basado en **conceder (GRANT) y revocar (REVOKE) privilegios**.
- Un privilegio permite crear o acceder (leer, escribir, modificar) un objeto, o ejecutar utilidades del DBMS.
- **Principio de mínimo privilegio:** dar un privilegio **solo si el usuario no puede hacer su trabajo sin él**; el exceso compromete la seguridad.
- Quien **crea** un objeto obtiene **automáticamente todos los privilegios** sobre él; el DBMS registra cómo se otorgan y revocan.
```sql
GRANT SELECT, INSERT ON venta TO cajero;
REVOKE INSERT ON venta FROM cajero;
```

### 3.3 Vistas
- **Vista:** resultado **dinámico** de una o más operaciones relacionales sobre relaciones base; **relación virtual** que no existe físicamente y se produce al momento de la solicitud.
- Mecanismo de seguridad **potente y flexible**: oculta partes de la BD.
- El usuario **no sabe** que faltan atributos o filas.
- Se da privilegio sobre la **vista**, no sobre las tablas base → **más restrictivo** que dar privilegios sobre las tablas.
```sql
CREATE VIEW cliente_caja AS SELECT id_cli, nombre, ciudad FROM cliente;
GRANT SELECT ON cliente_caja TO cajero;   -- no ve email, puntos, etc.
```
(Nótese el parecido con la fragmentación vertical de CLIENTE en FarmaCosta.)

### 3.4 Copia de seguridad y recuperación
- El DBMS debe ofrecer **respaldo** para recuperar tras una falla.
- Hacer copias de la **BD y del archivo de registro (log)** a intervalos regulares y guardarlas en **ubicación segura**.
- Ante una falla: **backup + log** → restaurar al **último estado consistente**.
- **Journaling (registro en diario):** rastrea el estado de las transacciones y los cambios.
  - **Con log:** se recupera hasta el último estado consistente conocido.
  - **Sin log:** solo se puede restaurar el último backup y se **pierden todos los cambios posteriores**.

### 3.5 Integridad
Las **restricciones de integridad** (PK, FK, CHECK, NOT NULL…) evitan que los datos se vuelvan inválidos y den resultados engañosos.

### 3.6 Cifrado (encriptación)
- Codificar datos sensibles contra amenazas externas; también protege datos **transmitidos por la red**.
- Costo: **degradación del rendimiento** por el tiempo de decodificar.
- **Irreversible:** no permite conocer los datos originales, pero sirve para estadísticas (p. ej. hash).
- **Reversible:** la más usada. Un **criptosistema** incluye:
  1. **Clave de cifrado** · 2. **Algoritmo de cifrado** (texto plano → cifrado) · 3. **Clave de descifrado** · 4. **Algoritmo de descifrado** (cifrado → texto plano).

### 3.7 RAID (Redundant Array of Independent Disks)
- El hardware debe ser **tolerante a fallas**: componentes redundantes para discos, controladoras, CPU, fuentes de poder y ventiladores.
- Los **discos** son los componentes **más vulnerables** (menor tiempo entre fallas).
- Antes "Inexpensive", hoy "**Independent**".
- **Rendimiento** por **fragmentación de datos (striping):** los datos se dividen en particiones de igual tamaño repartidas en varios discos → parecen un disco grande y rápido; permite **E/S en paralelo** y **balancea la carga**.
- **Confiabilidad** por información redundante: **esquema de paridad** (un bit que indica si la cantidad de 1 es par o impar; detecta corrupción) o **esquema de corrección de errores** (dos o más bits extra; puede **reconstruir** el dato si se corrompe un bit).

## Preguntas de control
1. ¿Qué 4 elementos abarca la seguridad de una BD?
2. Nombra las 5 situaciones de pérdida.
3. Diferencia entre daño tangible e intangible, con ejemplo.
4. ¿Qué es autorización? ¿Qué es sujeto y objeto?
5. ¿Por qué una vista es más restrictiva que un privilegio sobre la tabla base?
6. ¿Qué se pierde si no hay journaling?
7. Diferencia entre cifrado reversible e irreversible.
8. ¿Cómo mejora RAID el rendimiento y cómo la confiabilidad?
9. ¿Qué amenaza afecta solo la disponibilidad?

### Respuestas
6. Todos los cambios desde el último backup.
8. Rendimiento: striping (E/S paralela). Confiabilidad: paridad o corrección de errores.
9. Falta de personal o huelgas.
