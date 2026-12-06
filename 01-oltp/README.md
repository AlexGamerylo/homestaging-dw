# 01-oltp · Base origen HomeStaging

Responsable: **Mateo Chávez**. Instrucciones: `equipo/mateo-chavez/INSTRUCCIONES.md`.

| Carpeta | Contenido |
|---|---|
| `base/` | Volcados de la base: `HomeStaging_Estructura.sql` (sin datos), `HomeStaging_Backup_Inserts.sql` (257 registros de BD I) y, más adelante, `HomeStaging_Volumen.sql` |
| `referencia/` | Documentos del proyecto de BD I: negocio, normalización, diccionario, modelo relacional y triggers |
| `generador/` | Script que genera el volumen de datos sintéticos y los datos sucios |
| `fuentes-externas/` | `ubicaciones_ecuador.csv` y `feriados_ecuador.json` |
| `sql/` | Revisión 3FN, roles del OLTP y script de cambios para probar el histórico |

Restaurar la versión pequeña:

```powershell
createdb -U postgres HomeStaging
psql -U postgres -d HomeStaging -f 01-oltp/base/HomeStaging_Backup_Inserts.sql
```

Los volcados se limpiaron de las líneas `\restrict` de `pg_dump` para que también corran en el
Query Tool de pgAdmin.
