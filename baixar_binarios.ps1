param([string]$Tag = "v2026.1")
$Root = Split-Path $PSScriptRoot -Parent
$Base = "https://github.com" + [char]47 + "feliper272812/fulltime-dev-env/releases/download/$Tag"
$Pkts = @{
    nodejs = "node-v26.13.1-win-x64.zip"
    mysql  = "mysql-26.10.0-winx64.zip"
    nginx  = "nginx-1.30.8.zip"
}
foreach ($k in $Pkts.Keys) {
    $dest = Join-Path $Root $k
    if (-not (Test-Path $dest)) {
        $zip = Join-Path $env:TEMP $Pkts[$k]
        $tmp = Join-Path $env:TEMP "ext_$k"
        Invoke-WebRequest -Uri "$Base/$($Pkts[$k])" -OutFile $zip
        Expand-Archive -Path $zip -DestinationPath $tmp -Force
        $sub = Get-ChildItem $tmp -Directory | Select-Object -First 1
        New-Item -ItemType Directory -Path $dest -Force | Out-Null
        Move-Item "$($sub.FullName)\*" $dest -Force
        Remove-Item $zip, $tmp -Recurse -Force
        Write-Host "[OK] $k pronto em $dest" -ForegroundColor Green
    }
}