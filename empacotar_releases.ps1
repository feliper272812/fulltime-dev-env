$Root = "C:\Projetos"
$Dist = Join-Path $PSScriptRoot "dist"
New-Item -ItemType Directory -Path $Dist -Force | Out-Null
foreach ($pkg in @("nodejs", "nginx")) {
    $src = Join-Path $Root $pkg
    if (Test-Path $src) { Compress-Archive -Path "$src\*" -DestinationPath "$Dist\$pkg-win-x64.zip" -Force }
}
$mySrc = Join-Path $Root "mysql"
if (Test-Path $mySrc) {
    Get-ChildItem $mySrc -Exclude "data" | Compress-Archive -DestinationPath "$Dist\mysql-win-x64.zip" -Force
}
Write-Host "[OK] Pacotes gerados em $Dist!" -ForegroundColor Green