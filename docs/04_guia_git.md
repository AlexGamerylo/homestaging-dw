# Guía de Git y GitHub

## 1. Ramas

| Rama | Dueño | Para qué |
|---|---|---|
| `main` | Jeremy (revisa e integra) | Versión estable. Nadie sube directo, solo por pull request |
| `mateo-chavez` | Mateo | Su trabajo diario |
| `allan-becerra` | Allan | Su trabajo diario |
| `bryan-rod` | Bryan | Su trabajo diario |
| `jeremy-llerena` | Jeremy | Su trabajo diario |

Cada uno trabaja **solo en su rama** y **solo en sus carpetas**. Como nadie toca las carpetas
del otro, casi nunca habrá conflictos.

## 2. Primera vez (lo hace tu IA contigo)

```powershell
# 1. Tu nombre y correo (los mismos de tu cuenta de GitHub)
git config user.name "Tu Nombre"
git config user.email "tu-correo@ejemplo.com"

# 2. Activar la revisión de mensajes de commit del proyecto
git config core.hooksPath .githooks

# 3. Conectar con GitHub (Jeremy te pasa la dirección)
git remote add origin https://github.com/USUARIO/homestaging-dw.git
git fetch origin
git branch -u origin/tu-rama

# 4. Verificar
git branch --show-current
git status
```

Antes de esto tienes que aceptar la invitación que Jeremy te mandó a GitHub (llega al correo).

## 3. El día a día

```powershell
git status                        # qué cambié
git add 02-dw/sql/03_dimensiones.sql
git commit -m "agrega dim_cliente con campos scd2"
git push                          # sube a tu rama
```

Haz commits pequeños y seguidos: uno por cada cosa que funcione. Diez commits cortos dicen
mucho más en la bitácora que uno gigante al final. **La bitácora pide el commit que arregló
cada problema**, así que cada arreglo va en su propio commit.

### Traer lo nuevo de `main` (lo que subieron los demás)

```powershell
git fetch origin
git merge origin/main
```

## 4. Mensajes de commit

Escríbelos como los escribiría cualquier persona del grupo: cortos, en español, en minúsculas,
diciendo qué cambió.

| Bien | Mal |
|---|---|
| `agrega dim_tiempo con jerarquia de fechas` | `Implementación integral y robusta de la dimensión temporal…` |
| `corrige clientes duplicados en staging` | `fix` |
| `indice en fact_servicio por fecha` | `cambios` |
| `pantalla de tendencias con filtro por anio` | un párrafo de cinco líneas |

Reglas:

- Una línea, máximo 72 caracteres. Sin cuerpo largo.
- Sin emojis ni líneas de firma.
- **Sin líneas `Co-Authored-By` ni "Generated with…"**. El autor del commit eres tú.
  El hook `.githooks/commit-msg` las borra igual, por si la IA las agrega.

## 5. Pull requests (subir tu avance a `main`)

Cuando terminas una "entrega para el equipo" (ver el plan general):

1. `git push` en tu rama.
2. En GitHub: **Compare & pull request**, de `tu-rama` hacia `main`.
3. Título corto ("dw creado con dimensiones y hechos") y dos o tres líneas de qué incluye.
4. Jeremy lo revisa y lo integra. Si pide cambios, los haces en tu rama y se actualiza solo.

## 6. Qué no se sube

- Contraseñas y archivos `.env` (ya están en `.gitignore`).
- Archivos temporales de Pentaho, `node_modules/`, carpetas `dist/`.
- Respaldos enormes repetidos: si el volcado pesa más de 50 MB, se sube el generador y no
  el volcado.
