# Modelo Relacional

Base de datos: `HomeStaging` — PostgreSQL
**11 tablas · 11 claves primarias · 9 claves foráneas · 17 tipos ENUM · 13 triggers activos**

> A los 10 triggers de auditoría se suman 3 triggers de regla de negocio, definidos en
> `sql/01_triggers_negocio.sql` y documentados en `06_Triggers_y_Funciones.md`.

---

## 1. Esquema relacional en notación textual

La clave primaria va <u>subrayada</u>; las claves foráneas se indican con *FK*.

```
CLIENTE      ( documento, tipo_documento, nombre, apellido, tipo_cliente,
               telefono, email, ciudad, direccion, fecha_registro )

PROPIEDAD    ( id_propiedad, direccion, ciudad, barrio, tipo, m2, habitaciones,
               banos, estrato, estado, amoblada, objetivo, valor_estimado,
               cliente_documento )
               FK cliente_documento → CLIENTE(documento)

DISENADORA   ( documento, nombre, apellido, especialidad, telefono, email,
               fecha_ingreso, tarifa_hora )

FOTOGRAFO    ( documento, nombre, telefono, email, tarifa_sesion, portafolio_url )

PROVEEDOR    ( nit, nombre, categoria, ciudad, telefono, email, calificacion )

SERVICIO     ( id_servicio, nombre, categoria, precio_base, duracion_estimada_dias )

PROYECTO     ( codigo, id_propiedad, disenadora_documento, fecha_solicitud,
               fecha_visita, fecha_inicio, fecha_fin, estado, presupuesto,
               costo_final, prioridad, observaciones )
               FK id_propiedad         → PROPIEDAD(id_propiedad)
               FK disenadora_documento → DISENADORA(documento)

PROYECTO_SERVICIO ( id_proyecto_servicio, proyecto_codigo, id_servicio, costo,
                    fecha_ejecucion, estado, fotografo_documento )
               FK proyecto_codigo     → PROYECTO(codigo)
               FK id_servicio         → SERVICIO(id_servicio)
               FK fotografo_documento → FOTOGRAFO(documento)   [opcional]

ARTICULO     ( id_articulo, nombre, categoria, ambiente, cantidad, precio_unitario,
               estado_compra, id_proyecto_servicio, proveedor_nit )
               FK id_proyecto_servicio → PROYECTO_SERVICIO(id_proyecto_servicio)
               FK proveedor_nit        → PROVEEDOR(nit)        [opcional]

PAGO         ( numero_factura, proyecto_codigo, monto, metodo, fecha, tipo, estado )
               FK proyecto_codigo → PROYECTO(codigo)

CONTROL_CAMBIO ( id_cambio, usuario, fecha, accion, objeto )
               — sin claves foráneas, por diseño
```

---

## 2. Diagrama entidad-relación

```mermaid
erDiagram
    CLIENTE ||--o{ PROPIEDAD : posee
    PROPIEDAD ||--o{ PROYECTO : "se interviene en"
    DISENADORA ||--o{ PROYECTO : dirige
    PROYECTO ||--o{ PROYECTO_SERVICIO : "se compone de"
    SERVICIO ||--o{ PROYECTO_SERVICIO : "se aplica en"
    FOTOGRAFO |o--o{ PROYECTO_SERVICIO : cubre
    PROYECTO_SERVICIO ||--o{ ARTICULO : utiliza
    PROVEEDOR |o--o{ ARTICULO : suministra
    PROYECTO ||--o{ PAGO : recibe

    CLIENTE {
        varchar documento PK
        enum tipo_documento
        varchar tipo_cliente
    }
    PROPIEDAD {
        serial id_propiedad PK
        varchar cliente_documento FK
        enum tipo
        enum estado
        enum objetivo
    }
    DISENADORA {
        varchar documento PK
        enum especialidad
        numeric tarifa_hora
    }
    PROYECTO {
        varchar codigo PK
        int id_propiedad FK
        varchar disenadora_documento FK
        enum estado
        numeric presupuesto
        numeric costo_final
    }
    SERVICIO {
        serial id_servicio PK
        enum categoria
        numeric precio_base
    }
    PROYECTO_SERVICIO {
        serial id_proyecto_servicio PK
        varchar proyecto_codigo FK
        int id_servicio FK
        varchar fotografo_documento FK
        numeric costo
        enum estado
    }
    FOTOGRAFO {
        varchar documento PK
        numeric tarifa_sesion
    }
    ARTICULO {
        serial id_articulo PK
        int id_proyecto_servicio FK
        varchar proveedor_nit FK
        enum categoria
        enum ambiente
        enum estado_compra
    }
    PROVEEDOR {
        varchar nit PK
        enum categoria
        smallint calificacion
    }
    PAGO {
        varchar numero_factura PK
        varchar proyecto_codigo FK
        numeric monto
        enum metodo
        enum estado
    }
```

