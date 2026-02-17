@echo off
title Stopping Election System
color 0C

echo ========================================
echo   Stopping All Services...
echo ========================================
echo.

echo Stopping Backend Server (Python)...
taskkill /F /FI "WINDOWTITLE eq Backend Server*" >nul 2>&1

echo Stopping Frontend Server (Node)...
taskkill /F /FI "WINDOWTITLE eq Frontend Server*" >nul 2>&1

echo.
echo All services stopped.
timeout /t 2 /nobreak >nul
