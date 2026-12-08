# 03 · ETL con Pentaho — Proyecto CentroMedico

Esta carpeta junta la parte práctica del parcial: la guía de ETL, la instalación de Pentaho y el proyecto que pasa la base **CentroMedico** a un data warehouse **CentroMedicoDW**.

## Contenido de la carpeta
| Ruta | Qué es |
|---|---|
| `ETL - Guía.pdf` | Guía de 7 páginas con capturas: diseño de la estrella y pasos en Pentaho |
| `Pentaho-instalacion/LEEME - Pentaho listo.md` | Notas de instalación de PDI 9.4 (Spoon) y conexión a PostgreSQL 17 |
| `Pentaho-instalacion/Pentaho(1).rar` | Instalador original de Pentaho (por si hay que reinstalar) |
| `Proyecto-CentroMedico/CentroMedico.sql` | Base transaccional (OLTP) de origen, con datos |
| `Proyecto-CentroMedico/CentroMedicoDW.sql` | Script del DW (versión con comentarios explicativos) |
| `Proyecto-CentroMedico/Transformación 1.ktr` | Transformación de Pentaho (copia de trabajo) |
| `Proyecto-CentroMedico/Respaldos-transformacion/` | 3 respaldos `.ktr.bak` de versiones anteriores |
| `Proyecto-CentroMedico/Entrega-ETL/` | **Lo que se entregó:** `Proyecto de Integracion CentroMedico.ktr` + `Script CentroMedicoDW.sql` |

> `Transformación 1.ktr` y `Entrega-ETL/Proyecto de Integracion CentroMedico.ktr` son el mismo archivo (byte a byte). El `Script CentroMedicoDW.sql` de la entrega es igual a `CentroMedicoDW.sql` pero sin los comentarios.

---

## Resumen de la guía (`ETL - Guía.pdf`)

### Diseño del esquema en estrella
Se desnormalizan tablas del modelo relacional para centrarse en el evento principal de la clínica: **la atención médica (la cita/consulta)**. Hay una **tabla de hechos** (las métricas) rodeada de **dimensiones** (el contexto: quién, cuándo, dónde, por qué). Se usan **claves subrogadas** (*surrogate keys*, IDs propios del DW).

**Dimensiones:**
- `Dim_Tiempo` — analizar tendencias por mes, trimestre, año.
- `Dim_Paciente` — datos demográficos, incluye **rango de edad**.
- `Dim_Medico` — incluye el nombre de la **especialidad** directamente (desnormalizado, para evitar un **copo de nieve**).
- `Dim_Consultorio` — uso de las instalaciones.
- `Dim_Diagnostico` — sale del historial médico, para ver enfermedades más frecuentes.

**Hecho:** `Fact_Atenciones_Medicas` — una fila por cita atendida; junta citas, historial médico, recetas (agrupadas) y facturas.

### Pasos de la conversión
1. Entrar a PostgreSQL.
2. Crear las bases `CentroMedico` y `CentroMedicoDW`.
3. Ejecutar los CREATE y poblar `CentroMedico`.
4. En Pentaho (Spoon):
   - Crear una nueva **transformación**.
   - Pestaña **Vista (View)** → conexiones a bases de datos → crear las dos conexiones (usuario `postgres` y la clave de tu instancia) → **Probar** → OK.
   - Pestaña **Diseño** → **Entrada → Entrada Tabla** (se puede previsualizar).
   - **Salida Tabla** → *Get fields* para listar los campos → botón **SQL** para crear la tabla en el DW.
5. Repetir con cada dimensión y con la tabla de hechos; al ejecutar, todos los registros pasan a la nueva base.

---

## Lo que tiene el proyecto

### Base de origen (`CentroMedico.sql`)
Tablas: `especialidades`, `medicos`, `pacientes`, `consultorios`, `citas`, `historial_medico`, `medicamentos`, `recetas`, `facturas`.

### Data warehouse (`CentroMedicoDW.sql`)
| Tabla | Columnas |
|---|---|
| `dimtiempo` | `id_tiempo_sk` (fecha en formato AAAAMMDD), `fecha`, `anio`, `nombre_mes` |
| `dimpaciente` | `id_paciente_sk`, `id_paciente_bk`, `nombre_completo`, `rango_edad` |
| `dimmedico` | `id_medico_sk`, `id_medico_bk`, `nombre_completo`, `nombre_especialidad` |
| `dimconsultorios` | `id_consultorio_sk`, `id_consultorio_bk`, `numero_sala`, `piso` |
| `dimdiagnostico` | `id_diagnostico_sk`, `diagnostico_principal` |
| `factatencionesmedicas` | `id_hecho`, las 5 claves `_sk`, **`ingresos_generados`**, **`cantidad_medicamentos_recetados`** |

`_sk` = clave subrogada del DW; `_bk` = *business key* (el ID original de la base de origen).

### Transformación de Pentaho (`.ktr`)
Tiene 6 pares **Entrada Tabla → Salida Tabla**: 5 para las dimensiones y 1 para los hechos (`Entrada Hechos → Salida Hechos`).
