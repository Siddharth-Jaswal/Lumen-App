$ErrorActionPreference = "Stop"

$repo = "Siddharth-Jaswal/Lumen-App"
$installDir = Join-Path $env:LOCALAPPDATA "Lumen"
$exePath = Join-Path $installDir "lumen.exe"
$downloadUrl = "https://github.com/$repo/releases/latest/download/lumen.exe"
$shortcutPath = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs\Lumen.lnk"

Write-Host "Stopping any running Lumen instance..." -ForegroundColor Cyan
Stop-Process -Name "lumen" -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300

New-Item -ItemType Directory -Force -Path $installDir | Out-Null

Write-Host "Downloading latest Lumen release..." -ForegroundColor Cyan
if (Get-Command "curl.exe" -ErrorAction SilentlyContinue) {
    & curl.exe -fsSL -o $exePath $downloadUrl
    if ($LASTEXITCODE -ne 0) {
        throw "Failed to download lumen.exe via curl.exe"
    }
} else {
    Invoke-WebRequest -Uri $downloadUrl -OutFile $exePath -UseBasicParsing
}

Write-Host "Creating Start Menu shortcut..." -ForegroundColor Cyan
$wsh = New-Object -ComObject WScript.Shell
$shortcut = $wsh.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $exePath
$shortcut.WorkingDirectory = $installDir
$shortcut.Description = "Lumen - Native Windows Spotlight Launcher"
$shortcut.Save()

Write-Host "Starting Lumen..." -ForegroundColor Cyan
Start-Process -FilePath $exePath

Write-Host ""
Write-Host "Lumen installed successfully!" -ForegroundColor Green
Write-Host "  Binary:   $exePath" -ForegroundColor Gray
Write-Host "  Hotkeys:" -ForegroundColor White
Write-Host "    Alt + Space       Toggle Launcher" -ForegroundColor Gray
Write-Host "    Alt + Shift + T   Screen OCR (Extract Text)" -ForegroundColor Gray
Write-Host "    Alt + Shift + S   Stash Clipboard (Text / Image)" -ForegroundColor Gray
Write-Host "    Alt + Shift + V   Search Clipboard Stash" -ForegroundColor Gray
