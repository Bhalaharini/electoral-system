@echo off
title Fix All Dependencies
color 0C

echo ========================================
echo   Fixing NumPy and All Dependencies
echo ========================================
echo.

echo [1/4] Uninstalling conflicting packages...
pip uninstall numpy scipy scikit-learn tensorflow keras tf-keras deepface mediapipe ultralytics -y

echo.
echo [2/4] Installing NumPy 1.x (compatible version)...
pip install "numpy<2.0.0"

echo.
echo [3/4] Installing core dependencies...
pip install scipy scikit-learn
pip install tensorflow==2.15.0
pip install keras==2.15.0

echo.
echo [4/4] Installing application packages...
pip install mediapipe==0.10.8
pip install ultralytics
pip install opencv-python
pip install fastapi
pip install uvicorn
pip install python-multipart
pip install supabase
pip install python-dotenv
pip install deepface

echo.
echo ========================================
echo   All Fixed! Try running app.py now
echo ========================================
pause
