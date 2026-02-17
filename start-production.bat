@echo off
title Production Build & Deploy
color 0B

echo ========================================
echo   Building Production Version...
echo ========================================
echo.

echo [1/2] Building Frontend...
call npm run build
if errorlevel 1 (
    echo [ERROR] Build failed!
    pause
    exit /b 1
)

echo.
echo [2/2] Starting Production Server...
start "Backend Server" cmd /k "cd backend && python app.py --network"
timeout /t 3 /nobreak >nul

start "Frontend Server" cmd /k "npm run preview"
timeout /t 3 /nobreak >nul

echo.
echo ========================================
echo   Production System Running!
echo   Frontend: http://localhost:4173
echo   Backend:  http://localhost:5000
echo ========================================
echo.
pause
