# Local Deployment Guide (Windows - No Docker)

## Quick Start

### 1. Add Your OpenAI API Key

Edit the `.env` file in the root directory and replace:
```
OPENAI_API_KEY=sk-proj-your-actual-key-here
```

With your actual OpenAI API key.

### 2. Start the Application

Simply double-click:
```
start-local.bat
```

Or run from PowerShell:
```powershell
.\start-local.bat
```

This will:
- Create Python virtual environment
- Install all dependencies
- Start backend server on port 8000
- Start frontend server on port 5173
- Open your browser automatically

### 3. Access the Application

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs

### 4. Stop the Application

Double-click:
```
stop-local.bat
```

Or close the terminal windows manually.

## What Gets Installed

### Backend (Python)
- FastAPI - Web framework
- SQLAlchemy - Database ORM
- OpenAI - AI integration
- And other dependencies from requirements.txt

### Frontend (Node.js)
- React + Vite - UI framework
- TailwindCSS - Styling
- Leaflet - Maps
- And other dependencies from package.json

## Troubleshooting

### Port Already in Use

If you see "port already in use" error:

1. Run `stop-local.bat` to kill existing processes
2. Or manually change ports:
   - Backend: Edit `start-local.bat`, change `--port 8000` to `--port 8001`
   - Frontend: Edit `frontend/vite.config.js`, add `server: { port: 5174 }`

### Python Not Found

Make sure Python 3.11+ is installed and in your PATH:
```powershell
python --version
```

### Node.js Not Found

Make sure Node.js 18+ is installed:
```powershell
node --version
```

### Dependencies Installation Failed

Try installing manually:

**Backend:**
```powershell
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

**Frontend:**
```powershell
cd frontend
npm install
```

### Database Errors

The application uses SQLite by default (no setup needed). The database file will be created automatically at `backend/complaints.db`.

### OpenAI API Errors

Make sure your API key is valid and has credits:
1. Check `.env` file has correct key
2. Verify at https://platform.openai.com/api-keys
3. Check your usage at https://platform.openai.com/usage

## Manual Start (Alternative)

If the batch script doesn't work, start manually:

### Terminal 1 - Backend:
```powershell
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

### Terminal 2 - Frontend:
```powershell
cd frontend
npm install
npm run dev
```

## Features Available

✅ Real-time Dashboard
✅ Interactive Map
✅ Voice Assistant (Jarvis)
✅ Resource Optimizer
✅ Weather Impact Analysis
✅ Maintenance Timeline
✅ Analytics Dashboard
✅ Incident Management

## Next Steps

1. ✅ Start the application
2. 📝 Add your OpenAI API key
3. 🎤 Test voice assistant
4. 📊 Explore all features
5. 🚀 Deploy to production (see DEPLOYMENT.md)

## Need Docker Deployment?

If you want to use Docker later:

1. Install Docker Desktop for Windows
2. Run `deploy-docker.bat`
3. Access at http://localhost

See [DEPLOYMENT.md](DEPLOYMENT.md) for details.
