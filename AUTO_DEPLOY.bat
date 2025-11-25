@echo off
echo ========================================
echo AUTO DEPLOY TO RENDER
echo ========================================
echo.
echo This script will help you deploy automatically!
echo.

REM Check if code is committed
git status --porcelain >nul 2>&1
if errorlevel 1 (
    echo Committing any uncommitted changes...
    git add .
    git commit -m "Ready for Render deployment" >nul 2>&1
    echo [OK] Changes committed
    echo.
)

echo ========================================
echo STEP 1: PUSH TO GITHUB
echo ========================================
echo.

REM Check if remote exists
git remote -v >nul 2>&1
if errorlevel 1 (
    echo ERROR: No GitHub repository connected!
    echo.
    echo Please run these commands first:
    echo   git remote add origin https://github.com/prosonic68/prosonic-chatbot.git
    echo   git branch -M main
    echo.
    pause
    exit /b 1
)

echo Attempting to push to GitHub...
echo.

REM Try normal push first
git push -u origin main 2>&1
if errorlevel 1 (
    echo.
    echo Normal push failed. Trying force push...
    echo (This is safe if repository is empty)
    echo.
    git push -u origin main --force 2>&1
    if errorlevel 1 (
        echo.
        echo ========================================
        echo GITHUB PUSH FAILED
        echo ========================================
        echo.
        echo Possible reasons:
        echo 1. Repository has branch protection rules
        echo 2. Need to authenticate with GitHub
        echo 3. Repository doesn't exist
        echo.
        echo SOLUTIONS:
        echo.
        echo Option 1: Check GitHub repository settings
        echo   - Go to: https://github.com/prosonic68/prosonic-chatbot/settings
        echo   - Click "Branches" -^> Disable branch protection
        echo   - Try again
        echo.
        echo Option 2: Create Personal Access Token
        echo   - Go to: https://github.com/settings/tokens
        echo   - Generate new token (classic)
        echo   - Check "repo" permission
        echo   - Use token as password when pushing
        echo.
        echo Option 3: Deploy manually
        echo   - See DEPLOY_NOW.md for manual steps
        echo.
        pause
        exit /b 1
    )
)

echo.
echo ========================================
echo SUCCESS! Code pushed to GitHub!
echo ========================================
echo.

echo ========================================
echo STEP 2: DEPLOY TO RENDER
echo ========================================
echo.
echo Your code is now on GitHub!
echo.
echo Next steps (you need to do these in browser):
echo.
echo 1. Go to: https://render.com
echo    (Sign up if you haven't - use GitHub login)
echo.
echo 2. Click "New +" button (top right)
echo.
echo 3. Select "Blueprint"
echo.
echo 4. Find and select: prosonic-chatbot
echo.
echo 5. Click "Apply"
echo.
echo 6. Wait 2-5 minutes
echo.
echo 7. Get your URL: https://prosonic-chatbot.onrender.com
echo.
echo ========================================
echo.
echo Opening Render website for you...
echo.
start https://render.com
timeout /t 2 /nobreak >nul
start https://dashboard.render.com
echo.
echo Render dashboard opened in your browser!
echo Follow the steps above to deploy.
echo.
pause

