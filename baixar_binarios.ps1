param([string]$Tag = "v2026.1")
$Root = Split-Path $PSScriptRoot -Parent
$Base = "https://github.com" + [char]47 + "feliper272812/fulltime-dev-env/releases/download/$Tag"
foreach ($pkg in @("nodejs", "mysql", "nginx")) {
    $dest = Join-Path $Root $pkg
    if (-not (Test-Path $dest)) {
        $zip = Join-Path $env:TEMP "$pkg-win-x64.zip"
        Invoke-WebRequest -Uri "$Base/$pkg-win-x64.zip" -OutFile $zip
        Expand-Archive -Path $zip -DestinationPath $dest -Force
        Remove-Item $zip -Force
        Write-Host "[OK] $pkg extraido em $dest" -ForegroundColor Green
    }
}