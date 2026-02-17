@echo off
title Complete Installation - Election System
color 0B

echo ========================================
echo   Installing All Dependencies
echo ========================================
echo.

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python not installed!
    echo Download from: https://www.python.org/downloads/
    pause
    exit /b 1
)

REM Check Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js not installed!
    echo Download from: https://nodejs.org/
    pause
    exit /b 1
)

echo [1/3] Upgrading pip...
python -m pip install --upgrade pip

echo.
echo [2/3] Installing Backend Dependencies...
echo This may take 5-10 minutes...
cd backend
pip install fastapi
pip install uvicorn
pip install python-multipart
pip install opencv-python
pip install "numpy<2.0.0"
pip install mediapipe
pip install protobuf==3.20.3
pip install deepface
pip install tf-keras
pip install tensorflow
pip install python-dotenv
pip install supabase
pip install face-recognition

if errorlevel 1 (
    echo.
    echo [WARNING] Some packages failed. Trying alternative installation...
    pip install -r requirements.txt --no-cache-dir
)

cd ..

echo.
echo [3/3] Installing Frontend Dependencies...
call npm install

if errorlevel 1 (
    echo [ERROR] Frontend installation failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Installation Complete!
echo.
echo   Next Steps:
echo   1. Setup Supabase (see SUPABASE_QUICK_START.txt)
echo   2. Update backend\.env with credentials
echo   3. Run start-system.bat
echo ========================================
pause
