@echo off
echo ========================================
echo Prosonic Chatbot - Start for Manager Access
echo ========================================
echo.

REM Get IP Address
echo [1/3] Finding your network IP address...
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    set IP=%IP:~1%
    echo %IP% | findstr /r "^127\." >nul
    if errorlevel 1 (
        echo %IP% | findstr /r "^169\.254\." >nul
        if errorlevel 1 (
            goto :found
        )
    )
)

:found
if not defined IP (
    echo ERROR: Could not find IP address automatically.
    echo Please run: ipconfig
    pause
    exit /b 1
)

echo    Your IP: %IP%
echo.

REM Check firewall
echo [2/3] Checking firewall...
netsh advfirewall firewall show rule name="Prosonic Chatbot" >nul 2>&1
if errorlevel 1 (
    echo    WARNING: Firewall rule not found!
    echo    You may need to allow port 5000 manually.
    echo    Or run deploy_local_network.ps1 as Administrator first.
    echo.
) else (
    echo    Firewall rule exists - OK!
    echo.
)

echo [3/3] Starting chatbot...
echo.
echo ========================================
echo CHATBOT IS STARTING
echo ========================================
echo.
echo YOUR NETWORK URL FOR MANAGER:
echo.
echo   http://%IP%:5000
echo.
echo ========================================
echo.
echo IMPORTANT:
echo   - Keep this window open!
echo   - Share the URL above with your manager
echo   - Manager must be on same WiFi/network
echo.
echo Press Ctrl+C to stop the chatbot
echo.
echo ========================================
echo.

python app.py

pause


