# Descripción del proyecto y modelo de negocio

Proyecto: Sistema de Gestión para Empresa de Home Staging
Base de datos: `HomeStaging` (PostgreSQL 17)
Aplicación: `ProjectDataBase` (Java 21, JavaFX 21, HikariCP)
Repositorio: https://github.com/becerrallan/ProyectoBaseDeDatos
Asignatura: Base de Datos I — UEES

---

## 1. El negocio

El *home staging* es el servicio de preparar y acondicionar un inmueble para acelerar su
venta o su arriendo. No se trata de una remodelación, sino de una intervención temporal y
controlada que combina limpieza profunda, pintura, reparaciones menores, mobiliario y
decoración de alquiler, y una sesión fotográfica profesional con la que el inmueble se
publica en el mercado.

El valor comercial del servicio está en la rotación. Un inmueble intervenido se anuncia
con mejor material gráfico, se percibe más amplio y habitable, y permanece menos tiempo
publicado. El cliente no contrata mobiliario: contrata la reducción de ese tiempo.

La empresa que se modela opera en Ecuador, con sede en Guayaquil y cobertura sobre el eje
Guayaquil – Samborondón – Durán, además de atención puntual en Quito, Cuenca, Manta y
Salinas. Ese contexto determina tres decisiones del modelo de datos. Los clientes se
identifican por cédula, RUC o pasaporte, valores recogidos en el tipo
`tipo_documento_enum`. Los montos se manejan en dólares estadounidenses. Y el cliente no
es necesariamente una persona natural: una parte importante de la facturación proviene de
inmobiliarias e inversionistas que contratan de forma recurrente, lo que obligó a
distinguir cuatro segmentos comerciales en el campo `tipo_cliente`.

## 2. Los actores

Siete entidades sostienen la operación. El **cliente** contrata el servicio, ya sea como
propietario del inmueble o como inmobiliaria que lo representa. La **propiedad** es el
inmueble que se interviene, y un mismo cliente puede registrar varios. La **diseñadora**
es la profesional responsable del proyecto: define el concepto y dirige la ejecución. El
**servicio** es el catálogo de lo que la empresa sabe hacer, con su precio base
referencial. El **fotógrafo** es un recurso externo que se contrata por sesión y se asigna
únicamente al servicio de fotografía. El **proveedor** suministra los artículos, y el
**artículo** es cada pieza concreta que se instala en un ambiente determinado, comprada o
alquilada según el caso.

## 3. El proceso operativo

El sistema modela el ciclo completo de una intervención, desde que el cliente solicita la
cotización hasta que se entrega el inmueble ambientado.

```
  1. SOLICITUD     El cliente registra su propiedad y pide una cotización.
        │           Se crean los registros de CLIENTE y PROPIEDAD.
        ▼
  2. VISITA        La diseñadora acude al inmueble y levanta el diagnóstico.
        │           Se abre el PROYECTO, que pasa de SOLICITADO a EN_VISITA.
        ▼
  3. PROPUESTA     Se arma el paquete: qué servicios se aplican y a qué costo.
        │           Se crean las líneas de PROYECTO_SERVICIO.
        ▼
  4. EJECUCIÓN     Se compran o alquilan los artículos y se ejecutan los servicios.
        │           Se registran los ARTICULO de cada línea. El proyecto pasa a
        │           EN_EJECUCION.
        ▼
  5. COBRO         El cliente abona: anticipo, abonos parciales o pago total.
        │           Se registran los PAGO contra el proyecto.
        ▼
  6. CIERRE        Se entrega el inmueble intervenido y el material fotográfico.
                    El proyecto pasa a FINALIZADO.
```

Cada una de esas escrituras queda registrada en la tabla `control_cambio`, que audita
toda operación de inserción, actualización y borrado sobre las diez tablas de negocio.

## 4. El proceso transaccional

De todo el flujo anterior, el punto en que la operación debe ser atómica es el cierre del
contrato, entre los pasos 3 y 5. Cuando el cliente acepta la propuesta hay que crear en un
solo acto tres cosas: la cabecera del proyecto, con su propiedad, diseñadora, fechas,
presupuesto y prioridad; las líneas de servicio que componen el paquete contratado; y el
pago inicial que confirma el compromiso.

