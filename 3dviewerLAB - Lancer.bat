@echo off
cd /d "%~dp0"
set EXE=%~dp0release\win-unpacked\3dviewerLAB.exe
if exist "%EXE%" (
  echo Lancement 3dviewerLAB packagé…
  echo Fichier: %EXE%
  start "" "%EXE%"
  exit /b 0
)
echo EXE introuvable — fallback npm run dev
call npm run dev
pause
