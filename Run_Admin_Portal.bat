@echo off
setlocal
:: Get the directory of the script
cd /d %~dp0admin_portal

title Go Helper Admin Portal

echo ==========================================
echo    Go Helper Admin Portal Launcher
echo ==========================================
echo.

:: Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python not found! 
    echo Please install Python from https://python.org
    pause
    exit /b
)

:: Check for serviceAccountKey.json
if not exist "serviceAccountKey.json" (
    echo [WARNING] serviceAccountKey.json not found in admin_portal folder.
    echo The portal will start, but database connection may fail.
    echo.
)

:: Install/Check requirements
echo [1/2] Checking dependencies...
python -m pip install -r requirements.txt --quiet

:: Start the portal
echo [2/2] Starting Admin Portal...
echo.
echo ==========================================
echo  URL: http://localhost:8000
echo ==========================================
echo.
echo (Keep this window open while using the portal)
echo.

python main.py

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] The portal closed unexpectedly.
    pause
)
