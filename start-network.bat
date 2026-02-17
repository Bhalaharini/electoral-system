@echo off
title Network Deployment
color 0E

echo ========================================
echo   Network Deployment Setup
echo ========================================
echo.

echo Detecting your IP address...
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4 Address"') do (
    set IP=%%a
    goto :found
)

:found
set IP=%IP:~1%
echo Your IP Address: %IP%
echo.

echo Starting servers with network access...
start "Backend Server" cmd /k "cd backend && python app.py --network"
timeout /t 3 /nobreak >nul

start "Frontend Server" cmd /k "npm run dev"
timeout /t 3 /nobreak >nul

echo.
echo ========================================
echo   Access from other devices:
echo   http://%IP%:5173
echo ========================================
echo.
echo Make sure Windows Firewall allows connections!
pause
