# Bitácora: registro diario y documento final

Hay dos cosas distintas:

1. **Registro diario** (`equipo/<tu-nombre>/bitacora.md`): notas cortas de cada día que
   trabajas. Es tu materia prima.
2. **Bitácora final** (5 páginas en Word, formato APA): el entregable que pide el enunciado.
   Se arma al final a partir del registro diario.

## 1. Registro diario

Al terminar cada sesión de trabajo, tu IA te recuerda llenarlo. Tú dices qué hiciste con tus
palabras y la IA solo lo acomoda en el formato. Corto, como notas de cuaderno:

```markdown
## 2026-12-09 (miércoles) · 2 h

- Hice: creé dim_tiempo y la llené de 2024 a 2027 con generate_series.
- Problema: el nombre del mes salía en inglés.
- Solución: usé un CASE con los nombres en español en vez de to_char.
- Commit: 3f2a91c "corrige nombres de mes en dim_tiempo"
- Captura: 05-documentacion/capturas/allan/dim_tiempo_select.png
- Aprendí: la diferencia entre clave subrogada y clave de negocio.
- Siguiente: claves foráneas de fact_checkin.
```

Reglas:

- Una entrada por día trabajado, con la fecha real.
- Si hubo un error y lo resolviste, anota **el commit** que lo arregló (lo pide la bitácora).
- Si tomaste una decisión ("SCD 2 solo en el estado de la empresa"), anota el porqué. Eso
  después es tu sección de decisiones técnicas.
- Las capturas se guardan en `05-documentacion/capturas/<tu-nombre>/` con nombres claros.

## 2. Bitácora final (lo que se entrega)

Plantilla: `docs/plantillas/Plantilla_APA7_Bitacora.docx`.
Se guarda en `05-documentacion/bitacoras/Bitacora_<Apellido>_<Nombre>.docx` (y su PDF).

| Sección | Extensión | Qué va | De dónde sale |
|---|---|---|---|
| Contribución específica | 1 página | Qué construiste: tablas, scripts, transformaciones, pantallas. Con nombres concretos | Líneas "Hice" del registro |
| Decisiones técnicas personales | 2 páginas | Dos a cuatro decisiones de diseño o rendimiento, cada una con el porqué y una captura | Líneas de decisiones + capturas |
| Resolución de problemas | 1 página | Tres a cinco errores reales: qué pasó, cómo lo resolviste y el commit | Líneas "Problema / Solución / Commit" |
| Resultados del trabajo | 1 página | El dashboard o KPI que alimenta tu parte y una consulta SQL optimizada de ejemplo | Capturas finales + consulta |

Con interlineado doble, 5 páginas dan para unas 1 200 a 1 500 palabras más las figuras.

Ejemplo de cómo se ve un problema bien contado:

> Al cargar `fact_checkin` aparecieron 4 812 filas con `empresa_key` en `-1`. Revisé el staging y
> eran usuarios de empresas duplicadas cuyo RUC tenía un guion, así que no encontraban su
> empresa en `dim_empresa`. Dejé solo los dígitos del RUC antes del lookup y volví a cargar.
> Quedaron cero filas sin empresa (commit `a81c0de`, "limpia ruc antes del lookup de empresa").
