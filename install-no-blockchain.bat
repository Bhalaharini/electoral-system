@echo off
title First Time Setup (No Blockchain)
color 0D

echo ========================================
echo   Election System - Installation
echo   (Blockchain-Free Version)
echo ========================================
echo.

echo [1/5] Checking Python...
python --version
if errorlevel 1 (
    echo [ERROR] Python not found! Install from python.org
    pause
    exit /b 1
)

echo.
echo [2/5] Checking Node.js...
node --version
if errorlevel 1 (
    echo [ERROR] Node.js not found! Install from nodejs.org
    pause
    exit /b 1
)

echo.
echo [3/5] Installing Backend Dependencies...
cd backend
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Backend installation failed!
    pause
    exit /b 1
)
cd ..

echo.
echo [4/5] Installing Frontend Dependencies...
call npm install
if errorlevel 1 (
    echo [ERROR] Frontend installation failed!
    pause
    exit /b 1
)

echo.
echo [5/5] Setting up configuration...
if not exist "backend\.env" (
    copy ".env.example" "backend\.env"
    echo Created backend\.env - Please update with your credentials
)

echo.
echo ========================================
echo   Installation Complete!
echo   
echo   Next Steps:
echo   1. Edit backend\.env with your database credentials
echo   2. Run start-system.bat to launch
echo ========================================
pause
