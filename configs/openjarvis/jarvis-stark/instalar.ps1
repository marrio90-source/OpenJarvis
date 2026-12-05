# Instala el kit JARVIS estilo Stark en %USERPROFILE%\.openjarvis
# Uso (PowerShell):
#   irm https://raw.githubusercontent.com/marrio90-source/OpenJarvis/claude/zen-ride-9oxs0i/configs/openjarvis/jarvis-stark/instalar.ps1 | iex

$ErrorActionPreference = "Stop"
$Base = "https://raw.githubusercontent.com/marrio90-source/OpenJarvis/claude/zen-ride-9oxs0i/configs/openjarvis/jarvis-stark"
$Home_ = if ($env:OPENJARVIS_HOME) { $env:OPENJARVIS_HOME } else { Join-Path $env:USERPROFILE ".openjarvis" }
New-Item -ItemType Directory -Force -Path $Home_ | Out-Null

$Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$Backup = Join-Path $Home_ "respaldo-$Stamp"

Write-Host "Instalando JARVIS en $Home_ ..." -ForegroundColor Cyan

foreach ($f in @("config.toml", "SOUL.md", "USER.md")) {
    $dest = Join-Path $Home_ $f
    if (Test-Path $dest) {
        New-Item -ItemType Directory -Force -Path $Backup | Out-Null
        Copy-Item $dest (Join-Path $Backup $f)
        Write-Host "  respaldo de tu $f -> $Backup" -ForegroundColor DarkGray
    }
    # USER.md: si ya lo personalizaste, no lo pisamos
    if ($f -eq "USER.md" -and (Test-Path $dest) -and -not (Select-String -Path $dest -Pattern "\[TU NOMBRE\]" -Quiet)) {
        Write-Host "  USER.md ya personalizado, se conserva" -ForegroundColor DarkGray
        continue
    }
    Invoke-WebRequest -UseBasicParsing "$Base/$f" -OutFile $dest
    Write-Host "  $f listo" -ForegroundColor Green
}

if (Get-Command ollama -ErrorAction SilentlyContinue) {
    Write-Host "Descargando el modelo qwen3.5:4b (puede tardar)..." -ForegroundColor Cyan
    ollama pull qwen3.5:4b
} else {
    Write-Host "No encontré Ollama. Instálalo desde https://ollama.com y luego: ollama pull qwen3.5:4b" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Listo, señor. Siguiente paso: edite USER.md con sus datos:" -ForegroundColor Cyan
Write-Host "  notepad `"$(Join-Path $Home_ 'USER.md')`""
Write-Host "Luego reinicie OpenJarvis (o ejecute: jarvis chat)."
