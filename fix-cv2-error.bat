@echo off
title Fix CV2 Error
color 0E

echo ========================================
echo   Fixing "No module named cv2" Error
echo ========================================
echo.

echo Installing OpenCV...
pip uninstall opencv-python opencv-python-headless -y
pip install opencv-python==4.8.1.78

echo.
echo Installing other critical packages...
pip install numpy==1.24.3
pip install mediapipe==0.10.8

echo.
echo ========================================
echo   Fix Complete!
echo   Try running: python backend\app.py
echo ========================================
pause
