@echo off
echo Starting Company Chatbot...
echo.

REM Check if .env file exists
if not exist .env (
    echo .env file not found. Running setup...
    python setup.py
    echo.
)

REM Install dependencies if needed
if not exist venv (
    echo Creating virtual environment...
    python -m venv venv
    echo Installing dependencies...
    call venv\Scripts\activate.bat
    pip install -r requirements.txt
) else (
    call venv\Scripts\activate.bat
)

echo.
echo Starting Flask server...
echo Chatbot will be available at http://localhost:5000
echo.
python app.py
pause

