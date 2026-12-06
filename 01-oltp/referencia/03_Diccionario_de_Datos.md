# Diccionario de Datos

Base de datos: `HomeStaging` — PostgreSQL
Esquema: `public`
Fuente: `schema.sql` / `HomeStaging_Backup.sql` del repositorio

Convenciones: `PK` clave primaria · `FK` clave foránea · `NN` no nulo ·
`AI` autoincremental (`serial`)

---

## 1. `cliente`

Persona natural o jurídica que contrata el servicio de home staging. Puede ser el
propietario del inmueble o una inmobiliaria que lo representa.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `documento` | `varchar(20)` | PK, NN | Cédula, RUC o pasaporte. Identificador natural del cliente. |
| `tipo_documento` | `tipo_documento_enum` | NN | Tipo de identificación: CÉDULA, RUC o PASAPORTE. |
| `nombre` | `varchar(50)` | NN | Nombres del cliente o razón social. |
| `apellido` | `varchar(50)` | NN | Apellidos del cliente. |
| `tipo_cliente` | `varchar(20)` | NN | Segmento comercial: Particular, Propietario, Inmobiliaria, Inversionista. |
| `telefono` | `varchar(15)` | | Teléfono de contacto. |
| `email` | `varchar(100)` | | Correo electrónico. |
| `ciudad` | `varchar(50)` | | Ciudad de residencia o domicilio fiscal. |
| `direccion` | `varchar(100)` | | Dirección de contacto del cliente (no la del inmueble). |
| `fecha_registro` | `date` | | Fecha de alta del cliente en el sistema. |

---

## 2. `propiedad`

Inmueble sobre el cual se ejecuta la intervención. Un cliente puede registrar varios.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `id_propiedad` | `integer` | PK, AI, NN | Identificador interno del inmueble. |
| `direccion` | `varchar(100)` | NN | Dirección física del inmueble. |
| `ciudad` | `varchar(50)` | NN | Ciudad donde se ubica. |
| `barrio` | `varchar(50)` | | Sector o ciudadela. |
| `tipo` | `tipo_propiedad_enum` | NN | Casa, Apartamento, Loft, Penthouse, Local Comercial, Oficina, Finca. |
| `m2` | `numeric(8,2)` | | Superficie en metros cuadrados. |
| `habitaciones` | `smallint` | | Número de dormitorios. |
| `banos` | `smallint` | | Número de baños. |
| `estrato` | `smallint` | | Nivel socioeconómico del sector (1–6). Ver nota al final. |
| `estado` | `estado_propiedad_enum` | | Disponible, Ocupada, En Remodelación, Vendida. |
| `amoblada` | `boolean` | | Indica si el inmueble ya cuenta con mobiliario propio. |
| `objetivo` | `objetivo_propiedad_enum` | | Fin comercial: Venta, Arriendo, Airbnb, Vitrinismo. |
| `valor_estimado` | `numeric(15,0)` | | Valor comercial estimado del inmueble (USD). |
| `cliente_documento` | `varchar(20)` | FK → `cliente.documento`, NN | Titular del inmueble. |

---

## 3. `disenadora`

Profesional de diseño de interiores responsable de dirigir los proyectos.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `documento` | `varchar(20)` | PK, NN | Cédula de la diseñadora. |
| `nombre` | `varchar(50)` | NN | Nombres. |
| `apellido` | `varchar(50)` | NN | Apellidos. |
| `especialidad` | `especialidad_disenadora_enum` | | Estilo de especialización: Minimalista, Clásico, Moderno, Escandinavo, Industrial, Bohemio, Contemporáneo, Rústico. |
| `telefono` | `varchar(15)` | | Teléfono de contacto. |
| `email` | `varchar(100)` | | Correo corporativo. |
| `fecha_ingreso` | `date` | | Fecha de vinculación a la empresa. |
| `tarifa_hora` | `numeric(10,0)` | | Costo por hora de la profesional (USD). |

---

## 4. `fotografo`

Recurso externo contratado para la sesión fotográfica del inmueble intervenido.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `documento` | `varchar(20)` | PK, NN | Cédula o RUC del fotógrafo. |
| `nombre` | `varchar(100)` | NN | Nombre completo o nombre comercial. |
| `telefono` | `varchar(15)` | | Teléfono de contacto. |
| `email` | `varchar(100)` | | Correo electrónico. |
| `tarifa_sesion` | `numeric(12,0)` | | Costo por sesión fotográfica (USD). |
| `portafolio_url` | `varchar(100)` | | Enlace al portafolio del profesional. |

---

## 5. `proveedor`

Empresa que suministra los artículos utilizados en la ambientación.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `nit` | `varchar(20)` | PK, NN | Identificador tributario del proveedor (RUC). |
| `nombre` | `varchar(100)` | NN | Razón social. |
| `categoria` | `categoria_proveedor_enum` | | Muebles, Decoración, Iluminación, Textiles, Electrodomésticos, Ferretería, Otros. |
| `ciudad` | `varchar(50)` | | Ciudad de operación. |
| `telefono` | `varchar(15)` | | Teléfono comercial. |
| `email` | `varchar(100)` | | Correo de contacto. |
| `calificacion` | `smallint` | `CHECK (BETWEEN 1 AND 5)` | Evaluación interna del proveedor, de 1 a 5. |

