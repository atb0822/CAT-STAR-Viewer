@echo off
REM CAT-STAR 2000 Viewer Client - Windows Stop Script
REM This script stops the running viewer client

echo ===============================================
echo CAT-STAR 2000 VIEWER - STOP VIEWER
echo ===============================================
echo.

echo Stopping CAT-STAR 2000 Viewer...
echo.

REM Kill any running Python viewer processes
taskkill /F /IM python.exe /FI "WINDOWTITLE eq CAT-STAR*" >nul 2>&1
taskkill /F /IM pythonw.exe /FI "WINDOWTITLE eq CAT-STAR*" >nul 2>&1

REM Kill Chrome/Chromium processes launched by viewer (kiosk mode)
taskkill /F /IM chrome.exe /FI "WINDOWTITLE eq *CAT-STAR*" >nul 2>&1
taskkill /F /IM msedge.exe /FI "WINDOWTITLE eq *CAT-STAR*" >nul 2>&1

REM More aggressive - kill all Chrome/Edge in kiosk mode (if needed)
REM Uncomment these lines if above doesn't work
REM taskkill /F /IM chrome.exe >nul 2>&1
REM taskkill /F /IM msedge.exe >nul 2>&1

echo.
echo Viewer stopped!
echo.
echo If the display is still showing, you can also:
echo - Press Alt+F4 to close the browser window
echo - Press F11 to exit fullscreen, then close normally
echo.

pause
