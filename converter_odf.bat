@echo off
call "%~dp0detectar_ambiente.bat"
node "%~dp0converter_odf.js"
pause
