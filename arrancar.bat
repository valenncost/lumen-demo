@echo off
chcp 65001 >nul
rem Doble clic: baja lo ultimo, abre VS Code, la web en tu compu y Claude Code.
set "NOMBRE=Lumen"
set "WEB=npx --yes serve . -l 3000"
set "URL=http://localhost:3000"
set "NPM=0"
cd /d "%~dp0"
title Arrancar %NOMBRE%
echo.
echo  === %NOMBRE% ===
echo.
echo  1. Bajando lo ultimo de GitHub...
git pull
echo.
echo  2. Abriendo VS Code...
where code >nul 2>&1 && (start "" code .) || echo     [!] No encontre VS Code.

set "PREVIO="
if "%NPM%"=="1" if not exist node_modules set "PREVIO=npm install && "
where claude >nul 2>&1 || echo     [!] Falta Claude Code. Instalalo con:  npm i -g @anthropic-ai/claude-code

echo  3. Levantando la web y Claude...
where wt >nul 2>&1 && goto conwt
start "Web - %NOMBRE%" cmd /k "%PREVIO%%WEB%"
start "Claude - %NOMBRE%" cmd /k claude
goto navegador

:conwt
wt -d "%CD%" --title "Web" cmd /k "%PREVIO%%WEB%" ; new-tab -d "%CD%" --title "Claude" cmd /k claude

:navegador
echo  4. Abriendo %URL% en el navegador...
timeout /t 15 >nul
start "" %URL%
exit
