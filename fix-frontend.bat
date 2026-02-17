@echo off
title Fix Frontend Installation
color 0C

echo ========================================
echo   Fixing Frontend Dependencies
echo ========================================
echo.

echo Removing node_modules and package-lock...
rmdir /s /q node_modules 2>nul
del package-lock.json 2>nul

echo.
echo Installing dependencies...
npm install

echo.
echo ========================================
echo   Installation Complete!
echo   Run: npm run dev
echo ========================================
pause
