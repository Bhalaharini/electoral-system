@echo off
title First Time Setup
color 0D

echo ========================================
echo   Election System - First Time Setup
echo ========================================
echo.

echo [1/4] Checking Python...
python --version
if errorlevel 1 (
    echo [ERROR] Python not found! Please install Python 3.8+
    pause
    exit /b 1
)

echo.
echo [2/4] Checking Node.js...
node --version
if errorlevel 1 (
    echo [ERROR] Node.js not found! Please install Node.js 16+
    pause
    exit /b 1
)

echo.
echo [3/4] Installing Backend Dependencies...
cd backend
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Backend installation failed!
    pause
    exit /b 1
)
cd ..

echo.
echo [4/4] Installing Frontend Dependencies...
call npm install
if errorlevel 1 (
    echo [ERROR] Frontend installation failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Setup Complete!
echo   Run start-system.bat to launch
echo ========================================
pause
