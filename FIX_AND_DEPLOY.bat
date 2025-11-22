@echo off
echo ========================================
echo FIX GITHUB PUSH AND DEPLOY TO RENDER
echo ========================================
echo.

echo Step 1: Checking git status...
git status
echo.

echo Step 2: Checking remote repository...
git remote -v
echo.

echo ========================================
echo GITHUB PUSH OPTIONS:
echo ========================================
echo.
echo Option 1: Try normal push
echo Option 2: Try force push (if repo is empty)
echo Option 3: Create new repository
echo.
choice /C 123 /M "Choose option"

if errorlevel 3 goto :new_repo
if errorlevel 2 goto :force_push
if errorlevel 1 goto :normal_push

:normal_push
echo.
echo Trying normal push...
git push -u origin main
if errorlevel 1 (
    echo.
    echo Push failed. Try force push or create new repo.
    pause
    exit /b 1
)
goto :success

:force_push
echo.
echo WARNING: Force push will overwrite remote repository!
echo Only use if repository is empty or you're sure.
echo.
choice /C YN /M "Continue with force push"
if errorlevel 2 goto :end
if errorlevel 1 (
    echo.
    echo Force pushing...
    git push -u origin main --force
    if errorlevel 1 (
        echo.
        echo Force push failed. Try creating new repository.
        pause
        exit /b 1
    )
    goto :success
)

:new_repo
echo.
echo ========================================
echo CREATE NEW REPOSITORY
echo ========================================
echo.
echo 1. Go to: https://github.com/new
echo 2. Create repository: prosonic-chatbot-v2
echo 3. DO NOT add README or .gitignore
echo 4. Click "Create repository"
echo 5. Copy the repository URL
echo.
set /p NEW_REPO="Enter new repository URL: "
if "%NEW_REPO%"=="" (
    echo No URL provided. Exiting.
    pause
    exit /b 1
)
echo.
echo Updating remote URL...
git remote set-url origin %NEW_REPO%
echo.
echo Pushing to new repository...
git push -u origin main
if errorlevel 1 (
    echo.
    echo Push failed. Check the URL and try again.
    pause
    exit /b 1
)
goto :success

:success
echo.
echo ========================================
echo SUCCESS! Code pushed to GitHub!
echo ========================================
echo.
echo Next step: Deploy to Render
echo.
echo 1. Go to: https://render.com
echo 2. Sign up with GitHub (free)
echo 3. Click "New +" -^> "Blueprint"
echo 4. Select your repository
echo 5. Click "Apply"
echo 6. Wait 2-5 minutes
echo 7. Get your URL!
echo.
echo See DEPLOY_NOW.md for detailed instructions!
echo.
:end
pause

