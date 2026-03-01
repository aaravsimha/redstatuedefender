@echo off
title Rojo Server - DO NOT CLOSE THIS WINDOW
color 0A
echo ========================================
echo    ROJO SERVER STARTING
echo ========================================
echo.
cd /d "%~dp0"
echo Current Directory: %CD%
echo.
echo Checking for project file...
if not exist "default.project.json" (
    echo.
    echo ERROR: default.project.json not found!
    echo Make sure you're running this from the roblox-game folder!
    echo.
    pause
    exit /b 1
)
echo Project file found: OK
echo.
echo ========================================
echo Starting Rojo server...
echo ========================================
echo.
echo IMPORTANT: Keep this window open!
echo.
echo The server will listen on: localhost:34872
echo.
echo Once you see "listening on..." below,
echo go to Studio and connect!
echo.
echo ========================================
echo.
C:\Users\sangr\AppData\Local\rojo\rojo.exe serve
echo.
echo ========================================
echo Server stopped or encountered an error.
echo ========================================
echo.
pause
