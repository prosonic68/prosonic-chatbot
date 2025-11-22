@echo off
echo ========================================
echo QUICK FIX - Organization Access
echo ========================================
echo.

REM Get IP
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    goto :found
)
:found
set IP=%IP:~1%

echo Current IP: %IP%
echo.
echo Fixing firewall rules...
echo.

REM Delete and recreate firewall rule
netsh advfirewall firewall delete rule name="Prosonic Chatbot" >nul 2>&1
netsh advfirewall firewall add rule name="Prosonic Chatbot" dir=in action=allow protocol=TCP localport=5000 profile=private,public

echo.
echo ========================================
echo DONE!
echo ========================================
echo.
echo Test from another PC:
echo   http://%IP%:5000
echo.
echo Make sure:
echo 1. Chatbot is running (python app.py)
echo 2. Both PCs on same WiFi
echo 3. Test from your PC first: http://%IP%:5000
echo.
pause

