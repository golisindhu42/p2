@echo off
echo Starting AI Infrastructure System...

:: 1. Start Backend API
start "Backend API" cmd /k "cd backend && uvicorn app.main:app --reload"

:: 2. Start Celery Worker (AI Agent)
start "AI Agent Worker" cmd /k "cd backend && celery -A app.celery_app worker --pool=solo --loglevel=info"

:: 3. Start Frontend Dashboard
start "Frontend Dashboard" cmd /k "cd frontend && npm run dev"

echo All systems initialized.
echo Ensure Redis is running on port 6379!
pause
