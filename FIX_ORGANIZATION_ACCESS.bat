@echo off
echo ========================================
echo FIXING ORGANIZATION ACCESS - COMPLETE SETUP
echo ========================================
echo.
echo This will configure everything needed for
echo your organization to access the chatbot.
echo.
echo NOTE: Run this as Administrator for best results!
echo.
pause

REM Get IP Address
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    goto :found
)
:found
set IP=%IP:~1%

echo.
echo Step 1: Configuring Windows Firewall...
echo.

REM Remove old rules
netsh advfirewall firewall delete rule name="Prosonic Chatbot" >nul 2>&1

REM Add firewall rule for port 5000
netsh advfirewall firewall add rule name="Prosonic Chatbot" dir=in action=allow protocol=TCP localport=5000 profile=private,public

REM Allow Python through firewall
echo.
echo Step 2: Allowing Python through firewall...
where python >nul 2>&1
if not errorlevel 1 (
    for /f "delims=" %%i in ('where python') do (
        set PYTHON_PATH=%%i
        goto :python_found
    )
)
:python_found
if defined PYTHON_PATH (
    netsh advfirewall firewall add rule name="Python - Prosonic Chatbot" dir=in action=allow program="%PYTHON_PATH%" enable=yes profile=private,public >nul 2>&1
)

echo.
echo Step 3: Checking if chatbot is running...
netstat -an | findstr ":5000" | findstr "LISTENING" >nul
if errorlevel 1 (
    echo.
    echo WARNING: Chatbot is NOT running!
    echo.
    echo Please start the chatbot:
    echo   python app.py
    echo.
) else (
    echo [OK] Chatbot is running on port 5000
)

echo.
echo ========================================
echo CONFIGURATION COMPLETE!
echo ========================================
echo.
echo Your Organization Access URL:
echo   http://%IP%:5000
echo.
echo IMPORTANT CHECKS:
echo.
echo 1. Make sure chatbot is running:
echo    - Check if you see "Running on http://0.0.0.0:5000"
echo    - If not, run: python app.py
echo.
echo 2. Test from your PC first:
echo    - Open browser: http://localhost:5000
echo    - If this works, network access should work too
echo.
echo 3. From another PC:
echo    - Must be on SAME WiFi/Network
echo    - Open browser: http://%IP%:5000
echo.
echo 4. If still not working:
echo    - Check Windows Defender Firewall settings
echo    - Temporarily disable antivirus to test
echo    - Verify both PCs are on same network
echo.
echo ========================================
pause

