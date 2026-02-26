# Deployment Guide - AI Infrastructure Monitoring System

This guide covers multiple deployment options for your full-stack application.

## Table of Contents
1. [Docker Deployment (Recommended)](#docker-deployment)
2. [Vercel Deployment (Frontend + Serverless Backend)](#vercel-deployment)
3. [Railway Deployment](#railway-deployment)
4. [Manual VPS Deployment](#manual-vps-deployment)

---

## Docker Deployment (Recommended)

### Prerequisites
- Docker and Docker Compose installed
- OpenAI API key

### Steps

1. **Set Environment Variables**
   ```bash
   # Create .env file in root directory
   echo "OPENAI_API_KEY=your_openai_api_key_here" > .env
   ```

2. **Build and Run**
   ```bash
   # Build all services
   docker-compose build

   # Start all services
   docker-compose up -d

   # View logs
   docker-compose logs -f
   ```

3. **Access Application**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:8000
   - API Docs: http://localhost:8000/docs

4. **Stop Services**
   ```bash
   docker-compose down
   ```

5. **Stop and Remove Volumes**
   ```bash
   docker-compose down -v
   ```

---

## Vercel Deployment

### Prerequisites
- Vercel account
- Vercel CLI installed: `npm i -g vercel`

### Steps

1. **Prepare Frontend Build**
   ```bash
   cd frontend
   npm install
   npm run build
   ```

2. **Update API URL**
   Create `frontend/.env.production`:
   ```env
   VITE_API_URL=https://your-backend-url.vercel.app
   ```

3. **Deploy**
   ```bash
   # From root directory
   vercel --prod
   ```

4. **Set Environment Variables in Vercel Dashboard**
   - Go to your project settings
   - Add: `OPENAI_API_KEY`
   - Add: `DATABASE_URL` (use Vercel Postgres or external DB)

### Note
- Vercel has limitations for WebSocket and Celery workers
- Consider using Vercel for frontend + separate backend hosting

---

## Railway Deployment

### Prerequisites
- Railway account
- Railway CLI: `npm i -g @railway/cli`

### Steps

1. **Login to Railway**
   ```bash
   railway login
   ```

2. **Initialize Project**
   ```bash
   railway init
   ```

3. **Add Services**
   ```bash
   # Add PostgreSQL
   railway add --database postgres

   # Add Redis
   railway add --database redis
   ```

4. **Deploy Backend**
   ```bash
   cd backend
   railway up
   ```

5. **Deploy Frontend**
   ```bash
   cd frontend
   railway up
   ```

6. **Set Environment Variables**
   ```bash
   railway variables set OPENAI_API_KEY=your_key_here
   railway variables set DATABASE_URL=${{Postgres.DATABASE_URL}}
   railway variables set CELERY_BROKER_URL=${{Redis.REDIS_URL}}
   ```

---

## Manual VPS Deployment (Ubuntu/Debian)

### Prerequisites
- VPS with Ubuntu 20.04+ or Debian 11+
- Domain name (optional)
- SSH access

### Steps

1. **Update System**
   ```bash
   sudo apt update && sudo apt upgrade -y
   ```

2. **Install Dependencies**
   ```bash
   # Install Python, Node.js, PostgreSQL, Redis
   sudo apt install -y python3.11 python3-pip nodejs npm postgresql redis-server nginx

   # Install PM2 for process management
   sudo npm install -g pm2
   ```

3. **Setup PostgreSQL**
   ```bash
   sudo -u postgres psql
   CREATE DATABASE complaints_db;
   CREATE USER postgres WITH PASSWORD 'your_password';
   GRANT ALL PRIVILEGES ON DATABASE complaints_db TO postgres;
   \q
   ```

4. **Clone and Setup Backend**
   ```bash
   cd /var/www
   git clone your-repo-url infrastructure-app
   cd infrastructure-app/backend

   # Create virtual environment
   python3 -m venv venv
   source venv/bin/activate

   # Install dependencies
   pip install -r requirements.txt

   # Create .env file
   nano .env
   # Add:
   # DATABASE_URL=postgresql://postgres:your_password@localhost:5432/complaints_db
   # OPENAI_API_KEY=your_key_here
   ```

5. **Setup Frontend**
   ```bash
   cd /var/www/infrastructure-app/frontend
   npm install
   npm run build
   ```

6. **Configure PM2**
   ```bash
   # Start backend
   cd /var/www/infrastructure-app/backend
   pm2 start "uvicorn app.main:app --host 0.0.0.0 --port 8000" --name backend

   # Start Celery worker
   pm2 start "celery -A app.celery_app worker --loglevel=info" --name worker

   # Save PM2 configuration
   pm2 save
   pm2 startup
   ```

7. **Configure Nginx**
   ```bash
   sudo nano /etc/nginx/sites-available/infrastructure-app
   ```

   Add:
   ```nginx
   server {
       listen 80;
       server_name your-domain.com;

       # Frontend
       location / {
           root /var/www/infrastructure-app/frontend/dist;
           try_files $uri $uri/ /index.html;
       }

       # Backend API
       location /api {
           proxy_pass http://localhost:8000;
           proxy_http_version 1.1;
           proxy_set_header Upgrade $http_upgrade;
           proxy_set_header Connection 'upgrade';
           proxy_set_header Host $host;
           proxy_cache_bypass $http_upgrade;
       }

       # WebSocket
       location /ws {
           proxy_pass http://localhost:8000;
           proxy_http_version 1.1;
           proxy_set_header Upgrade $http_upgrade;
           proxy_set_header Connection "upgrade";
       }
   }
   ```

   Enable site:
   ```bash
   sudo ln -s /etc/nginx/sites-available/infrastructure-app /etc/nginx/sites-enabled/
   sudo nginx -t
   sudo systemctl restart nginx
   ```

8. **Setup SSL (Optional but Recommended)**
   ```bash
   sudo apt install certbot python3-certbot-nginx
   sudo certbot --nginx -d your-domain.com
   ```

---

## Environment Variables Reference

### Backend (.env)
```env
DATABASE_URL=postgresql://user:password@host:5432/dbname
OPENAI_API_KEY=sk-...
CELERY_BROKER_URL=redis://localhost:6379/0
CELERY_RESULT_BACKEND=redis://localhost:6379/0
```

### Frontend (.env.production)
```env
VITE_API_URL=https://your-backend-url.com
```

---

## Post-Deployment Checklist

- [ ] Database migrations run successfully
- [ ] All environment variables set correctly
- [ ] Backend API accessible and responding
- [ ] Frontend loads and connects to backend
- [ ] WebSocket connections working
- [ ] Celery worker processing tasks
- [ ] SSL certificate installed (production)
- [ ] Monitoring and logging configured
- [ ] Backup strategy implemented

---

## Troubleshooting

### Backend not starting
```bash
# Check logs
docker-compose logs backend
# or
pm2 logs backend
```

### Database connection issues
```bash
# Test connection
psql -h localhost -U postgres -d complaints_db
```

### Frontend not loading
```bash
# Rebuild frontend
cd frontend
npm run build
```

### Celery worker not processing
```bash
# Check Redis connection
redis-cli ping
# Should return PONG
```

---

## Monitoring

### Docker
```bash
# View resource usage
docker stats

# View logs
docker-compose logs -f [service_name]
```

### PM2
```bash
# Monitor processes
pm2 monit

# View logs
pm2 logs

# Restart service
pm2 restart [app_name]
```

---

## Scaling Considerations

1. **Database**: Use managed PostgreSQL (AWS RDS, DigitalOcean Managed DB)
2. **Redis**: Use managed Redis (Redis Cloud, AWS ElastiCache)
3. **Backend**: Deploy multiple instances behind load balancer
4. **Frontend**: Use CDN (Cloudflare, AWS CloudFront)
5. **Worker**: Scale Celery workers horizontally

---

## Support

For issues or questions:
- Check logs first
- Review environment variables
- Ensure all services are running
- Check network connectivity between services
