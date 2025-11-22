@echo off
echo ========================================
echo PUSH CODE TO GITHUB
echo ========================================
echo.
echo This will help you push your code to GitHub
echo so you can deploy to Render.
echo.
echo ========================================
echo.

REM Check if remote exists
git remote -v >nul 2>&1
if errorlevel 1 (
    echo No GitHub repository connected yet.
    echo.
    echo STEP 1: Create GitHub Repository
    echo.
    echo 1. Go to: https://github.com/new
    echo 2. Repository name: prosonic-chatbot
    echo 3. Choose Public or Private
    echo 4. DO NOT initialize with README
    echo 5. Click "Create repository"
    echo.
    echo STEP 2: Get Your Repository URL
    echo.
    echo After creating, GitHub will show you a URL like:
    echo   https://github.com/YOUR_USERNAME/prosonic-chatbot.git
    echo.
    echo Copy that URL and paste it below:
    echo.
    set /p GITHUB_URL="Enter your GitHub repository URL: "
    
    if "%GITHUB_URL%"=="" (
        echo.
        echo ERROR: No URL provided!
        echo Please run this script again and provide the URL.
        pause
        exit /b 1
    )
    
    echo.
    echo Connecting to GitHub...
    git remote add origin %GITHUB_URL%
    if errorlevel 1 (
        echo.
        echo ERROR: Could not add remote.
        echo Make sure the URL is correct.
        pause
        exit /b 1
    )
    
    echo [OK] Connected to GitHub!
    echo.
) else (
    echo GitHub repository already connected.
    git remote -v
    echo.
)

echo STEP 3: Pushing code to GitHub...
echo.

REM Rename branch to main if needed
git branch -M main >nul 2>&1

REM Push to GitHub
git push -u origin main

if errorlevel 1 (
    echo.
    echo ========================================
    echo ERROR: Push failed!
    echo ========================================
    echo.
    echo Possible reasons:
    echo 1. GitHub repository doesn't exist
    echo 2. Wrong repository URL
    echo 3. Not authenticated with GitHub
    echo.
    echo Solutions:
    echo 1. Create repository at: https://github.com/new
    echo 2. Check repository URL
    echo 3. Authenticate: git config --global user.name "Your Name"
    echo 4. Authenticate: git config --global user.email "your.email@example.com"
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo SUCCESS! Code pushed to GitHub!
echo ========================================
echo.
echo Next step: Deploy to Render
echo.
echo 1. Go to: https://render.com
echo 2. Sign up with GitHub
echo 3. Click "New +" -^> "Blueprint"
echo 4. Select your repository
echo 5. Click "Apply"
echo.
echo See DEPLOY_TO_RENDER_NOW.md for detailed instructions!
echo.
pause

