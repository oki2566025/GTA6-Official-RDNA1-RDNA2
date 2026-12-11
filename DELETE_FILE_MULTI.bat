@echo off
chcp 65001 >nul
title GIT REMOTE FILE MANAGER

set /p REPO1=<"%~dp0REPO1.txt"
set /p REPO2=<"%~dp0REPO2.txt"
cd /d "%~dp0"

git remote get-url origin1 >nul 2>&1
if errorlevel 1 git remote add origin1 "%REPO1%"
git remote set-url origin1 "%REPO1%"

git remote get-url origin2 >nul 2>&1
if errorlevel 1 git remote add origin2 "%REPO2%"
git remote set-url origin2 "%REPO2%"

:MENU
cls
echo ==========================================
echo       SUPPRESSION DU DEPOT DISTANT
echo ==========================================
echo.
echo 1. GITHUB (origin1)
echo 2. GTAHUB (origin2)
echo.

set "REMOTE="
set /p ORIGIN=Choisir l'origine :

if "%ORIGIN%"=="1" set "REMOTE=origin1"
if "%ORIGIN%"=="1" set "ORIGIN_NAME=GITHUB"
if "%ORIGIN%"=="2" set "REMOTE=origin2"
if "%ORIGIN%"=="2" set "ORIGIN_NAME=GTAHUB"

if not defined REMOTE goto MENU

git fetch %REMOTE%

set /a COUNT=0

for /f "delims=" %%F in ('git ls-tree -r --name-only %REMOTE%/main') do (
    set /a COUNT+=1
    call echo %%COUNT%%. %%F
    call set "FILE_%%COUNT%%=%%F"
)

echo.
echo Choix : %REMOTE%
echo Depot : %ORIGIN_NAME%
echo.
echo ALL. SUPPRIMER TOUS LES FICHIERS DISTANTS
echo 0. QUITTER
echo.
echo Exemple : 1,3,5,8
echo.

set /p CHOICE=Numero(s) du fichier ou ALL :

if "%CHOICE%"=="0" exit /b
if /i "%CHOICE%"=="ALL" goto DELETE_ALL

set "SELECTION=%CHOICE:,= %"

for %%N in (%SELECTION%) do call :REMOVE_FILE %%N

goto COMMIT

:REMOVE_FILE
call set "SELECTED=%%FILE_%1%%"
if defined SELECTED git update-index --force-remove -- "%SELECTED%"
exit /b

:DELETE_ALL
echo.
echo Suppression de tous les fichiers de l'index Git...Veuillez patienter 
git ls-tree -r --name-only %REMOTE%/main > "%TEMP%\git_remote_files.txt"

for /f "usebackq delims=" %%F in ("%TEMP%\git_remote_files.txt") do (
    git update-index --force-remove -- "%%F"
)

:COMMIT
git commit -m "Remove remote files"

git push %REMOTE% HEAD:main

echo.
echo SUPPRESSION DU DEPOT DISTANT TERMINEE !
echo TES FICHIERS LOCAUX SONT CONSERVES.
pause
goto MENU