@echo off
title Push to GitHub
color 0B

echo ========================================
echo   Pushing to GitHub
echo ========================================
echo.

echo Initializing git repository...
git init

echo.
echo Adding remote repository...
git remote add origin https://github.com/Bhalaharini/electoral-system.git

echo.
echo Adding all files...
git add .

echo.
echo Committing changes...
git commit -m "Initial commit: Tamil Nadu Election System"

echo.
echo Pushing to GitHub...
git branch -M main
git push -u origin main --force

echo.
echo ========================================
echo   Push Complete!
echo   Visit: https://github.com/Bhalaharini/electoral-system
echo ========================================
pause
