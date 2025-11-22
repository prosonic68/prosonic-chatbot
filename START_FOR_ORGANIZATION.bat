@echo off
echo ========================================
echo PROSONIC CHATBOT - ORGANIZATION ACCESS
echo ========================================
echo.

REM Get IP Address
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    goto :found
)
:found
set IP=%IP:~1%

echo Your Organization Access URL:
echo.
echo   http://%IP%:5000
echo.
echo ========================================
echo.

REM Check if firewall rule exists
netsh advfirewall firewall show rule name="Prosonic Chatbot" >nul 2>&1
if errorlevel 1 (
    echo Configuring firewall...
    echo.
    echo NOTE: You may need to run this as Administrator
    echo       to configure the firewall automatically.
    echo.
    netsh advfirewall firewall add rule name="Prosonic Chatbot" dir=in action=allow protocol=TCP localport=5000 >nul 2>&1
    if errorlevel 1 (
        echo.
        echo WARNING: Could not configure firewall automatically.
        echo Please run as Administrator or configure manually.
        echo.
    ) else (
        echo Firewall configured successfully!
        echo.
    )
) else (
    echo Firewall already configured.
    echo.
)

echo ========================================
echo STARTING CHATBOT...
echo ========================================
echo.
echo Share this URL with your organization:
echo   http://%IP%:5000
echo.
echo IMPORTANT:
echo - Keep this window OPEN
echo - Everyone must be on SAME WiFi/Network
echo - Works on PC, mobile, tablet
echo.
echo Press Ctrl+C to stop the chatbot
echo.
echo ========================================
echo.

python app.py

pause

