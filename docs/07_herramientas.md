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
| Python | 3.12 o superior | Mateo | Generador de datos (`faker`, `psycopg`) | https://www.python.org/downloads/ |
| Node.js | 22 LTS | Jeremy | API y frontend | https://nodejs.org |
| draw.io o dbdiagram.io | — | Allan | Diagrama del modelo dimensional | https://app.diagrams.net · https://dbdiagram.io |

## Comprobar que todo está instalado

```powershell
git --version
psql --version
python --version     # Mateo
java -version        # Bryan
node --version       # Jeremy
```

Si `psql` no se reconoce, agrega `C:\Program Files\PostgreSQL\17\bin` al `PATH` de Windows
(tu IA te guía).

## Restaurar la base OLTP (todos, el primer día)

```powershell
createdb -U postgres HomeStaging
psql -U postgres -d HomeStaging -f 01-oltp/base/HomeStaging_Backup_Inserts.sql
psql -U postgres -d HomeStaging -c "SELECT COUNT(*) FROM proyecto;"
```

También se puede desde pgAdmin: crear la base `HomeStaging`, abrir el Query Tool y ejecutar el
archivo. Debe dar 21 proyectos (la versión pequeña de BD I).

## Pentaho y PostgreSQL

Pentaho 9.4 ya trae el driver JDBC de PostgreSQL. Si no abre, ejecuta `SpoonDebug.bat` para ver
el error; casi siempre es la variable `JAVA_HOME`. Los `.bat` deben tener saltos de línea de
Windows: si se extrajeron de un `.rar` hecho en Linux, hay que corregirlos.
