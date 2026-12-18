@echo off
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"
title OptiScaler Genshin one-click install

echo.
echo OptiScaler Genshin one-click install
echo Target proxy: dbghelp.dll
echo.

if not exist "OptiScaler.dll" (
    echo ERROR: OptiScaler.dll not found in this folder.
    echo Extract ALL files from the zip into the game folder first.
    timeout /t 5 >nul 2>&1
    exit /b 1
)

set "TS="
for /f "usebackq delims=" %%I in (`powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss"`) do set "TS=%%I"
if not defined TS set "TS=backup"

if exist "dbghelp.dll" (
    echo Backing up existing dbghelp.dll to dbghelp.dll.bak-%TS% ...
    copy /Y "dbghelp.dll" "dbghelp.dll.bak-%TS%" >nul 2>&1
    if errorlevel 1 (
        echo WARNING: could not create backup. Continuing anyway.
    )
)

echo Installing OptiScaler as dbghelp.dll ...
move /Y "OptiScaler.dll" "dbghelp.dll" >nul 2>&1
if errorlevel 1 (
    echo ERROR: failed to create dbghelp.dll.
    echo Close the game and any tools that may lock the file, then try again.
    timeout /t 8 >nul 2>&1
    exit /b 1
)

if not exist "OptiScaler.ini" (
    echo WARNING: OptiScaler.ini not found in this folder.
) else (
    echo Config OK: OptiScaler.ini
)

echo.
echo Done. Launch the game from this folder.
timeout /t 5 >nul 2>&1
exit /b 0
