# Arma el repositorio de entrega a partir de la rama main del repositorio de trabajo.
#
# Uso (desde la carpeta homestaging-dw):
#   powershell -ExecutionPolicy Bypass -File entrega/preparar-entrega.ps1
#   powershell -ExecutionPolicy Bypass -File entrega/preparar-entrega.ps1 -Subir -RepoEntrega "https://github.com/AlexGamerylo/homestaging-dw-entrega.git"
#
# Sin -Subir solo prepara la carpeta y la verifica, para revisarla antes.
# Requisito: git filter-repo  (python -m pip install --user git-filter-repo)
param(
    [string]$Origen = "https://github.com/AlexGamerylo/homestaging-dw.git",
    [string]$Rama = "main",
    [string]$Destino = "..\homestaging-dw-entrega",
    [string]$RepoEntrega = "",
    [switch]$Subir
)
$ErrorActionPreference = "Stop"
$aqui = $PSScriptRoot
if (-not [System.IO.Path]::IsPathRooted($Destino)) { $Destino = Join-Path (Get-Location) $Destino }
$Destino = [System.IO.Path]::GetFullPath($Destino)

git filter-repo --version *> $null
if ($LASTEXITCODE -ne 0) { throw "Falta git filter-repo. Instálalo con: python -m pip install --user git-filter-repo" }

# 1. Clon limpio de la rama congelada
if (Test-Path $Destino) { Remove-Item -Recurse -Force $Destino }
git clone --quiet --single-branch --branch $Rama $Origen $Destino
if ($LASTEXITCODE -ne 0) { throw "No se pudo clonar $Origen ($Rama)" }

# 2. Dejar solo lo entregable, conservando los commits y los autores de esos archivos
Push-Location $Destino
try {
    # incluir.txt con saltos de línea LF (con CRLF git filter-repo no aplica los renombres)
    $lista = Join-Path $env:TEMP "incluir_entrega.txt"
    $texto = (Get-Content -Raw -Encoding UTF8 (Join-Path $aqui "incluir.txt")) -replace "`r`n", "`n"
    [System.IO.File]::WriteAllText($lista, $texto, (New-Object System.Text.UTF8Encoding $false))
    git filter-repo --force --paths-from-file $lista
    if ($LASTEXITCODE -ne 0) { throw "git filter-repo falló" }
    if ((git branch --show-current) -ne "main") { git branch -m main }

    # 3. Hashes nuevos en el registro diario y mapa para las bitácoras en Word
    $mapa = Join-Path (Split-Path $Destino) "mapa_commits_entrega.tsv"
    python (Join-Path $aqui "actualizar_hashes.py") $Destino $mapa
    if (git status --porcelain) {
        git add -A
        git commit --quiet -m "actualiza referencias de commits en el registro diario"
    }

    # 4. Verificar que no quede nada interno
    python (Join-Path $aqui "verificar_entrega.py") $Destino
    $ok = ($LASTEXITCODE -eq 0)

    if (-not $ok) {
        Write-Host "`nHay errores. Corrígelos en el repositorio de trabajo (main) y vuelve a ejecutar." -ForegroundColor Red
        exit 1
    }

    # 5. Subir (opcional)
    if ($Subir) {
        if ($RepoEntrega -eq "") { throw "Falta -RepoEntrega con la dirección del repositorio de entrega" }
        git remote add origin $RepoEntrega
        git push --force -u origin main
        Write-Host "`nEntrega subida a $RepoEntrega" -ForegroundColor Green
    } else {
        Write-Host "`nEntrega lista en $Destino (sin subir). Revísala y vuelve a ejecutar con -Subir." -ForegroundColor Green
    }
    Write-Host "Mapa de commits (para las bitácoras): $mapa"
}
finally { Pop-Location }
