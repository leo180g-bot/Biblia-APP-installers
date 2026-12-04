# Construye Biblia-APP para Windows (ejecutar en Windows con Python instalado).
# No incluye Biblias, confesiones ni catecismos: se descargan desde GitHub.
#
# Uso:
#   powershell -ExecutionPolicy Bypass -File .\packaging\build-windows.ps1
#   powershell -ExecutionPolicy Bypass -File .\packaging\build-windows.ps1 -Version 1.0.1

param(
  [string]$Version = "1.0.1"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

python -m pip install --upgrade pip
python -m pip install pywebview pyinstaller

if (Test-Path build\windows) { Remove-Item -Recurse -Force build\windows }
if (Test-Path dist\Biblia) { Remove-Item -Recurse -Force dist\Biblia }

pyinstaller --noconfirm --clean --windowed --name Biblia `
  --add-data "index.html;." `
  --add-data "actualizar_biblias.py;." `
  --add-data "actualizar_confesiones.py;." `
  --add-data "biblias-info.json;." `
  --add-data "main.py;." `
  biblia_app.py

Write-Host ""
Write-Host "Build listo en: dist\Biblia\Biblia.exe"
Write-Host "Puedes empaquetarlo con Inno Setup o NSIS para crear un instalador .exe/.msi."