---

## 6. `servicio`

Catálogo de servicios que ofrece la empresa, con su precio referencial.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `id_servicio` | `integer` | PK, AI, NN | Identificador del servicio. |
| `nombre` | `varchar(50)` | NN | Nombre comercial del servicio. |
| `categoria` | `categoria_servicio_enum` | | Diseño Interior, Fotografía, Limpieza, Pintura, Transporte, Jardinería, Plomería, Electricidad. |
| `precio_base` | `numeric(12,0)` | NN | Precio de catálogo, referencial (USD). |
| `duracion_estimada_dias` | `smallint` | | Días estimados de ejecución. |

> El precio realmente cobrado en cada proyecto se registra en `proyecto_servicio.costo`,
> no aquí. Ver `02_Proceso_de_Normalizacion.md`, sección 2FN.

---

## 7. `proyecto`

Contrato de intervención sobre una propiedad. Es la entidad central del negocio.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `codigo` | `varchar(20)` | PK, NN | Código de contrato (formato `PRJ-AAAA-NNN`). |
| `id_propiedad` | `integer` | FK → `propiedad`, NN | Inmueble intervenido. |
| `disenadora_documento` | `varchar(20)` | FK → `disenadora`, NN | Profesional responsable. |
| `fecha_solicitud` | `date` | | Fecha en que el cliente solicita el servicio. |
| `fecha_visita` | `date` | | Fecha del diagnóstico en sitio. |
| `fecha_inicio` | `date` | | Inicio de la ejecución. |
| `fecha_fin` | `date` | | Cierre y entrega del proyecto. |
| `estado` | `estado_proyecto_enum` | NN | SOLICITADO, EN_VISITA, EN_EJECUCION, FINALIZADO, CANCELADO. |
| `presupuesto` | `numeric(15,0)` | | Valor cotizado al cliente (USD). |
| `costo_final` | `numeric(15,0)` | | Costo real ejecutado (USD). |
| `prioridad` | `prioridad_proyecto_enum` | | BAJA, MEDIA, ALTA, URGENTE. |
| `observaciones` | `text` | | Notas del diagnóstico y del cierre. |

---

## 8. `proyecto_servicio`

Entidad asociativa. Representa **la ejecución de un servicio dentro de un proyecto**, con
su costo, fecha y estado propios. Resuelve la relación muchos-a-muchos entre `proyecto` y
`servicio`.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `id_proyecto_servicio` | `integer` | PK, AI, NN | Identificador de la línea de servicio. |
| `proyecto_codigo` | `varchar(20)` | FK → `proyecto`, NN | Proyecto al que pertenece. |
| `id_servicio` | `integer` | FK → `servicio`, NN | Servicio del catálogo aplicado. |
| `costo` | `numeric(12,0)` | | Valor realmente cobrado por este servicio en este proyecto (USD). |
| `fecha_ejecucion` | `date` | | Fecha en que se ejecutó. |
| `estado` | `estado_proyecto_servicio_enum` | | PENDIENTE, EN_PROGRESO, COMPLETADO, CANCELADO. |
| `fotografo_documento` | `varchar(20)` | FK → `fotografo` | Fotógrafo asignado. Solo aplica a servicios de categoría Fotografía. |

---

## 9. `articulo`

Pieza de mobiliario o decoración empleada en una ejecución de servicio concreta.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `id_articulo` | `integer` | PK, AI, NN | Identificador del artículo. |
| `nombre` | `varchar(100)` | NN | Descripción de la pieza. |
| `categoria` | `categoria_articulo_enum` | | Mueble, Cuadro, Alfombra, Iluminación, Accesorio, Textil, Electrodoméstico. |
| `ambiente` | `ambiente_articulo_enum` | | Ambiente destino: Sala, Comedor, Cocina, Alcoba Principal, Alcoba Secundaria, Baño, Terraza, Estudio, Jardín. |
| `cantidad` | `integer` | NN, `DEFAULT 1` | Unidades utilizadas. |
| `precio_unitario` | `numeric(12,0)` | | Costo por unidad (USD). |
| `estado_compra` | `estado_compra_articulo_enum` | | PENDIENTE, COMPRADO, ALQUILADO, DEVUELTO. |
| `id_proyecto_servicio` | `integer` | FK → `proyecto_servicio`, NN | Ejecución de servicio a la que pertenece. |
| `proveedor_nit` | `varchar(20)` | FK → `proveedor` | Proveedor que lo suministró. |

---

## 10. `pago`

