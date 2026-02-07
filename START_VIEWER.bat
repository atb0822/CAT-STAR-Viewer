@echo off
REM CAT-STAR 2000 Viewer Client - Windows Launcher
REM This script checks dependencies and launches the viewer client

echo ===============================================
echo CAT-STAR 2000 VIEWER CLIENT - WINDOWS
echo ===============================================
echo.
echo Checking dependencies...
echo.

REM ============================================
REM CHECK PYTHON
REM ============================================
python --version >nul 2>&1
if errorlevel 1 (
    echo [X] Python is NOT installed
    echo.
    echo REQUIRED: Python 3.7 or higher
    echo.
    echo Please install Python from:
    echo https://www.python.org/downloads/
    echo.
    echo IMPORTANT: During installation, check the box:
    echo "Add Python to PATH"
    echo.
    echo After installing Python, run this script again.
    echo.
    pause
    exit /b 1
) else (
    for /f "tokens=*" %%i in ('python --version') do set PYTHON_VERSION=%%i
    echo [OK] Python detected: !PYTHON_VERSION!
)

REM ============================================
REM CHECK BROWSER
REM ============================================
set BROWSER_FOUND=0

REM Check for Chrome
if exist "C:\Program Files\Google\Chrome\Application\chrome.exe" (
    echo [OK] Google Chrome detected
    set BROWSER_FOUND=1
    goto :browser_ok
)
if exist "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" (
    echo [OK] Google Chrome detected
    set BROWSER_FOUND=1
    goto :browser_ok
)

REM Check for Edge
if exist "C:\Program Files\Microsoft\Edge\Application\msedge.exe" (
    echo [OK] Microsoft Edge detected
    set BROWSER_FOUND=1
    goto :browser_ok
)
if exist "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" (
    echo [OK] Microsoft Edge detected
    set BROWSER_FOUND=1
    goto :browser_ok
)

REM No browser found
echo [!] WARNING: Chrome or Edge not found in default locations
echo.
echo The viewer works best with Google Chrome or Microsoft Edge.
echo.
echo If you have a browser installed, the viewer will try to find it.
echo If not, please install one of these browsers:
echo.
echo Google Chrome: https://www.google.com/chrome/
echo Microsoft Edge: https://www.microsoft.com/edge/
echo.
echo Press any key to continue anyway...
pause >nul

:browser_ok

echo.
echo ===============================================
echo All dependencies OK!
echo ===============================================
echo.

REM ============================================
REM CHECK CONFIG FILE
REM ============================================
if not exist viewer_config.json (
    echo Creating default configuration...
    python catstar_viewer.py
    echo.
    echo Configuration created: viewer_config.json
    echo Please edit the configuration file with your server IP address
    echo.
    echo After editing, run this script again to start the viewer
    pause
    exit /b 0
)

REM ============================================
REM LAUNCH VIEWER
REM ============================================
echo Starting CAT-STAR 2000 Viewer...
echo.
python catstar_viewer.py

if errorlevel 1 (
    echo.
    echo Viewer stopped with error
    echo.
    echo Check the error message above
    echo.
    pause
)

exit /b 0