> Las relaciones marcadas con `|o` son opcionales (la clave foránea admite `NULL`).
> Este diagrama se renderiza automáticamente en GitHub y en cualquier visor de Markdown
> con soporte Mermaid. La versión en texto plano equivalente está a continuación.

### Versión en texto plano

```
   ┌──────────────┐                                    ┌──────────────┐
   │   CLIENTE    │                                    │  DISENADORA  │
   │──────────────│                                    │──────────────│
   │ PK documento │                                    │ PK documento │
   └──────┬───────┘                                    └──────┬───────┘
          │ 1                                                 │ 1
          │                                                   │
          │ posee                                             │ dirige
          │                                                   │
          │ N                                                 │ N
   ┌──────▼───────┐          1               N          ┌─────▼────────┐
   │  PROPIEDAD   │──────── se interviene en ──────────▶│   PROYECTO   │
   │──────────────│                                     │──────────────│
   │ PK id_propie.│                                     │ PK codigo    │
   │ FK cliente_d.│                                     │ FK id_propie.│
   └──────────────┘                                     │ FK disenad._d│
                                                        └───┬──────┬───┘
                        ┌───────────────────────────────────┘      │ 1
                        │ 1                                        │
                        │                                          │ recibe
                        │ se compone de                            │
                        │                                          │ N
                        │ N                                   ┌────▼─────┐
   ┌──────────────┐  N  │  ┌──────────────────────┐           │   PAGO   │
   │   SERVICIO   │─────┴─▶│  PROYECTO_SERVICIO   │           │──────────│
   │──────────────│  1     │──────────────────────│           │ PK num_f.│
   │ PK id_servic.│        │ PK id_proyecto_serv. │           │ FK proy._│
   └──────────────┘        │ FK proyecto_codigo   │           └──────────┘
                           │ FK id_servicio       │
   ┌──────────────┐  1     │ FK fotografo_doc. (o)│
   │  FOTOGRAFO   │───────▶│                      │
   │──────────────│  N     └──────────┬───────────┘
   │ PK documento │                   │ 1
   └──────────────┘                   │
                                      │ utiliza
                                      │
                                      │ N
   ┌──────────────┐  1        N  ┌────▼─────────┐
   │  PROVEEDOR   │─ suministra ─▶│   ARTICULO   │
   │──────────────│               │──────────────│
   │ PK nit       │               │ PK id_articu.│
   └──────────────┘               │ FK id_proy_s.│
                                  │ FK proveedor.│
                                  └──────────────┘

   ┌───────────────────────────────────────────────────────────┐
   │                     CONTROL_CAMBIO                        │
   │───────────────────────────────────────────────────────────│
   │ PK id_cambio │ usuario │ fecha │ accion │ objeto           │
   │                                                           │
   │  ◀── alimentada por 10 triggers AFTER I/U/D sobre todas    │
   │      las tablas de negocio. Sin FK: la bitácora debe       │
   │      sobrevivir al borrado de lo que audita.               │
   └───────────────────────────────────────────────────────────┘

   (o) = relación opcional (FK admite NULL)
```

---

## 3. Cardinalidades

| Relación | Cardinalidad | Obligatoriedad | Lectura |
|---|---|---|---|
| `cliente` — `propiedad` | 1:N | Obligatoria | Un cliente posee una o varias propiedades; toda propiedad tiene un titular. |
| `propiedad` — `proyecto` | 1:N | Obligatoria | Sobre una propiedad pueden ejecutarse varios proyectos en el tiempo. |
| `disenadora` — `proyecto` | 1:N | Obligatoria | Una diseñadora dirige varios proyectos; todo proyecto tiene una responsable. |
| `proyecto` — `proyecto_servicio` | 1:N | Obligatoria | Un proyecto se compone de varias líneas de servicio. |
| `servicio` — `proyecto_servicio` | 1:N | Obligatoria | Un servicio del catálogo se aplica en muchos proyectos. |
| `fotografo` — `proyecto_servicio` | 1:N | Opcional | Solo las líneas de servicio de categoría Fotografía llevan fotógrafo. |
| `proyecto_servicio` — `articulo` | 1:N | Obligatoria | Cada artículo pertenece a una ejecución de servicio concreta. |
| `proveedor` — `articulo` | 1:N | Opcional | Un artículo puede aún no tener proveedor asignado (estado PENDIENTE). |
| `proyecto` — `pago` | 1:N | Obligatoria | Un proyecto admite anticipo, abonos parciales y saldo. |

### Relación muchos a muchos resuelta

```
   PROYECTO  ──N────< PROYECTO_SERVICIO >────N──  SERVICIO
                              │
                              └── atributos propios de la relación:
                                  costo, fecha_ejecucion, estado,
                                  fotografo_documento
```

