@echo off
REM ============================================================================
REM Arquivo: iniciar_ambiente.bat
REM Descricao: Orquestrador portavel Windows com autodeteccao de drive/PATH
REM Tecnologias: Windows Batch, Node.js, Nginx, MySQL, PortableGit
REM Temas: Light, Dark, Auto (Aplicacao)
REM Autor: Felipe Rodrigues - FullTime Technology
REM ============================================================================
setlocal EnableDelayedExpansion

set "BASE_DIR=%~dp0"
if "%BASE_DIR:~-1%"=="\" set "BASE_DIR=%BASE_DIR:~0,-1%"
set "DRIVE_ATIVO=%~d0"

echo [INFO] Drive ativo: %DRIVE_ATIVO% ^| Raiz: %BASE_DIR%

for %%P in ("%BASE_DIR%\nodejs" "%BASE_DIR%\nginx" "%BASE_DIR%\mysql\bin" "%BASE_DIR%\PortableGit\cmd") do (
    if exist "%%~P" (
        set "PATH=%%~P;!PATH!"
    )
)

if exist "%BASE_DIR%\PortableGit\bin\git.exe" (
    if not exist "%BASE_DIR%\.vscode" mkdir "%BASE_DIR%\.vscode"
    powershell -NoProfile -Command "$f='%BASE_DIR%\.vscode\settings.json'; $j=if(Test-Path $f){Get-Content $f -Raw|ConvertFrom-Json}else{[PSCustomObject]@{}}; $j|Add-Member -NotePropertyName 'git.path' -NotePropertyValue './PortableGit/bin/git.exe' -Force; $j|ConvertTo-Json -Depth 4|Set-Content $f -Encoding UTF8"
)

set "MODO=%~1"
if "%MODO%"=="" set "MODO=prod"
set "INSTANCIAS=%~2"
if "%INSTANCIAS%"=="" set "INSTANCIAS=1"

echo [OK] PATH configurado. Modo: %MODO% ^| Instancias: %INSTANCIAS%
echo Sistema Pronto!