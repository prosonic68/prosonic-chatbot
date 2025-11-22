@echo off
echo ========================================
echo TESTING NETWORK ACCESS
echo ========================================
echo.

REM Get IP Address
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    goto :found
)
:found
set IP=%IP:~1%

echo Your IP Address: %IP%
echo.
echo Testing if port 5000 is accessible...
echo.

REM Test if port is listening
netstat -an | findstr ":5000" | findstr "LISTENING" >nul
if errorlevel 1 (
    echo ERROR: Chatbot is NOT running on port 5000!
    echo.
    echo SOLUTION: Start the chatbot first:
    echo   python app.py
    echo.
    pause
    exit /b 1
)

echo [OK] Port 5000 is listening
echo.

REM Check firewall
netsh advfirewall firewall show rule name="Prosonic Chatbot" >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Firewall rule NOT found!
    echo.
    echo SOLUTION: Run FIX_FIREWALL_NOW.bat as Administrator
    echo.
) else (
    echo [OK] Firewall rule exists
    echo.
)

echo ========================================
echo TEST RESULTS
echo ========================================
echo.
echo Your chatbot URL: http://%IP%:5000
echo.
echo To test from another PC:
echo 1. Make sure both PCs are on SAME WiFi
echo 2. On the other PC, open browser
echo 3. Type: http://%IP%:5000
echo 4. Press Enter
echo.
echo If it doesn't work:
echo - Check firewall: Run FIX_FIREWALL_NOW.bat as Admin
echo - Verify same network: Both PCs on same WiFi
echo - Test locally first: http://localhost:5000
echo.
pause