Si cualquiera de los tres falla, ninguno debe quedar registrado. Un proyecto sin servicios
es un contrato vacío que no se puede facturar. Unas líneas de servicio sin proyecto son
registros huérfanos que violan la integridad referencial. Y un anticipo asentado sobre un
proyecto que nunca llegó a crearse es, sencillamente, un problema contable.

Por esa razón el proceso se implementó como una transacción explícita en
`TransaccionDAO.registrarProyectoCompleto()`, con `setAutoCommit(false)` al inicio,
`commit()` al final y `rollback()` ante cualquier `SQLException`. El detalle técnico se
desarrolla en el documento del modelo relacional.

## 5. Reglas de negocio

Las reglas siguientes definen la coherencia del negocio y son las que el modelo debe
garantizar. Las siete primeras quedaron resueltas por la estructura misma de la base:
claves foráneas obligatorias, separación de atributos, tipos enumerados y restricciones de
verificación. Las tres siguientes no se pueden expresar con una restricción declarativa y
se implementaron como triggers, porque deben cumplirse aunque el dato entre desde pgAdmin
o desde un script, y no solo desde los formularios de la aplicación.

| Regla | Enunciado | Mecanismo |
|---|---|---|
| R1 | Toda propiedad pertenece a un cliente registrado | Clave foránea `propiedad → cliente`, no nula |
| R2 | Todo proyecto se ejecuta sobre una propiedad y lo dirige una diseñadora | Claves foráneas no nulas a `propiedad` y `disenadora` |
| R3 | Un mismo servicio se cobra distinto según el proyecto | `proyecto_servicio.costo` separado de `servicio.precio_base` |
| R4 | Los artículos pertenecen a una ejecución de servicio concreta | Clave foránea `articulo → proyecto_servicio` |
| R5 | Los estados operativos admiten solo valores previstos | Tipos `ENUM` para cada dominio cerrado |
| R6 | La calificación de un proveedor va de 1 a 5 | `CHECK (calificacion BETWEEN 1 AND 5)` |
| R7 | Toda modificación de datos queda auditada | Diez triggers sobre `control_cambio` |
| R8 | El cronograma debe respetar solicitud ≤ visita ≤ inicio ≤ fin | Trigger `trg_validar_fechas_proyecto` |
| R9 | El costo final del proyecto es la suma real de sus servicios | Trigger `trg_recalcular_costo_proyecto` |
| R10 | Los abonos no pueden superar el valor del proyecto | Trigger `trg_validar_pago_proyecto` |

En el anexo de triggers y funciones se documentan además otras cuatro reglas que se
evaluaron —restringir el fotógrafo a los servicios de fotografía, sincronizar el estado de
la propiedad con el del proyecto, exigir proveedor en los artículos comprados y bloquear la
modificación de proyectos cerrados— y que se dejaron descritas sin activar, por decisión
del equipo, para no endurecer el modelo más allá de lo que el alcance del curso requiere.

## 6. Alcance de la aplicación

La aplicación de escritorio ofrece un panel de indicadores, el mantenimiento completo de
las diez tablas de negocio, un módulo de reportes que consume funciones almacenadas, la
carga masiva de los archivos derivados de la normalización, el registro transaccional de
un proyecto completo y la consulta de la bitácora de auditoría.

Su arquitectura sigue una separación en capas:

```
  Vistas (JavaFX)  →  Controladores  →  DAO  →  ConexionDB (HikariCP)  →  PostgreSQL
                                                                              │
                                                        Procedimientos almacenados,
                                                        funciones y triggers
```

Conviene señalar una decisión de diseño deliberada: el mantenimiento de datos no se
resuelve con SQL embebido en el código Java, sino invocando procedimientos almacenados
mediante `CALL`. Esto mantiene la lógica de datos dentro del motor, permite versionar y
auditar las reglas en un solo lugar, y es coherente con el objetivo de la asignatura. La
única excepción es el módulo de carga masiva, y el motivo de esa excepción se explica en
su propio apartado.
