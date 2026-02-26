# Quick Start Guide

## Choose Your Deployment Method

### 1. Docker (Easiest - Recommended)

**Requirements:** Docker & Docker Compose installed

```bash
# 1. Set your OpenAI API key
echo "OPENAI_API_KEY=sk-your-key-here" > .env

# 2. Run deployment script
chmod +x deploy-docker.sh
./deploy-docker.sh

# 3. Access your app
# Frontend: http://localhost
# Backend: http://localhost:8000
# API Docs: http://localhost:8000/docs
```

**Stop the application:**
```bash
docker-compose down
```

---

### 2. Vercel (Frontend Only)

**Requirements:** Vercel account, Node.js installed

```bash
# 1. Install Vercel CLI
npm install -g vercel

# 2. Run deployment script
chmod +x deploy-vercel.sh
./deploy-vercel.sh

# 3. Follow prompts and set environment variables in Vercel dashboard
```

**Note:** You'll need to deploy the backend separately (Railway, VPS, etc.)

---

### 3. Railway (Full Stack)

**Requirements:** Railway account, Node.js installed

```bash
# 1. Install Railway CLI
npm install -g @railway/cli

# 2. Run deployment script
chmod +x deploy-railway.sh
./deploy-railway.sh

# 3. Follow prompts to complete deployment
```

---

### 4. Local Development

**Requirements:** Python 3.11+, Node.js 18+, PostgreSQL, Redis

**Backend:**
```bash
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt

# Create .env file
echo "DATABASE_URL=sqlite:///./complaints.db" > .env
echo "OPENAI_API_KEY=sk-your-key-here" >> .env

# Run backend
uvicorn app.main:app --reload
```

**Frontend:**
```bash
cd frontend
npm install
npm run dev
```

**Access:**
- Frontend: http://localhost:5173
- Backend: http://localhost:8000

---

## Environment Variables

### Required
- `OPENAI_API_KEY` - Your OpenAI API key

### Optional
- `DATABASE_URL` - Database connection string (defaults to SQLite)
- `CELERY_BROKER_URL` - Redis URL for Celery (optional)
- `CELERY_RESULT_BACKEND` - Redis URL for results (optional)

---

## Features

✅ Real-time infrastructure monitoring dashboard
✅ AI-powered incident analysis and predictions
✅ Voice assistant (Jarvis) with 5+ minute conversations
✅ Resource allocation optimizer
✅ Weather impact analysis
✅ Maintenance timeline management
✅ Interactive map with incident markers
✅ Analytics and reporting

---

## Troubleshooting

### Docker Issues
```bash
# View logs
docker-compose logs -f

# Restart services
docker-compose restart

# Rebuild
docker-compose build --no-cache
```

### Port Already in Use
```bash
# Change ports in docker-compose.yml
# Frontend: Change "80:80" to "8080:80"
# Backend: Change "8000:8000" to "8001:8000"
```

### Database Connection Failed
```bash
# Wait for database to be ready
docker-compose up -d db
sleep 10
docker-compose up -d backend
```

---

## Next Steps

1. ✅ Deploy the application
2. 📝 Update OpenAI API key
3. 🎨 Customize branding (optional)
4. 🔒 Set up SSL certificate (production)
5. 📊 Configure monitoring and logging
6. 🔄 Set up automated backups

---

## Support

For detailed deployment instructions, see [DEPLOYMENT.md](DEPLOYMENT.md)

For issues:
1. Check logs: `docker-compose logs -f`
2. Verify environment variables
3. Ensure all services are running
4. Check network connectivity
