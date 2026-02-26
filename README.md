# AI Infrastructure Monitoring System

An intelligent, real-time infrastructure monitoring and management system powered by AI agents, featuring predictive analytics, voice control, and automated incident response.

## 🌟 Features

### Core Capabilities
- **Real-time Dashboard** - Live monitoring of infrastructure incidents and system status
- **AI-Powered Analysis** - Automated incident classification and risk assessment
- **Voice Assistant (Jarvis)** - Natural language interface with 5+ minute conversation capability
- **Predictive Analytics** - ML-based forecasting and trend analysis
- **Interactive Map** - Geospatial visualization of incidents and infrastructure

### New Features
- **Resource Optimizer** - AI-driven crew allocation and dispatch optimization
- **Weather Impact Analysis** - Real-time environmental risk assessment
- **Maintenance Timeline** - Visual scheduling and task management
- **WebSocket Integration** - Real-time updates and notifications
- **Advanced Analytics** - Comprehensive performance metrics and insights

## 🚀 Quick Start

### Option 1: Docker (Recommended)

```bash
# 1. Clone the repository
git clone <your-repo-url>
cd autonomous_infrastructure_ai_agent_v1_crewai-project

# 2. Set your OpenAI API key
echo "OPENAI_API_KEY=sk-your-key-here" > .env

# 3. Deploy with Docker
# On Linux/Mac:
chmod +x deploy-docker.sh
./deploy-docker.sh

# On Windows:
deploy-docker.bat

# 4. Access the application
# Frontend: http://localhost
# Backend: http://localhost:8000
# API Docs: http://localhost:8000/docs
```

### Option 2: Local Development

**Backend:**
```bash
cd backend
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

**Frontend:**
```bash
cd frontend
npm install
npm run dev
```

## 📚 Documentation

- [Quick Start Guide](QUICKSTART.md) - Get up and running in minutes
- [Deployment Guide](DEPLOYMENT.md) - Comprehensive deployment instructions
- [Architecture](ARCHITECTURE.md) - System design and architecture

## 🛠️ Technology Stack

### Frontend
- React 19 + Vite
- TailwindCSS + Framer Motion
- Leaflet Maps
- Recharts
- React Speech Recognition
- WebSocket (react-use-websocket)

### Backend
- FastAPI (Python)
- SQLAlchemy + PostgreSQL/SQLite
- Celery + Redis
- OpenAI API
- CrewAI for agent orchestration
- Scikit-learn for ML models

### Infrastructure
- Docker & Docker Compose
- Nginx
- PostgreSQL
- Redis

## 🎯 Use Cases

- Municipal infrastructure monitoring
- Smart city management
- Facility maintenance coordination
- Emergency response systems
- Asset management
- Predictive maintenance

## 📊 System Architecture

```
┌─────────────┐     ┌──────────────┐     ┌─────────────┐
│   Frontend  │────▶│   Backend    │────▶│  Database   │
│   (React)   │     │  (FastAPI)   │     │ (Postgres)  │
└─────────────┘     └──────────────┘     └─────────────┘
                           │
                           ▼
                    ┌──────────────┐
                    │    Redis     │
                    │   (Celery)   │
                    └──────────────┘
                           │
                           ▼
                    ┌──────────────┐
                    │  AI Workers  │
                    │   (Agents)   │
                    └──────────────┘
```

## 🔧 Configuration

### Environment Variables

**Backend (.env):**
```env
DATABASE_URL=postgresql://user:password@host:5432/dbname
OPENAI_API_KEY=sk-...
CELERY_BROKER_URL=redis://localhost:6379/0
CELERY_RESULT_BACKEND=redis://localhost:6379/0
```

**Frontend (.env.production):**
```env
VITE_API_URL=https://your-backend-url.com
```

## 🚢 Deployment Options

1. **Docker** - Single command deployment with all services
2. **Vercel** - Serverless deployment for frontend
3. **Railway** - Full-stack deployment with managed databases
4. **VPS** - Manual deployment on Ubuntu/Debian servers

See [DEPLOYMENT.md](DEPLOYMENT.md) for detailed instructions.

## 🎤 Voice Assistant Commands

Try these commands with Jarvis:
- "Hello Jarvis" - Activate assistant
- "System status" - Get system overview
- "What's the weather?" - Weather briefing
- "Show me resources" - Resource allocation
- "Open maintenance schedule" - View timeline
- "Report pothole at Main Street" - Log incident
- "How long have we been talking?" - Session duration

## 📈 Performance

- Real-time updates via WebSocket
- Sub-second API response times
- Handles 1000+ concurrent connections
- Optimized database queries
- Efficient caching strategies

## 🔒 Security

- Environment-based configuration
- SQL injection protection (SQLAlchemy ORM)
- CORS configuration
- Input validation and sanitization
- Secure WebSocket connections

## 🧪 Testing

```bash
# Backend tests
cd backend
pytest

# Frontend tests
cd frontend
npm test
```

## 📝 License

MIT License

## 🤝 Contributing

Contributions are welcome! Please read our contributing guidelines first.

## 📧 Support

For issues and questions:
- Check [DEPLOYMENT.md](DEPLOYMENT.md) for troubleshooting
- Review logs: `docker-compose logs -f`
- Open an issue on GitHub

## 🙏 Acknowledgments

- OpenAI for GPT models
- CrewAI for agent framework
- FastAPI community
- React ecosystem

---

Built with ❤️ for smarter infrastructure management
