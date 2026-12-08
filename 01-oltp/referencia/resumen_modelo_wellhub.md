# Resumen del modelo Wellhub (Parcial 1)

Resumen del documento `Proyecto_BD2_Wellhub.pdf` (Parcial 1 de Bases de Datos II) para
consultar rápido el negocio y las tablas. El diagrama entidad-relación está en
`diagrama_er_wellhub.png`. El modelo es académico: se basa en información pública de
Wellhub y no representa su base de datos real.

## 1. El negocio

Wellhub (antes Gympass) es una plataforma de bienestar corporativo. Una **empresa** contrata
el beneficio para su personal; cada **empleado** (y, si el programa lo permite, sus
**familiares**) elige un **plan** y usa las **sedes** de los **partners** (gimnasios,
estudios, entrenadores, apps) que acepta ese plan.

- El costo del plan se reparte entre usuario y empresa según la modalidad del contrato:
  `COPAGO`, `SUBSIDIO` o `PAGO_CORPORATIVO` (`porcentaje_subsidio`).
- Al partner se le paga **por cada visita validada** con la tarifa de `plan_sede` vigente ese
  día, y las visitas se suman en una liquidación mensual.

| Actor | Perfil en la base |
|---|---|
| Empresa / RR. HH. | `rol_rrhh_empresa` |
| Empleado o familiar | `rol_usuario_app` |
| Partner | `rol_partner` |
| Wellhub (admin, finanzas, auditoría) | `rol_admin_global`, `rol_finanzas`, `rol_auditor` |
| Procesador de pagos | a través de `rol_backend` |

## 2. Flujo transaccional

1. La empresa entra al programa: `empresa` y `contrato_empresa`.
2. RR. HH. carga la lista de personas autorizadas en `elegibilidad`.
3. El empleado se registra en `usuario` y agrega familiares (`titular_id`).
4. Elige un plan: `suscripcion` (ligada al usuario, al plan y al contrato). Los cobros
   mensuales quedan en `pago_suscripcion`.
5. Consulta las sedes de su plan (`plan_sede`) y las clases (`actividad`); si la clase lo
   pide, crea una `reserva` (todavía no es visita).
6. Llega a la sede y registra su `checkin`; el partner lo confirma. La función
   `registrar_checkin` revisa suscripción activa, que el plan cubra la sede, la distancia y el
   límite diario, y usa una `clave_idempotencia` para no duplicar.
7. A fin de mes, la liquidación pasa los check-ins aprobados a `pago_partner` y
   `detalle_pago_partner` con la tarifa aplicada.

| Proceso | Frecuencia | Criticidad |
|---|---|---|
| Check-in | Muy alta (millones al mes) | Crítica: genera pagos |
| Consulta de sedes y actividades | Muy alta | Media |
| Reservas | Alta | Media |
| Cobro de suscripciones | Mensual por usuario | Crítica |
| Liquidación a partners | Mensual | Crítica |
| Cambio de tarifas | Muy baja | Alta |
| Carga de elegibilidad | Baja, por lotes | Alta |

## 3. Criterios de diseño

- Claves primarias `UUID` (`gen_random_uuid()`); solo `auditoria_evento` usa `BIGINT`.
- Fechas con hora en `TIMESTAMPTZ` (instante en UTC); cada sede tiene su `zona_horaria`.
  Vigencias en `DATE`. Importes en `NUMERIC`.
- Países ISO de dos letras (`EC`, `BR`) y monedas de tres (`USD`, `BRL`).
- No se borran filas: las bajas se marcan con estado o fecha. Ningún perfil tiene `DELETE`.
- `EXCLUDE` en `plan_sede` impide dos vigencias cruzadas del mismo plan y sede.
- Diseño en 3FN, con redundancias conscientes: `tarifa_aplicada` y los totales de pago se
  guardan porque son el registro financiero de lo que se pagó.

## 4. Tablas (16)

