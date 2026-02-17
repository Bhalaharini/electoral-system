@echo off
title System Health Check
color 0F

echo ========================================
echo   System Health Check
echo ========================================
echo.

echo [1/6] Checking Python Installation...
python --version 2>nul
if errorlevel 1 (
    echo [FAIL] Python not found
) else (
    echo [OK] Python installed
)

echo.
echo [2/6] Checking Node.js Installation...
node --version 2>nul
if errorlevel 1 (
    echo [FAIL] Node.js not found
) else (
    echo [OK] Node.js installed
)

echo.
echo [3/6] Checking Backend Dependencies...
python -c "import fastapi, cv2, mediapipe" 2>nul
if errorlevel 1 (
    echo [FAIL] Backend dependencies missing
    echo Run: cd backend ^&^& pip install -r requirements.txt
) else (
    echo [OK] Backend dependencies installed
)

echo.
echo [4/6] Checking Frontend Dependencies...
if exist "node_modules\" (
    echo [OK] Frontend dependencies installed
) else (
    echo [FAIL] Frontend dependencies missing
    echo Run: npm install
)

echo.
echo [5/6] Checking Configuration Files...
if exist "backend\.env" (
    echo [OK] Backend .env found
) else (
    echo [WARN] Backend .env not found
    echo Copy .env.example to backend\.env
)

echo.
echo [6/6] Checking Port Availability...
netstat -ano | findstr ":5000" >nul
if errorlevel 1 (
    echo [OK] Port 5000 available
) else (
    echo [WARN] Port 5000 in use
)

netstat -ano | findstr ":5173" >nul
if errorlevel 1 (
    echo [OK] Port 5173 available
) else (
    echo [WARN] Port 5173 in use
)

echo.
echo ========================================
echo   Health Check Complete
echo ========================================
pause
