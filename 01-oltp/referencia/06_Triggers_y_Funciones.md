# Triggers, funciones y cursores — implementación final

Base de datos: `HomeStaging`
Scripts canónicos: `sql/01_triggers_negocio.sql` · `sql/02_funciones_dashboard.sql` · `sql/03_correccion_auditoria.sql` · `sql/04_funciones_busqueda.sql` · `sql/05_procedimientos_importacion.sql`

---

## 1. Estado final de los triggers

La base tiene **13 triggers activos**:

- **10 triggers de auditoría**, uno por cada tabla de negocio. Todos ejecutan
  `registrar_cambio()` y escriben la operación en `control_cambio`.
- **3 triggers de negocio**, seleccionados porque protegen reglas que deben cumplirse
  aunque el dato entre desde pgAdmin, un script u otra aplicación.

Las validaciones de formato y campos de los formularios se realizan en Java mediante
`UIValidationUtils` y las vistas de cada módulo.

### 1.1 `trg_validar_fechas_proyecto`

- **Tabla:** `proyecto`.
- **Momento:** `BEFORE INSERT OR UPDATE` de las fechas.
- **Función:** `fn_validar_fechas_proyecto()`.
- **Regla:** la fecha de solicitud es obligatoria y el cronograma debe respetar
  `solicitud ≤ visita ≤ inicio ≤ fin`.

### 1.2 `trg_recalcular_costo_proyecto`

- **Tabla:** `proyecto_servicio`.
- **Momento:** `AFTER INSERT OR UPDATE OR DELETE`.
- **Función:** `fn_recalcular_costo_proyecto()`.
- **Regla:** `proyecto.costo_final` se recalcula como la suma de los costos de sus
  servicios. También actualiza ambos proyectos si una asignación cambia de proyecto.

### 1.3 `trg_validar_pago_proyecto`

- **Tabla:** `pago`.
- **Momento:** `BEFORE INSERT OR UPDATE` del proyecto, monto o fecha.
- **Función:** `fn_validar_pago_proyecto()`.
- **Regla:** la fecha no puede estar en el futuro, el monto debe ser positivo, el
  proyecto debe existir y los pagos acumulados no pueden superar su costo final (o el
  presupuesto mientras todavía no exista un costo final).

Los scripts usan `CREATE OR REPLACE FUNCTION` y `DROP TRIGGER IF EXISTS`, por lo que se
pueden ejecutar nuevamente sin crear objetos duplicados.

---

## 2. Funciones de dashboard y reportes

`sql/02_funciones_dashboard.sql` instala **14 funciones**.

### 2.1 Indicadores

| Función | Resultado |
|---|---|
| `fn_kpi_ingresos_periodo(ini, fin)` | Pagos recibidos en un período |
| `fn_kpi_cartera_por_cobrar()` | Presupuesto pendiente de cobro |
| `fn_kpi_proyectos_atrasados()` | Cantidad de proyectos vencidos sin finalizar |
| `fn_kpi_ticket_promedio()` | Valor promedio de los proyectos |
| `fn_kpi_dias_promedio_ejecucion()` | Duración promedio de ejecución |

### 2.2 Reportes

| Función | Resultado |
|---|---|
| `fn_reporte_servicios_mas_solicitados()` | Ranking de servicios e ingresos |
| `fn_reporte_proyectos_atrasados()` | Proyectos vencidos con cliente y saldo |
| `fn_reporte_cartera_clientes()` | Cartera agrupada por cliente |
| `fn_reporte_compras_proveedor()` | Compras y volumen por proveedor |
| `fn_reporte_carga_disenadoras()` | Carga de proyectos por diseñadora |
| `fn_reporte_ingresos_mensuales(anio)` | Serie mensual de ingresos |
| `fn_clasificar_cartera_cliente(documento)` | Estado de cada proyecto del cliente |

`fn_clasificar_cartera_cliente()` aplica el contenido avanzado visto en clase mediante
un ciclo `FOR` sobre un cursor implícito, condiciones y `RETURN NEXT`.

### 2.3 Gráficos funcionales

| Función | Uso en JavaFX |
|---|---|
| `fn_dashboard_distribucion_clientes()` | Gráfico circular con tipo y cantidad de clientes |
| `fn_dashboard_actividad_proyectos(vista)` | Gráfico de barras semanal o mensual |

`DashboardDAO` consulta estas funciones; los gráficos no contienen datos simulados ni se
calculan recorriendo listas en Java.

---

## 3. Funciones de búsqueda

`sql/04_funciones_busqueda.sql` instala **10 funciones `fn_buscar_*`**, una por cada
módulo de negocio: clientes, propiedades, proyectos, servicios, artículos, proveedores,
fotógrafos, diseñadoras, pagos y asignaciones de servicios. `BusquedaDAO` las consume con
consultas parametrizadas.

Así, PostgreSQL ejecuta el filtrado y Java se limita a mostrar los resultados devueltos.

---

## 4. Auditoría

`sql/03_correccion_auditoria.sql` mantiene la función `registrar_cambio()` usada por los
10 triggers de auditoría y corrige el texto registrado para que indique `tabla <nombre>`.
Los triggers de negocio y auditoría son complementarios:

1. Los triggers `BEFORE` rechazan una operación inválida.
2. PostgreSQL escribe la fila.
3. Los triggers `AFTER` recalculan valores derivados y registran la operación.

---

## 5. Orden de instalación

```bash
psql -U postgres -d HomeStaging -f sql/03_correccion_auditoria.sql
psql -U postgres -d HomeStaging -f sql/01_triggers_negocio.sql
psql -U postgres -d HomeStaging -f sql/02_funciones_dashboard.sql
psql -U postgres -d HomeStaging -f sql/04_funciones_busqueda.sql
psql -U postgres -d HomeStaging -f sql/05_procedimientos_importacion.sql
```

---

## 6. Evidencia sugerida para la sustentación

```sql
-- Inventario de triggers activos
SELECT t.tgname, c.relname AS tabla
FROM pg_trigger t
JOIN pg_class c ON c.oid = t.tgrelid
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'public' AND NOT t.tgisinternal
ORDER BY c.relname, t.tgname;

-- Datos reales de los gráficos
SELECT * FROM fn_dashboard_distribucion_clientes();
SELECT * FROM fn_dashboard_actividad_proyectos('SEMANAL');
SELECT * FROM fn_dashboard_actividad_proyectos('MENSUAL');

-- Ejemplo de búsqueda ejecutada en PostgreSQL
SELECT * FROM fn_buscar_clientes('Mendoza');
```

La verificación final debe mostrar **13 triggers**, **10 funciones de búsqueda**, una
sola firma por procedimiento CRUD y una compilación Maven exitosa.
