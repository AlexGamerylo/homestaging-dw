# Herramientas que hay que instalar

| Herramienta | Versión | Quién | Para qué | Descarga |
|---|---|---|---|---|
| Git | la más reciente | Todos | Control de versiones | https://git-scm.com/download/win |
| Cuenta de GitHub | — | Todos | Aceptar la invitación al repositorio | https://github.com |
| PostgreSQL + pgAdmin 4 | 17 | Todos | Motor de las dos bases | https://www.postgresql.org/download/windows/ |
| Un asistente de IA que lea carpetas | — | Todos | Guía paso a paso (Claude Code, Codex, Cursor, Copilot en VS Code o Gemini CLI) | — |
| Visual Studio Code | la más reciente | Todos | Editor | https://code.visualstudio.com |
| Microsoft Word | — | Todos | Documento y bitácora con la plantilla APA | Office de la universidad |
| Java (JDK) | 21 | Bryan (y quien quiera abrir Pentaho) | Lo necesita Pentaho | https://adoptium.net |
| Pentaho Data Integration | 9.4 Community | Bryan | ETL (Spoon) | Instalador que dio la profesora |
| Python | 3.12 o superior | Mateo (opcional) | Solo si el generador no se hace en SQL | https://www.python.org/downloads/ |
| Node.js | 22 LTS | Jeremy | API y frontend | https://nodejs.org |
| draw.io o dbdiagram.io | — | Allan | Diagrama del modelo dimensional | https://app.diagrams.net · https://dbdiagram.io |

## Comprobar que todo está instalado

```powershell
git --version
psql --version
python --version     # Mateo, si usa Python
java -version        # Bryan
node --version       # Jeremy
```

Si `psql` no se reconoce, agrega `C:\Program Files\PostgreSQL\17\bin` al `PATH` de Windows
(tu IA te guía).

## Crear la base OLTP Wellhub (todos, el primer día)

```powershell
createdb -U postgres wellhub
psql -U postgres -d wellhub -v ON_ERROR_STOP=1 -f 01-oltp/base/00_crear_todo.sql
psql -U postgres -d wellhub -c "SELECT COUNT(*) FROM wellhub.checkin;"
```

Son los scripts del proyecto del Parcial 1. Tardan unos dos minutos porque generan un millón de
check-ins; el último comando debe dar `1000000`. También se puede desde pgAdmin: crear la base
`wellhub`, abrir el Query Tool y ejecutar los archivos de `01-oltp/base/` en el orden que dice
`00_crear_todo.sql` (pgAdmin no entiende `\ir`, por eso es más fácil con `psql`).

Si ya tienes la base del Parcial 1 en Docker (puerto 5433), puedes seguir usándola mientras
tanto, pero el proyecto asume PostgreSQL local en el puerto 5432 para que Pentaho, el DW y la
app se conecten igual en las cuatro máquinas.
## Pentaho y PostgreSQL

Pentaho 9.4 ya trae el driver JDBC de PostgreSQL. Si no abre, ejecuta `SpoonDebug.bat` para ver
el error; casi siempre es la variable `JAVA_HOME`. Los `.bat` deben tener saltos de línea de
Windows: si se extrajeron de un `.rar` hecho en Linux, hay que corregirlos.
