@echo off
echo ========================================
echo DEPLOY TO RENDER - QUICK START
echo ========================================
echo.
echo This will guide you through deploying
echo your chatbot to Render.com
echo.
echo ========================================
echo.

REM Check if code is committed
git status --porcelain >nul 2>&1
if errorlevel 1 (
    echo Checking git status...
    git status
    echo.
    echo You have uncommitted changes.
    echo.
    choice /C YN /M "Do you want to commit all changes now"
    if errorlevel 2 goto :skip_commit
    if errorlevel 1 goto :skip_commit
    
    echo.
    echo Committing changes...
    git add .
    git commit -m "Prepare for Render deployment"
    echo [OK] Changes committed!
    echo.
)

:skip_commit

REM Check if GitHub remote exists
git remote -v >nul 2>&1
if errorlevel 1 (
    echo.
    echo ========================================
    echo STEP 1: PUSH TO GITHUB
    echo ========================================
    echo.
    echo You need to push your code to GitHub first.
    echo.
    echo Option A: Use the helper script
    echo   - Run: PUSH_TO_GITHUB.bat
    echo.
    echo Option B: Manual steps
    echo   1. Go to: https://github.com/new
    echo   2. Create repository: prosonic-chatbot
    echo   3. Copy the commands GitHub shows
    echo   4. Run them in terminal
    echo.
    echo After pushing to GitHub, run this script again!
    echo.
    pause
    exit /b 0
) else (
    echo [OK] GitHub repository connected
    git remote -v
    echo.
)

echo ========================================
echo STEP 2: DEPLOY TO RENDER
echo ========================================
echo.
echo Your code is ready! Now deploy to Render:
echo.
echo 1. Go to: https://render.com
echo 2. Sign up with GitHub (free)
echo 3. Click "New +" button
echo 4. Select "Blueprint"
echo 5. Select your GitHub repository: prosonic-chatbot
echo 6. Click "Apply"
echo 7. Wait 2-5 minutes for deployment
echo 8. Get your URL: https://prosonic-chatbot.onrender.com
echo.
echo ========================================
echo.
echo Detailed instructions: DEPLOY_TO_RENDER_NOW.md
echo Quick guide: QUICK_DEPLOY_RENDER.md
echo.
echo ========================================
pause

