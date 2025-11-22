@echo off
echo ========================================
echo FIX WINDOWS DEFENDER FOR CHATBOT
echo ========================================
echo.
echo This will configure Windows Defender to allow
echo the chatbot to be accessed from other PCs.
echo.
echo MUST run as Administrator!
echo.
pause

echo.
echo Step 1: Adding Python to Windows Defender exceptions...
echo.

REM Find Python path
where python >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python not found in PATH
    echo Please add Python to PATH or provide full path
    pause
    exit /b 1
)

for /f "delims=" %%i in ('where python') do (
    set PYTHON_PATH=%%i
    goto :python_found
)
:python_found

echo Python found at: %PYTHON_PATH%
echo.

REM Add firewall rule for Python
netsh advfirewall firewall delete rule name="Python - Prosonic Chatbot" >nul 2>&1
netsh advfirewall firewall add rule name="Python - Prosonic Chatbot" dir=in action=allow program="%PYTHON_PATH%" enable=yes profile=private,public

echo Step 2: Configuring port 5000...
netsh advfirewall firewall delete rule name="Prosonic Chatbot" >nul 2>&1
netsh advfirewall firewall add rule name="Prosonic Chatbot" dir=in action=allow protocol=TCP localport=5000 profile=private,public enable=yes

echo.
echo ========================================
echo MANUAL STEPS REQUIRED:
echo ========================================
echo.
echo Please do these steps manually:
echo.
echo 1. Open Windows Security:
echo    - Press Win + I
echo    - Go to Privacy ^& Security
echo    - Click Windows Security
echo    - Click Firewall ^& network protection
echo.
echo 2. Allow Python through firewall:
echo    - Click "Allow an app through firewall"
echo    - Click "Change Settings"
echo    - Find "Python" in the list
echo    - Check BOTH "Private" and "Public" boxes
echo    - If Python is not listed:
echo      * Click "Allow another app..."
echo      * Click "Browse"
echo      * Navigate to: %PYTHON_PATH%
echo      * Click "Add"
echo      * Check BOTH "Private" and "Public"
echo    - Click OK
echo.
echo 3. Check network profile:
echo    - In Firewall ^& network protection
echo    - Click on your active network
echo    - Make sure it's set to "Private" (not Public)
echo    - Public networks have stricter firewall rules
echo.
echo ========================================
echo.
echo After completing these steps, test from another PC!
echo.
pause

