@echo off
echo ========================================
echo FIXING FIREWALL FOR ORGANIZATION ACCESS
echo ========================================
echo.
echo This will configure Windows Firewall to allow
echo your organization to access the chatbot.
echo.
echo NOTE: You MUST run this as Administrator!
echo.
pause

echo.
echo Removing old firewall rules (if any)...
netsh advfirewall firewall delete rule name="Prosonic Chatbot" >nul 2>&1

echo.
echo Adding new firewall rule...
netsh advfirewall firewall add rule name="Prosonic Chatbot" dir=in action=allow protocol=TCP localport=5000 profile=private,public

if errorlevel 1 (
    echo.
    echo ========================================
    echo ERROR: Could not configure firewall!
    echo ========================================
    echo.
    echo SOLUTION:
    echo 1. Right-click this file
    echo 2. Select "Run as administrator"
    echo 3. Try again
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo SUCCESS! Firewall configured!
echo ========================================
echo.
echo Your organization can now access:
echo   http://192.168.1.13:5000
echo.
echo Test it from another PC on the same network!
echo.
pause

