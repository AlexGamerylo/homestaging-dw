# Configura Git para este proyecto. Ejecutar desde la carpeta homestaging-dw:
#   powershell -ExecutionPolicy Bypass -File scripts/configurar-git.ps1 -Nombre "Tu Nombre" -Correo "tu@correo.com" -Repo "https://github.com/USUARIO/homestaging-dw.git"
param(
    [Parameter(Mandatory = $true)][string]$Nombre,
    [Parameter(Mandatory = $true)][string]$Correo,
    [string]$Repo = ""
)

git config user.name $Nombre
git config user.email $Correo
git config core.hooksPath .githooks

if ($Repo -ne "") {
    $remotos = git remote
    if ($remotos -contains "origin") { git remote set-url origin $Repo } else { git remote add origin $Repo }
    git fetch origin
    $rama = git branch --show-current
    git branch -u "origin/$rama"
}

Write-Host ""
Write-Host "Rama actual: $(git branch --show-current)"
Write-Host "Autor de los commits: $(git config user.name) <$(git config user.email)>"
git remote -v
