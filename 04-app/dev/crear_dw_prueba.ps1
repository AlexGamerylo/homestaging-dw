# Crea un wellhub_dw local con los scripts reales del DW (02-dw) y los datos sinteticos de Allan
# (1 000 000 de check-ins, 600 000 cobros y 150 000 reservas), para disenar la app con datos.
# Solo desarrollo: no forma parte de la entrega.
#
# Uso (desde la raiz del repositorio):
#   pwsh 04-app/dev/crear_dw_prueba.ps1                  # toma 02-dw de la rama de Allan
#   pwsh 04-app/dev/crear_dw_prueba.ps1 -Ref origin/main # cuando ya este integrado en main
#
# Lee 04-app/.env: PG_ADMIN_USER y PG_ADMIN_PASSWORD (superusuario local, para crear la base)
# y DB_PASSWORD (la clave que se le pone a app_dashboard). El .env no se sube.

param(
    [string]$Ref = 'origin/allan-becerra'
)

$ErrorActionPreference = 'Stop'
$raiz = (git rev-parse --show-toplevel).Trim()
$envArchivo = Join-Path $raiz '04-app/.env'
if (-not (Test-Path $envArchivo)) {
    throw "Falta 04-app/.env. Copia 04-app/.env.example como .env y pon tus claves."
}

$cfg = @{}
Get-Content $envArchivo | Where-Object { $_ -match '^\s*([A-Z_]+)\s*=\s*(.*)$' } | ForEach-Object {
    $cfg[$Matches[1]] = $Matches[2].Trim()
}
foreach ($clave in 'PG_ADMIN_USER', 'PG_ADMIN_PASSWORD', 'DB_PASSWORD') {
    if (-not $cfg[$clave]) { throw "Falta $clave en 04-app/.env" }
}

$env:PGHOST = if ($cfg['DB_HOST']) { $cfg['DB_HOST'] } else { 'localhost' }
$env:PGPORT = if ($cfg['DB_PORT']) { $cfg['DB_PORT'] } else { '5432' }
$env:PGUSER = $cfg['PG_ADMIN_USER']
$env:PGPASSWORD = $cfg['PG_ADMIN_PASSWORD']
$env:PGCLIENTENCODING = 'UTF8'

# Copia los scripts de 02-dw de la rama indicada a una carpeta temporal (no toca 02-dw).
git fetch --quiet origin
$tmp = Join-Path ([IO.Path]::GetTempPath()) ("wellhub_dw_prueba_" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp | Out-Null
$scripts = @(
    '02-dw/sql/01_crear_base_y_esquemas.sql',
    '02-dw/sql/02_dim_tiempo.sql',
    '02-dw/sql/03_dimensiones.sql',
    '02-dw/sql/04_hechos.sql',
    '02-dw/sql/05_miembros_desconocidos.sql',
    '02-dw/sql/06_roles_y_permisos.sql',
    '02-dw/dev/datos_prueba.sql',
    '02-dw/sql/07_indices.sql'
)

try {
    foreach ($s in $scripts) {
        $destino = Join-Path $tmp (Split-Path $s -Leaf)
        $contenido = git show "${Ref}:$s"
        if ($LASTEXITCODE -ne 0) { throw "No se encontro $s en $Ref" }
        [IO.File]::WriteAllText($destino, ($contenido -join "`n"), [Text.UTF8Encoding]::new($false))
    }

    foreach ($s in $scripts) {
        $archivo = Join-Path $tmp (Split-Path $s -Leaf)
        $base = if ($s -like '*01_crear_base*') { 'postgres' } else { 'wellhub_dw' }
        Write-Host "-> $s" -ForegroundColor Cyan
        $argumentos = @('-d', $base, '-v', 'ON_ERROR_STOP=1', '-q', '-f', $archivo)
        if ($s -like '*06_roles*') {
            $argumentos += @('-v', "etl_password=$($cfg['DB_PASSWORD'])_etl", '-v', "app_password=$($cfg['DB_PASSWORD'])")
        }
        & psql @argumentos | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Fallo $s" }
    }

    # Esquema bi de la app (vistas para el dashboard).
    $bi = Join-Path $raiz '04-app/sql'
    $archivosBi = if (Test-Path $bi) { Get-ChildItem $bi -Filter '*.sql' } else { @() }
    $archivosBi | Sort-Object Name | ForEach-Object {
        Write-Host "-> 04-app/sql/$($_.Name)" -ForegroundColor Cyan
        & psql -d wellhub_dw -v ON_ERROR_STOP=1 -q -f $_.FullName | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Fallo $($_.Name)" }
    }

    & psql -d wellhub_dw -c 'ANALYZE;' | Out-Null
    & psql -d wellhub_dw -At -c "SELECT 'fact_checkin: ' || count(*) FROM dw.fact_checkin UNION ALL SELECT 'fact_cobro: ' || count(*) FROM dw.fact_cobro UNION ALL SELECT 'fact_reserva: ' || count(*) FROM dw.fact_reserva"
    Write-Host 'DW de prueba listo.' -ForegroundColor Green
}
finally {
    Remove-Item -Recurse -Force $tmp
}
