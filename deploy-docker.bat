@echo off
REM AI Infrastructure Monitoring System - Docker Deployment Script (Windows)

echo Starting AI Infrastructure Monitoring System Deployment...
echo.

REM Check if Docker is installed
docker --version >nul 2>&1
if errorlevel 1 (
    echo Docker is not installed. Please install Docker Desktop first.
    pause
    exit /b 1
)

REM Check if Docker Compose is installed
docker-compose --version >nul 2>&1
if errorlevel 1 (
    echo Docker Compose is not installed. Please install Docker Desktop first.
    pause
    exit /b 1
)

REM Check for .env file
if not exist .env (
    echo .env file not found. Creating from template...
    echo OPENAI_API_KEY=your_openai_api_key_here > .env
    echo .env file created. Please update it with your OpenAI API key.
    echo Edit .env and then run this script again.
    pause
    exit /b 1
)

REM Check if OPENAI_API_KEY is set
findstr /C:"your_openai_api_key_here" .env >nul
if not errorlevel 1 (
    echo Please update OPENAI_API_KEY in .env file before deploying.
    pause
    exit /b 1
)

echo Building Docker images...
docker-compose build

echo.
echo Starting services...
docker-compose up -d

echo.
echo Waiting for services to be ready...
timeout /t 10 /nobreak >nul

echo.
echo Checking service status...
docker-compose ps

echo.
echo Deployment complete!
echo.
echo Access your application:
echo   Frontend:  http://localhost
echo   Backend:   http://localhost:8000
echo   API Docs:  http://localhost:8000/docs
echo.
echo View logs:
echo   docker-compose logs -f
echo.
echo Stop services:
echo   docker-compose down
echo.
pause
