@echo off
title Install - Link Building Automation
cd /d "%~dp0"
echo.
echo === Link Building Automation: one-time setup ===
echo.
py -3.12 --version >nul 2>&1
if errorlevel 1 (
    py -3 --version >nul 2>&1
    if errorlevel 1 (
        echo Python was not found. Install Python 3.12 from https://www.python.org/downloads/
        echo IMPORTANT: tick "Add python.exe to PATH" on the first installer screen, then run this file again.
        pause
        exit /b 1
    )
    set PYCMD=py -3
) else (
    set PYCMD=py -3.12
)
if not exist venv (
    echo Creating private Python environment...
    %PYCMD% -m venv venv
    if errorlevel 1 ( echo Could not create environment. & pause & exit /b 1 )
)
call venv\Scripts\activate.bat
python -m pip install --upgrade pip
pip install -r requirements.txt
if errorlevel 1 ( echo Install failed - check your internet connection and try again. & pause & exit /b 1 )
if not exist .env copy .env.example .env >nul
echo.
echo Setup finished. Double-click run.bat to start the application.
pause
