param(
    [switch]$KeepConfig
)

$ErrorActionPreference = "Stop"

$installDir = Join-Path $env:LOCALAPPDATA "Lumen"
$configDir = Join-Path $env:APPDATA "Lumen"
$shortcutPath = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs\Lumen.lnk"
$runKey = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"

Write-Host "Stopping Lumen..." -ForegroundColor Cyan
Stop-Process -Name "lumen" -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300

if (Test-Path $runKey) {
    Remove-ItemProperty -Path $runKey -Name "Lumen" -ErrorAction SilentlyContinue
}

if (Test-Path $shortcutPath) {
    Remove-Item -Force $shortcutPath
}

if (Test-Path $installDir) {
    Remove-Item -Recurse -Force $installDir
}

if (-not $KeepConfig -and (Test-Path $configDir)) {
    $reply = Read-Host "Remove configuration at $configDir? (y/N)"
    if ($reply -match "^[Yy]") {
        Remove-Item -Recurse -Force $configDir
    }
}

Write-Host "Lumen has been uninstalled." -ForegroundColor Green
