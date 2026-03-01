@echo off
echo Starting Rojo server...
echo.
cd /d "%~dp0"
echo Current directory: %CD%
echo.
echo Checking for default.project.json...
if exist "default.project.json" (
    echo Found default.project.json
) else (
    echo ERROR: default.project.json not found!
    pause
    exit /b 1
)
echo.
echo Starting Rojo server on port 34872...
echo Press Ctrl+C to stop the server
echo.
C:\Users\sangr\AppData\Local\rojo\rojo.exe serve --port 34872
pause
