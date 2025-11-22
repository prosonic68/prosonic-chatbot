@echo off
echo ========================================
echo SETUP NGROK - EASIEST SOLUTION
echo ========================================
echo.
echo This will help you set up ngrok to share
echo your chatbot with anyone, anywhere!
echo.
echo Advantages:
echo - Works from anywhere (not just same network)
echo - No firewall configuration needed
echo - Free to use
echo - HTTPS automatically enabled
echo.
echo ========================================
echo.

REM Check if ngrok exists
if exist "ngrok.exe" (
    echo [OK] ngrok.exe found!
    echo.
    echo Starting chatbot...
    start "Chatbot" cmd /k "python app.py"
    timeout /t 3 /nobreak >nul
    echo.
    echo Starting ngrok tunnel...
    echo.
    echo Your public URL will be shown below:
    echo Share this URL with your organization!
    echo.
    ngrok http 5000
) else (
    echo ngrok.exe not found!
    echo.
    echo ========================================
    echo SETUP INSTRUCTIONS:
    echo ========================================
    echo.
    echo 1. Download ngrok:
    echo    https://ngrok.com/download
    echo.
    echo 2. Extract ngrok.exe to this folder:
    echo    D:\Prosonic chat bot\
    echo.
    echo 3. (Optional) Sign up for free account:
    echo    https://dashboard.ngrok.com/signup
    echo    - Get authtoken
    echo    - Run: ngrok config add-authtoken YOUR_TOKEN
    echo    - This gives you permanent URLs
    echo.
    echo 4. Run this script again!
    echo.
    echo ========================================
    echo.
    echo After downloading ngrok.exe, place it in:
    echo %CD%
    echo.
    pause
)

