# YOLA - Instalador para Windows (PowerShell)
# Uso: iwr -useb https://no-open-yola.org/install.ps1 | iex
#
# Descarga el instalador oficial de YOLA para Windows y lo ejecuta.
# La app instalada se actualiza sola (aviso + boton, con vuelta atras).

$ErrorActionPreference = 'Stop'
$URL = "https://github.com/NO-OPEN-YOLA/yola-releases/releases/latest/download/YOLA-windows-setup.exe"
$FILE = Join-Path $env:TEMP "YOLA-windows-setup.exe"

Write-Host "Descargando YOLA para Windows..." -ForegroundColor Cyan
Invoke-WebRequest -Uri $URL -OutFile $FILE -UseBasicParsing
if (-not (Test-Path $FILE)) { Write-Host "[X] Fallo la descarga" -ForegroundColor Red; exit 1 }

Write-Host "Ejecutando el instalador..." -ForegroundColor Cyan
Start-Process -FilePath $FILE
Write-Host "Listo. YOLA se instala y abre sola. La conquista es todos los dias." -ForegroundColor Green