`PROYECTO_SERVICIO` no es una simple tabla puente: carga atributos que **no pertenecen ni
al proyecto ni al servicio, sino a la combinación de ambos**. El costo cobrado por
"Limpieza profunda" cambia según el inmueble; la fecha de ejecución y el estado son de esa
ejecución en particular. Esa es la razón por la que se le asignó clave primaria propia
(`id_proyecto_servicio`) en lugar de usar la clave compuesta.

Colgar `ARTICULO` de `PROYECTO_SERVICIO` —y no de `PROYECTO`— es una decisión
deliberada: un sofá se adquiere para *una ejecución de servicio concreta*, lo que permite
saber exactamente en qué intervención se usó cada pieza.

---

## 4. Integridad referencial

Las nueve claves foráneas declaradas:

| Constraint | Tabla origen | Columna | Tabla destino |
|---|---|---|---|
| `propiedad_cliente_documento_fkey` | `propiedad` | `cliente_documento` | `cliente` |
| `proyecto_id_propiedad_fkey` | `proyecto` | `id_propiedad` | `propiedad` |
| `proyecto_disenadora_documento_fkey` | `proyecto` | `disenadora_documento` | `disenadora` |
| `proyecto_servicio_proyecto_codigo_fkey` | `proyecto_servicio` | `proyecto_codigo` | `proyecto` |
| `proyecto_servicio_id_servicio_fkey` | `proyecto_servicio` | `id_servicio` | `servicio` |
| `proyecto_servicio_fotografo_documento_fkey` | `proyecto_servicio` | `fotografo_documento` | `fotografo` |
| `articulo_id_proyecto_servicio_fkey` | `articulo` | `id_proyecto_servicio` | `proyecto_servicio` |
| `articulo_proveedor_nit_fkey` | `articulo` | `proveedor_nit` | `proveedor` |
| `pago_proyecto_codigo_fkey` | `pago` | `proyecto_codigo` | `proyecto` |

---

## 5. Objetos programados en la base de datos

El modelo no se limita al DDL. La lógica de acceso vive en el motor:

| Tipo de objeto | Cantidad | Propósito |
|---|---|---|
| Procedimientos almacenados | 30+ | `insertar_*`, `actualizar_*`, `eliminar_*` para las 10 tablas. La aplicación no ejecuta `INSERT`/`UPDATE`/`DELETE` sueltos: invoca `CALL`. |
| Funciones de listado | 10 | `listar_*` con `RETURNS TABLE`, una por tabla de negocio. |
| Funciones de indicador | 3 | `contar_clientes()`, `contar_propiedades()`, `contar_proyectos_en_progreso()` — alimentan las tarjetas del dashboard. |
| Funciones de reporte | 5 | `fn_reporte_balance_proyectos()`, `fn_reporte_clientes_propiedades()`, `fn_reporte_inventario_articulos()`, `fn_reporte_rendimiento_disenadoras()`, `fn_reporte_control_cambios()`. |
| Función de trigger | 1 | `registrar_cambio()` — auditoría. |
| Triggers | 10 | Uno por tabla de negocio, `AFTER INSERT OR UPDATE OR DELETE FOR EACH ROW`. |

> La ampliación con triggers de regla de negocio y nuevas funciones de dashboard está
> documentada en `06_Triggers_y_Funciones.md`.

---

## 6. Proceso transaccional

El proceso crítico del negocio —**registrar un proyecto completo**— está implementado
como transacción explícita en
`src/main/java/org/example/Model/DAO/TransaccionDAO.java`.

```
  registrarProyectoCompleto( proyecto, List<ProyectoServicio>, pagoInicial )

    conn.setAutoCommit(false)          ← inicio de la transacción
        │
        ├─ 1. INSERT INTO proyecto                    (cabecera del contrato)
        ├─ 2. INSERT INTO proyecto_servicio × N       (executeBatch)
        └─ 3. INSERT INTO pago                        (anticipo)
        │
    conn.commit()                      ← confirma las tres operaciones
        │
    catch (SQLException)
        └─ conn.rollback()             ← revierte todo; no queda nada a medias
        │
    finally
        └─ conn.setAutoCommit(true) + cierre de recursos
```

### Por qué debe ser atómico

| Si falla el paso… | …y no hubiera transacción, quedaría |
|---|---|
| 2 (servicios) | Un proyecto sin servicios: un contrato vacío que no se puede facturar. |
| 3 (pago) | Un contrato registrado como pagado sin que exista el anticipo. |
| 1 (proyecto) | Servicios y pagos huérfanos que violan la integridad referencial. |

Los tres inserts tocan tres tablas distintas ligadas por clave foránea. Sin control
transaccional, cualquier fallo intermedio deja la base en un estado que no representa
ningún hecho real del negocio.

Los servicios se insertan con `addBatch()` / `executeBatch()`, lo que envía las N líneas
en un solo viaje al servidor dentro de la misma transacción.
