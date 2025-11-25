@echo off
echo ========================================
echo FIX GITHUB SECRET DETECTION
echo ========================================
echo.
echo GitHub detected an API key in your code history.
echo.
echo You have 2 options:
echo.
echo ========================================
echo OPTION 1: ALLOW SECRET (EASIEST)
echo ========================================
echo.
echo 1. Open this URL in your browser:
echo    https://github.com/prosonic68/prosonic-chatbot/security/secret-scanning/unblock-secret/35pUe1ryYqJQ3ESxqZ4lM8CCRJp
echo.
echo 2. Click "Allow secret" button
echo.
echo 3. Run: git push -u origin main
echo.
echo ========================================
echo OPTION 2: REMOVE FROM HISTORY
echo ========================================
echo.
echo This will rewrite git history to remove the secret.
echo.
choice /C 12 /M "Choose option (1=Allow, 2=Remove from history)"

if errorlevel 2 goto :remove_history
if errorlevel 1 goto :allow_secret

:allow_secret
echo.
echo Opening GitHub URL for you...
start https://github.com/prosonic68/prosonic-chatbot/security/secret-scanning/unblock-secret/35pUe1ryYqJQ3ESxqZ4lM8CCRJp
echo.
echo After allowing the secret on GitHub, run:
echo   git push -u origin main
echo.
pause
exit /b 0

:remove_history
echo.
echo WARNING: This will rewrite git history!
echo.
choice /C YN /M "Continue"
if errorlevel 2 goto :end
if errorlevel 1 (
    echo.
    echo Removing secret from git history...
    echo.
    
    REM Use git filter-branch to remove the secret
    git filter-branch --force --index-filter "git rm --cached --ignore-unmatch NEXT_STEPS.md" --prune-empty --tag-name-filter cat -- --all
    
    REM Restore the file with the fixed version
    git checkout HEAD -- NEXT_STEPS.md
    
    echo.
    echo History rewritten. Now try pushing:
    echo   git push -u origin main --force
    echo.
    echo NOTE: Force push is needed after rewriting history!
    echo.
)

:end
pause

