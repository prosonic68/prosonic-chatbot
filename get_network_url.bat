@echo off
echo ========================================
echo Prosonic Chatbot - Network URL Finder
echo ========================================
echo.
echo Finding your IP address...
echo.

REM Get local IP address (skip loopback and auto-config)
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    set IP=%IP:~1%
    
    REM Skip 127.0.0.1 and 169.254.* (auto-config)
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
    echo Could not find IP address automatically.
    echo.
    echo Please run this command manually:
    echo   ipconfig
    echo.
    echo Look for IPv4 Address (not 127.0.0.1)
    pause
    exit /b 1
)

echo.
echo ========================================
echo YOUR NETWORK URL FOR MANAGER:
echo ========================================
echo.
echo   http://%IP%:5000
echo.
echo ========================================
echo.
echo Copy this URL and share with your manager!
echo.
echo Make sure:
echo   1. Chatbot is running (python app.py)
echo   2. Firewall allows port 5000
echo   3. Manager is on same network
echo.
pause


