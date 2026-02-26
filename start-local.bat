@echo off
echo ========================================
echo AI Infrastructure Monitoring System
echo Local Development Startup
echo ========================================
echo.

REM Check if .env exists
if not exist backend\.env (
    echo Error: backend\.env not found
    echo Please make sure .env file exists in backend folder
    pause
    exit /b 1
)

echo [1/4] Setting up Python virtual environment...
cd backend
if not exist venv (
    python -m venv venv
    echo Virtual environment created
) else (
    echo Virtual environment already exists
)

echo.
echo [2/4] Installing Python dependencies...
call venv\Scripts\activate.bat
pip install -r requirements.txt --quiet

echo.
echo [3/4] Starting Backend Server...
start "Backend API" cmd /k "cd /d %CD% && venv\Scripts\activate.bat && uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"

cd ..

echo.
echo [4/4] Starting Frontend...
cd frontend

if not exist node_modules (
    echo Installing Node.js dependencies...
    call npm install
)

start "Frontend Dev Server" cmd /k "cd /d %CD% && npm run dev"

cd ..

echo.
echo ========================================
echo Deployment Complete!
echo ========================================
echo.
echo Frontend: http://localhost:5173
echo Backend:  http://localhost:8000
echo API Docs: http://localhost:8000/docs
echo.
echo Press any key to view the application...
pause >nul

start http://localhost:5173

echo.
echo To stop the servers, close the terminal windows
echo or press Ctrl+C in each window
echo.
