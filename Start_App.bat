@echo off
title Smart Labour Assistant & IVR System
cd /d "%~dp0"

echo ========================================================
echo        SMART LABOUR ASSISTANT & IVR SYSTEM
echo ========================================================
echo.

if not exist node_modules (
    echo [1/2] Installing required project dependencies...
    echo (This only happens on the first run, please wait a minute)
    call npm install
    if errorlevel 1 (
        echo [ERROR] Failed to install dependencies. Please ensure Node.js is installed from https://nodejs.org
        pause
        exit /b 1
    )
)

echo.
echo [2/2] Launching Development Server...
echo Server URL: http://localhost:3000
echo.
echo Opening browser...
start "" "http://localhost:3000/ivr"

call npm run dev
pause