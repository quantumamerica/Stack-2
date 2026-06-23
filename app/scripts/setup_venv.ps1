# Crea venv propio del proyecto Django.
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$Venv = Join-Path $Root 'venv'

Set-Location $Root

$py = $null
foreach ($candidate in @('py -3.12', 'py -3.11', 'python')) {
    try {
        $ver = Invoke-Expression "$candidate --version" 2>$null
        if ($LASTEXITCODE -eq 0 -or $ver) {
            $py = $candidate
            break
        }
    } catch { }
}
if (-not $py) { throw 'No se encontró Python. Instalá Python 3.12.' }

Write-Host "Usando: $py"
if (-not (Test-Path $Venv)) {
    Invoke-Expression "$py -m venv `"$Venv`""
}

& (Join-Path $Venv 'Scripts\python.exe') -m pip install --upgrade pip
& (Join-Path $Venv 'Scripts\pip.exe') install -r (Join-Path $Root 'requirements.txt')
& (Join-Path $Venv 'Scripts\python.exe') manage.py check

Write-Host ''
Write-Host 'Listo. Copiá .env.example a app/.env y ejecutá:'
Write-Host '  .\scripts\run_dev.ps1'
