@echo off
echo ========================================
echo CONFIGURING FIREWALL FOR ORGANIZATION ACCESS
echo ========================================
echo.
echo This will allow port 5000 through Windows Firewall
echo so your organization can access the chatbot.
echo.
echo NOTE: This requires Administrator privileges.
echo.
pause

REM Add firewall rule
netsh advfirewall firewall add rule name="Prosonic Chatbot" dir=in action=allow protocol=TCP localport=5000

if errorlevel 1 (
    echo.
    echo ERROR: Could not configure firewall.
    echo Please run this file as Administrator.
    echo.
    echo Right-click this file and select "Run as administrator"
    echo.
) else (
    echo.
    echo SUCCESS! Firewall configured.
    echo Your organization can now access the chatbot.
    echo.
)

pause

