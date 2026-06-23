# Levanta Django en 8000 con el venv propio.
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$Python = Join-Path $Root 'venv\Scripts\python.exe'

if (-not (Test-Path $Python)) {
    Write-Error "No existe $Python. Ejecutá primero: .\scripts\setup_venv.ps1"
}

Remove-Item Env:DATABASE_URL -ErrorAction SilentlyContinue

Set-Location $Root
& $Python manage.py migrate
& $Python manage.py runserver 127.0.0.1:8000