Abono realizado por el cliente contra un proyecto. Un proyecto admite varios pagos
(anticipo + abonos parciales + saldo).

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `numero_factura` | `varchar(20)` | PK, NN | Número de factura o comprobante. |
| `proyecto_codigo` | `varchar(20)` | FK → `proyecto`, NN | Proyecto que se está pagando. |
| `monto` | `numeric(15,0)` | NN | Valor del abono (USD). |
| `metodo` | `metodo_pago_enum` | | Efectivo, Transferencia, Tarjeta Crédito, Tarjeta Débito, Cheque. |
| `fecha` | `date` | | Fecha del pago. |
| `tipo` | `tipo_pago_enum` | | Anticipo, Abono, Pago Total. |
| `estado` | `estado_pago_enum` | | PENDIENTE, PAGADO, ANULADO. |

---

## 11. `control_cambio`

**Tabla de auditoría exigida por el enunciado.** Registra toda operación de escritura
sobre las diez tablas de negocio. No tiene claves foráneas por diseño: la bitácora debe
sobrevivir al borrado de los registros que audita.

| Columna | Tipo | Restricción | Descripción |
|---|---|---|---|
| `id_cambio` | `integer` | PK, AI, NN | Identificador del evento. |
| `usuario` | `varchar(60)` | NN | Usuario de base de datos que ejecutó la operación (`current_user`). |
| `fecha` | `timestamp` | NN, `DEFAULT now()` | Fecha y hora exactas del evento. |
| `accion` | `varchar(80)` | NN | Operación realizada: INSERT, UPDATE o DELETE (`TG_OP`). |
| `objeto` | `varchar(80)` | NN | Tabla afectada (`TG_TABLE_NAME`). |

Se alimenta mediante la función `registrar_cambio()` y **diez triggers**
`AFTER INSERT OR UPDATE OR DELETE FOR EACH ROW`, uno por cada tabla de negocio:
`trg_cliente`, `trg_propiedad`, `trg_disenadora`, `trg_fotografo`, `trg_proveedor`,
`trg_servicio`, `trg_proyecto`, `trg_proyecto_servicio`, `trg_articulo`, `trg_pago`.

---

## 12. Tipos de dato definidos (`ENUM`)

| Tipo | Valores |
|---|---|
| `tipo_documento_enum` | CÉDULA, RUC, PASAPORTE |
| `tipo_cliente_enum` | Inmobiliaria, Particular, Propietario, Inversionista |
| `tipo_propiedad_enum` | Casa, Apartamento, Loft, Penthouse, Local Comercial, Oficina, Finca |
| `estado_propiedad_enum` | Disponible, Ocupada, En Remodelación, Vendida |
| `objetivo_propiedad_enum` | Venta, Arriendo, Airbnb, Vitrinismo |
| `estado_proyecto_enum` | SOLICITADO, EN_VISITA, EN_EJECUCION, FINALIZADO, CANCELADO |
| `prioridad_proyecto_enum` | BAJA, MEDIA, ALTA, URGENTE |
| `categoria_servicio_enum` | Diseño Interior, Fotografía, Limpieza, Pintura, Transporte, Jardinería, Plomería, Electricidad |
| `estado_proyecto_servicio_enum` | PENDIENTE, EN_PROGRESO, COMPLETADO, CANCELADO |
| `categoria_articulo_enum` | Mueble, Cuadro, Alfombra, Iluminación, Accesorio, Textil, Electrodoméstico |
| `ambiente_articulo_enum` | Sala, Comedor, Cocina, Alcoba Principal, Alcoba Secundaria, Baño, Terraza, Estudio, Jardín |
| `estado_compra_articulo_enum` | PENDIENTE, COMPRADO, ALQUILADO, DEVUELTO |
| `categoria_proveedor_enum` | Muebles, Decoración, Iluminación, Textiles, Electrodomésticos, Ferretería, Otros |
| `especialidad_disenadora_enum` | Minimalista, Clásico, Moderno, Escandinavo, Industrial, Bohemio, Contemporáneo, Rústico |
| `metodo_pago_enum` | Efectivo, Transferencia, Tarjeta Crédito, Tarjeta Débito, Cheque |
| `tipo_pago_enum` | Anticipo, Abono, Pago Total |
| `estado_pago_enum` | PENDIENTE, PAGADO, ANULADO |

---

## 13. Notas de implementación

**Sobre `propiedad.estrato`.** El campo proviene del conjunto de datos original y usa la
escala 1–6 de estratificación socioeconómica. En el contexto ecuatoriano se interpreta
como *nivel socioeconómico del sector*, indicador que la empresa usa para calibrar el
presupuesto y el estilo de la ambientación. Queda pendiente evaluar su renombramiento.

**Sobre `proveedor.nit`.** El nombre de la columna es heredado del conjunto de datos
original; el contenido corresponde al **RUC** del proveedor. Queda pendiente su
renombramiento a `ruc`.

**Sobre `cliente.tipo_cliente`.** Es la única columna de dominio cerrado que se
implementó como `varchar(20)` en lugar del tipo `tipo_cliente_enum`, que sí existe en la
base. Queda pendiente su migración.

**Sobre la precisión de los montos.** Las columnas monetarias están definidas con escala
cero (`numeric(15,0)`, `numeric(12,0)`), sin decimales. Queda pendiente su migración a
`numeric(12,2)` para representar centavos.

> Los tres puntos pendientes están consolidados en `07_Pendientes_Tecnicos.md`.
