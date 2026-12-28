@echo off
echo [1/3] Creating virtual environment using Python 3.11...

:: Спробуємо створити venv саме для версії 3.11
py -3.11 -m venv venv
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Python 3.11 not found! 
    echo Please make sure Python 3.11 64-bit is installed.
    echo You can check your versions by running: py --list
    pause
    exit /b
)

echo [2/3] Updating pip and installing dependencies...
call venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt

echo [3/3] Checking for FFmpeg...
ffmpeg -version >nul 2>&1
if %errorlevel% neq 0 (
    echo WARNING: FFmpeg was not found!
) else (
    echo FFmpeg is installed and ready.
)

echo.
echo Setup is complete with Python 3.11!
pause