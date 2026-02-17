@echo off
title Online Election System - Startup
color 0A

echo ========================================
echo   Tamil Nadu Election System
echo   Starting Services...
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH
    pause
    exit /b 1
)

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js is not installed or not in PATH
    pause
    exit /b 1
)

echo [1/3] Starting Backend Server...
start "Backend Server" cmd /k "cd backend && python app.py"
timeout /t 3 /nobreak >nul

echo [2/3] Starting Frontend Development Server...
start "Frontend Server" cmd /k "npm run dev"
timeout /t 3 /nobreak >nul

echo [3/3] System Started Successfully!
echo.
echo ========================================
echo   Access Points:
echo   Frontend: http://localhost:5173
echo   Backend:  http://localhost:5000
echo ========================================
echo.
echo Press any key to open the application...
pause >nul

start http://localhost:5173

echo.
echo System is running. Close this window to stop all services.
pause