| Tabla | Columnas principales | Notas |
|---|---|---|
| `empresa` | `empresa_id`, `razon_social`, `nombre_comercial`, `identificacion_fiscal`, `pais_codigo`, `estado` (`ACTIVA`, `SUSPENDIDA`, `TERMINADA`), `fecha_alta`, `fecha_baja` | Única por (`pais_codigo`, `identificacion_fiscal`) |
| `contrato_empresa` | `contrato_id`, `empresa_id`, `fecha_inicio`, `fecha_fin`, `modalidad_facturacion`, `porcentaje_subsidio` (0 a 100), `moneda`, `estado` (`BORRADOR`, `ACTIVO`, `SUSPENDIDO`, `FINALIZADO`) | |
| `elegibilidad` | `elegibilidad_id`, `empresa_id`, `email_normalizado`, `codigo_empleado`, `fecha_carga`, `vigente_hasta`, `estado` (`ELEGIBLE`, `REVOCADO`) | Lista de RR. HH. |
| `usuario` | `usuario_id`, `empresa_id`, `titular_id`, `email_normalizado` (único), `nombres`, `apellidos`, `pais_registro`, `tipo_usuario` (`EMPLEADO`, `FAMILIAR`), `estado_elegibilidad` (`PENDIENTE`, `ELEGIBLE`, `SUSPENDIDO`, `TERMINADO`), `fecha_alta`, `fecha_baja` | Un familiar siempre tiene titular |
| `plan` | `plan_id`, `codigo` (único), `nombre`, `nivel`, `precio_base`, `moneda`, `periodicidad` (`MENSUAL`, `ANUAL`), `estado` (`ACTIVO`, `RETIRADO`) | Starter, Basic, Silver, Gold, Diamond |
| `suscripcion` | `suscripcion_id`, `usuario_id`, `plan_id`, `contrato_id`, `fecha_inicio`, `fecha_fin`, `precio_usuario`, `subsidio_empresa`, `moneda`, `estado` (`ACTIVA`, `PAUSADA`, `CANCELADA`, `VENCIDA`), `proximo_cobro` | |
| `partner` | `partner_id`, `razon_social`, `nombre_comercial`, `tipo_partner` (`GIMNASIO`, `ESTUDIO`, `APP`, `ENTRENADOR`, `OTRO`), `identificacion_fiscal`, `pais_codigo`, `estado`, `fecha_alta` | |
| `sede` | `sede_id`, `partner_id`, `nombre`, `direccion`, `ciudad`, `pais_codigo`, `latitud`, `longitud`, `zona_horaria`, `radio_checkin_m`, `codigo_externo_cms`, `estado` (`ACTIVA`, `SUSPENDIDA`, `CERRADA`) | |
| `plan_sede` | PK (`plan_id`, `sede_id`, `vigente_desde`), `vigente_hasta`, `tarifa_checkin`, `moneda`, `limite_diario`, `estado` | Tarifa por visita con vigencia (N:M plan-sede) |
| `actividad` | `actividad_id`, `sede_id`, `codigo_externo`, `nombre`, `inicio`, `fin`, `capacidad`, `estado` (`PROGRAMADA`, `CANCELADA`, `COMPLETADA`) | Cada fila es una clase en un horario |
| `reserva` | `reserva_id`, `usuario_id`, `actividad_id`, `fecha_reserva`, `estado` (`CONFIRMADA`, `LISTA_ESPERA`, `CANCELADA`, `UTILIZADA`), `fecha_cancelacion`, `origen` (`APLICACION`, `API`, `CMS`), `version` | |
| `checkin` | `checkin_id`, `suscripcion_id`, `sede_id`, `reserva_id`, `fecha_hora`, `estado` (`PENDIENTE`, `APROBADO`, `RECHAZADO`, `ANULADO`, `LIQUIDADO`), `metodo_validacion` (`QR`, `CMS`, `RECEPCION`, `APLICACION`), `confirmado_partner_en`, `distancia_sede_m`, `hash_dispositivo`, `clave_idempotencia` (única), `motivo_rechazo` | Solo los aprobados se pagan |
| `pago_suscripcion` | `pago_usuario_id`, `suscripcion_id`, `referencia_externa`, `importe`, `moneda`, `estado` (`PENDIENTE`, `APROBADO`, `RECHAZADO`, `REEMBOLSADO`), `fecha_creacion`, `fecha_confirmacion`, `token_metodo_pago`, `codigo_resultado` | Solo el token, nunca la tarjeta |
| `pago_partner` | `pago_partner_id`, `partner_id`, `periodo_inicio`, `periodo_fin`, `cantidad_checkins`, `importe_bruto`, `ajustes`, `importe_neto`, `moneda`, `estado`, `fecha_pago`, `referencia_bancaria` | Uno por partner, periodo y moneda |
| `detalle_pago_partner` | `detalle_pago_id`, `pago_partner_id`, `checkin_id` (único), `tarifa_aplicada`, `importe_ajuste`, `importe_final`, `motivo_ajuste` | Una visita se paga una sola vez |
| `auditoria_evento` | `evento_id`, `fecha_hora`, `actor_id`, `rol_actor`, `accion`, `entidad`, `entidad_id`, `direccion_ip`, `datos_cambio` (JSONB), `hash_integridad` | Solo inserciones |

## 5. Seguridad

- Un rol por perfil; ningún perfil tiene `DELETE`.
- **RLS** en casi todas las tablas: el partner ve solo sus sedes y visitas, el usuario solo lo
  suyo, RR. HH. solo su empresa; admin, finanzas y auditor ven todo. Un rol sin política
  no ve filas.
- Vistas con seudonimización (SHA-256) para reportes; `pgcrypto`; auditoría con hash.
- Respaldo completo, incremental y archivado continuo del WAL.

## 6. Optimización que se probó en el Parcial 1

Sobre la consulta de liquidación mensual a partners: ajuste del SQL e índices, instantánea de
datos en `checkin` (desnormalización), resumen diario por partner y **partición de `checkin`
por mes**. El plan a diez años propone resúmenes y particiones antes de pensar en una base
distribuida. Todo esto sirve de antecedente para el DW: un DW es justamente el lugar donde se
guardan los datos ya resumidos para análisis.

## 7. Datos de prueba del Parcial 1 (`01-oltp/base/seed/01_datos_prueba.sql`)

Semilla fija (`setseed(0.42)`). 200 empresas, 25 000 empleados y 5 000 familiares, 5 planes,
400 partners, 1 200 sedes en 9 ciudades (Ecuador, Perú, Colombia, México y Brasil), dos
vigencias de tarifa, 30 000 clases, 100 000 reservas, **1 millón de check-ins de octubre 2025
a octubre 2026** y 12 cobros por suscripción. Las tablas `pago_partner` y
`detalle_pago_partner` quedan vacías. Los datos están limpios (las restricciones no dejan
pasar errores).
