@echo off
setlocal EnableExtensions DisableDelayedExpansion
title GTA6 LARP AMD - RX 5700 XT (RDNA1)

rem ============================================================
rem RX 5700 XT / RDNA1 - Ryzen 7 3700X - 16 Go RAM
rem Lanceur manuel pour le build LARP AMD
rem Tous les chemins sont relatifs au dossier de ce script.
rem NOTE: un script ne corrige PAS un binaire sans patch AMD.
rem ============================================================

rem Dossier du script (se termine par \)
set "ROOT=%~dp0"

rem Binaire et runtime, dans le dossier "bin" a cote du script
set "BIN=%ROOT%bin"

rem Jeu : par defaut dans "game" a cote du script.
rem Si le jeu est ailleurs, remplace cette ligne par son chemin complet.
set "GAME=C:\Grand Theft Auto VI\game\game_scarlett_master.exe"
if not exist "%BIN%\larp.exe" (
  echo [ERREUR] larp.exe introuvable: "%BIN%\larp.exe"
  pause
  exit /b 1
)
if not exist "%GAME%" (
  echo [ERREUR] Jeu introuvable: "%GAME%"
  echo Place le jeu dans le dossier "game" ou modifie GAME dans ce script.
  pause
  exit /b 1
)

rem Nettoyer les variables LARP heritees (session propre)
for /f "delims==" %%V in ('set LARP_ 2^>nul') do set "%%V="

rem Dossiers de travail/cache/logs du runner
set "LARP_CACHE_DIR=%ROOT%cache"
set "LARP_DATA_DIR=%ROOT%data"

rem Reglages de base (stables pour 8 Go VRAM)
set "LARP_SHADER_LOOP_LIMIT=4096"
set "LARP_PIPELINE_WAIT_MS=4"

rem Chemins runtime
set "LARP_DLSS_PATH=%BIN%\dlss"
set "LARP_FSR_PATH=%BIN%\fsr"

rem CRITIQUE (AMD): shader replacement
set "LARP_SHADER_REPLACE=%BIN%\shader-replace"

rem Contournement crashs AMD compiler (amdxc64.dll) sur certains compute shaders
set "LARP_SKIP_PIPELINES=878933b499cfa14d,a567b9ef845fb680,f16876929fa64f9f,c1eee35dbc50a9ef"

rem Evite de recompiler/rejeter des pipelines trop souvent
set "LARP_KEEP_ALL=1"

if not exist "%LARP_CACHE_DIR%" mkdir "%LARP_CACHE_DIR%"
if not exist "%LARP_DATA_DIR%" mkdir "%LARP_DATA_DIR%"
if not exist "%ROOT%logs" mkdir "%ROOT%logs"

set "LOG=%ROOT%logs\play.log"

echo.
echo ==========================================
echo  GTA6 - LARP AMD - RX 5700 XT
echo  GPU: 8 Go VRAM / RAM: 16 Go
echo ==========================================
echo Jeu            : %GAME%
echo LARP           : %BIN%\larp.exe
echo Shader replace : %LARP_SHADER_REPLACE%
echo Skip pipelines : %LARP_SKIP_PIPELINES%
echo Log            : %LOG%

cd /d "%ROOT%"
"%BIN%\larp.exe" run "%GAME%" --execute --console series-s -- -skipToIIS > "%LOG%" 2>&1
set "RC=%ERRORLEVEL%"

echo.
echo [LARP] Code sortie: %RC%
echo Log: %LOG%
pause
exit /b %RC%