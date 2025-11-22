@echo off
echo ========================================
echo COMPLETE FIX - Organization Access
echo ========================================
echo.
echo This will fix ALL firewall and network issues
echo.
echo NOTE: MUST run as Administrator!
echo.
pause

REM Get IP
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    goto :found
)
:found
set IP=%IP:~1%

echo.
echo Your IP Address: %IP%
echo.

echo Step 1: Removing old firewall rules...
netsh advfirewall firewall delete rule name="Prosonic Chatbot" >nul 2>&1
netsh advfirewall firewall delete rule name="Python - Prosonic Chatbot" >nul 2>&1

echo Step 2: Adding firewall rule for port 5000...
netsh advfirewall firewall add rule name="Prosonic Chatbot" dir=in action=allow protocol=TCP localport=5000 profile=private,public enable=yes

echo Step 3: Allowing Python through firewall...
where python >nul 2>&1
if not errorlevel 1 (
    for /f "delims=" %%i in ('where python') do (
        netsh advfirewall firewall add rule name="Python - Prosonic Chatbot" dir=in action=allow program="%%i" enable=yes profile=private,public >nul 2>&1
    )
)

echo Step 4: Checking Windows Defender...
echo.
echo IMPORTANT: Check Windows Defender Firewall settings manually:
echo 1. Open Windows Security
echo 2. Go to Firewall ^& network protection
echo 3. Click "Allow an app through firewall"
echo 4. Find Python and make sure both Private and Public are checked
echo.

echo Step 5: Testing port...
netstat -an | findstr ":5000" | findstr "LISTENING" >nul
if errorlevel 1 (
    echo.
    echo WARNING: Port 5000 is NOT listening!
    echo Start the chatbot: python app.py
    echo.
) else (
    echo [OK] Port 5000 is listening
)

echo.
echo ========================================
echo FIREWALL CONFIGURED!
echo ========================================
echo.
echo Your Organization URL: http://%IP%:5000
echo.
echo NEXT STEPS:
echo.
echo 1. Make sure chatbot is running:
echo    python app.py
echo    (Should see: Running on http://0.0.0.0:5000)
echo.
echo 2. Test on YOUR PC first:
echo    - http://localhost:5000 (should work)
echo    - http://%IP%:5000 (should also work)
echo.
echo 3. If both work on your PC, test from another PC:
echo    - Must be on SAME WiFi/Network
echo    - Open browser: http://%IP%:5000
echo.
echo 4. If still not working, try:
echo    - Temporarily disable Windows Defender Firewall
echo    - Test if it works (if yes, firewall is blocking)
echo    - Re-enable and configure properly
echo.
echo ========================================
pause

