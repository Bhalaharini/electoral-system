@echo off
title Simple Clean Install
color 0A

echo ========================================
echo   Clean Installation (Simplified)
echo ========================================
echo.

echo Uninstalling problematic packages...
pip uninstall tensorflow keras tf-keras deepface scipy scikit-learn retinaface -y

echo.
echo Installing core dependencies...
pip install "numpy==1.24.3"
pip install opencv-python
pip install mediapipe
pip install protobuf==3.20.3
pip install ultralytics
pip install fastapi
pip install uvicorn
pip install python-multipart
pip install supabase
pip install python-dotenv

echo.
echo ========================================
echo   Installation Complete!
echo   Starting backend...
echo ========================================
cd backend
python app.py
