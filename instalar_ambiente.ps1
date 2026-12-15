# ============================================================================
# Arquivo: instalar_ambiente.ps1
# Descrição: Provisionador de binários portáveis via GitHub Releases
# Tecnologias: PowerShell, GitHub Releases, Node.js, Nginx, MySQL, PortableGit
# Temas: Light, Dark, Auto (Aplicação)
# Autor: Felipe Rodrigues - FullTime Technology
# ============================================================================
param(
    [string]$Repo = "feliper272812/fulltime-dev-env",
    [string]$Tag = "v1.0.0"
)

$ErrorActionPreference = "Stop"
$BaseDir = if ($PSScriptRoot) { $PSScriptRoot } else { $PWD.Path }
$BaseUrl = "https://github.com/$Repo/releases/download/$Tag"

$Pacotes = @(
    @{ Pasta = "nodejs";      Arquivo = "nodejs-win64.zip" },
    @{ Pasta = "nginx";       Arquivo = "nginx-win64.zip" },
    @{ Pasta = "mysql";       Arquivo = "mysql-win64.zip" },
    @{ Pasta = "PortableGit"; Arquivo = "portablegit-win64.zip" }
)

Write-Host "[INFO] Provisionando ambiente portável em: $BaseDir" -ForegroundColor Cyan

foreach ($Item in $Pacotes) {
    $Destino = Join-Path $BaseDir $Item.Pasta
    $ZipPath = Join-Path $env:TEMP $Item.Arquivo

    if (Test-Path $Destino) {
        Write-Host "[OK] $($Item.Pasta) já existe. Pulando download." -ForegroundColor Green
        continue
    }

    Write-Host "[BAIXANDO] $($Item.Arquivo)..." -ForegroundColor Yellow
    Invoke-WebRequest -Uri "$BaseUrl/$($Item.Arquivo)" -OutFile $ZipPath -UseBasicParsing

    Write-Host "[EXTRAINDO] $($Item.Pasta)..." -ForegroundColor Yellow
    Expand-Archive -Path $ZipPath -DestinationPath $BaseDir -Force
    Remove-Item $ZipPath -Force
    Write-Host "[OK] $($Item.Pasta) instalado com sucesso!" -ForegroundColor Green
}

Write-Host "Sistema Pronto!" -ForegroundColor Cyan