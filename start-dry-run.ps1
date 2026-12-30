$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
New-Item -ItemType Directory -Force -Path (Join-Path $root 'data') | Out-Null

$drive = $root.Substring(0, 1).ToLowerInvariant()
$rest = $root.Substring(2).Replace('\', '/')
$wslRoot = "/mnt/$drive$rest"

Write-Host '[AWG-UI] Starting in WSL Ubuntu (DRY_RUN mode): http://127.0.0.1:8080' -ForegroundColor Green
& wsl -d Ubuntu -- bash -lc "cd '$wslRoot' && DRY_RUN=1 DATA_DIR='$wslRoot/data' PANEL_HOST=127.0.0.1 PANEL_PORT=8080 python3 -m app.main"