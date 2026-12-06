# Entrega a la docente: repositorio de trabajo y repositorio de entrega

Usamos **dos repositorios**:

| | Repositorio de trabajo | Repositorio de entrega |
|---|---|---|
| Nombre | `homestaging-dw` (este) | `homestaging-dw-entrega` |
| Quién lo ve | Solo el grupo | La docente |
| Contenido | Todo: instrucciones para la IA, guías, plan, contrato, datos de prueba, borradores | Solo el resultado: código, scripts, ETL, app, documento final, bitácoras y registro diario |
| Cómo se llena | Cada uno sube a su rama y se integra a `main` por pull request | **Nadie trabaja ahí.** Se genera con un script desde `main` |
| Cuándo existe | Desde el día 1 | Se crea en la semana 4 |

```
   ramas de cada uno ──PR──►  main (trabajo)  ──preparar-entrega.ps1──►  main (entrega)
   mateo-chavez                    │                (filtra archivos,        │
   allan-becerra                   │                 conserva commits        │
   bryan-rod                       │                 y autores)              ▼
   jeremy-llerena                  ▼                                  lo que ve la docente
                             todo el proyecto
```

La conexión es de **un solo sentido**: el repositorio de entrega siempre se vuelve a generar
desde `main` del de trabajo. Si hay que corregir algo, se corrige en el de trabajo y se genera
otra vez. Nunca se edita la entrega a mano.

## Qué se entrega y qué no

Lo decide `incluir.txt`. Lo que no está en esa lista no pasa.

| Pasa a la entrega | No pasa |
|---|---|
| `01-oltp/`, `02-dw/`, `03-etl/`, `04-app/` (sin `dev/` ni `01-oltp/referencia/`) | `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `PROMPT_INICIAL.md`, `.github/` |
| `05-documentacion/`: documento general, bitácoras y capturas | `docs/` (plan, contrato, guías, plantillas, referencias del curso) |
| `equipo/<nombre>/bitacora.md`, movido a `05-documentacion/registro-diario/<nombre>.md` | `equipo/<nombre>/INSTRUCCIONES.md` |
| `entrega/README_ENTREGA.md`, que pasa a ser el `README.md` de la entrega | `05-documentacion/secciones/` (borradores) y `05-documentacion/README.md` |
| `scripts/ejecutar_todo.ps1`, `.gitignore`, `.gitattributes` | `.githooks/`, `scripts/configurar-git.ps1`, `entrega/` |

## Por qué se conservan los commits

La bitácora pide *"el commit de Git que lo evidencia"* para cada problema resuelto. Si la
entrega fuera un solo commit con todo, esos commits no existirían para la docente. Por eso el
script usa `git filter-repo`, que reescribe la historia dejando solo los archivos entregables:

- Se conservan los commits que tocaron archivos entregables, con su **autor, fecha y mensaje**.
  La docente ve quién hizo qué y cuándo.
- Desaparecen los commits que solo tocaron archivos internos (instrucciones, guías).
- **Los hashes cambian.** El script reemplaza los hashes viejos en el registro diario y genera
  `mapa_commits_entrega.tsv` (hash de trabajo → hash de entrega) para actualizar las bitácoras
  en Word.
- El resultado es siempre el mismo: si se vuelve a generar desde la misma historia, los commits
  anteriores conservan sus hashes nuevos. Por eso las bitácoras se pueden actualizar una vez y
  regenerar la entrega cuantas veces haga falta.

## Reglas para que la entrega salga limpia (desde hoy)

1. **En los archivos entregables no se menciona a la IA** ni a estas instrucciones: README de
   carpetas, comentarios en SQL y código, documentos y registro diario. Si la docente pide
   declarar el uso de IA, eso se declara en el documento general, como diga ella.
2. Mensajes de commit cortos y sin firmas (ya lo controla el hook).
3. Nada de contraseñas en los `.ktr`, `.kjb` ni en el código (variables y `.env`).
4. Lo de prueba va en carpetas `dev/`, que nunca pasan a la entrega.

`verificar_entrega.py` revisa todo esto al generar la entrega: nombres de archivos, contenido
(también dentro de los `.docx`) y mensajes de commit. Si encuentra algo, la entrega no se sube.

## Pasos en la semana 4 (los hace Jeremy)

1. **Congelar `main`**: todos los pull requests integrados, la prueba completa pasada.
   Completar `entrega/README_ENTREGA.md` con los comandos finales.
2. **Generar sin subir:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File entrega/preparar-entrega.ps1
   ```
   Queda en `..\homestaging-dw-entrega` junto con `..\mapa_commits_entrega.tsv`.
3. **Revisar** la carpeta generada y los avisos del verificador. Corregir en el repositorio de
   trabajo lo que haga falta y repetir el paso 2.
4. **Bitácoras:** cada uno busca en `mapa_commits_entrega.tsv` el hash nuevo de los commits que
   cita, lo actualiza en su Word, exporta el PDF y lo sube a `05-documentacion/bitacoras/`
   por pull request. Repetir el paso 2.
5. **Crear el repositorio de entrega** (vacío, sin README):
   ```powershell
   gh repo create homestaging-dw-entrega --private
   ```
6. **Subir:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File entrega/preparar-entrega.ps1 -Subir -RepoEntrega "https://github.com/AlexGamerylo/homestaging-dw-entrega.git"
   ```
7. Invitar a la docente como colaboradora (o hacerlo público si ella lo pide) y crear la
   etiqueta `v1.0` sobre el último commit.

Si después de subir hay que corregir algo: se corrige en el de trabajo y se repite el paso 6.
El script reemplaza la entrega con `push --force`, y está bien porque nadie trabaja sobre ella.
