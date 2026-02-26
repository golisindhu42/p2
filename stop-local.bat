@echo off
echo Stopping AI Infrastructure Monitoring System...
echo.

REM Kill processes on port 8000 (Backend)
echo Stopping Backend (port 8000)...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8000') do taskkill /F /PID %%a 2>nul

REM Kill processes on port 5173 (Frontend)
echo Stopping Frontend (port 5173)...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :5173') do taskkill /F /PID %%a 2>nul

echo.
echo All services stopped!
pause
