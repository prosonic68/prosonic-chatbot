@echo off
echo ========================================
echo Prosonic Chatbot - Local Network Deployment
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    pause
    exit /b 1
)

echo [1/5] Getting your IP address...
echo.

REM Get local IP address
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    goto :found
)
:found
set IP=%IP:~1%
echo Your IP Address: %IP%
echo.

echo [2/5] Installing dependencies...
pip install -r requirements.txt
echo.

echo [3/5] Checking firewall...
echo.
echo IMPORTANT: You need to allow port 5000 through Windows Firewall
echo Run this command as Administrator:
echo   New-NetFirewallRule -DisplayName "Prosonic Chatbot" -Direction Inbound -Protocol TCP -LocalPort 5000 -Action Allow
echo.
pause

echo [4/5] Starting chatbot...
echo.
echo ========================================
echo Chatbot URL: http://%IP%:5000
echo Local URL:   http://localhost:5000
echo ========================================
echo.
echo Share the IP URL with your employees!
echo.
echo Press Ctrl+C to stop the chatbot
echo.

python app.py

pause


