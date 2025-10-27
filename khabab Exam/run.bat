@echo off
echo ================================
echo   Exam Results System Launcher
echo ================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python from https://python.org
    pause
    exit /b 1
)

echo Python detected!
echo.

REM Check if virtual environment exists
if not exist "venv" (
    echo Creating virtual environment...
    python -m venv venv
    echo Virtual environment created!
    echo.
)

REM Activate virtual environment
echo Activating virtual environment...
call venv\Scripts\activate.bat

REM Install requirements
echo Checking dependencies...
pip install -r requirements.txt --quiet
echo.

REM Create placeholder logo if it doesn't exist
if not exist "assets\logo.png" (
    echo Creating placeholder logo...
    python create_logo.py
    echo.
)

REM Start the application
echo ================================
echo Starting the application...
echo ================================
echo.
echo Access the application at:
echo   - Student Portal: http://localhost:5000
echo   - Admin Panel: http://localhost:5000/admin/login
echo.
echo Default admin credentials:
echo   Username: admin
echo   Password: admin123
echo.
echo Press Ctrl+C to stop the server
echo ================================
echo.

python app.py

pause

