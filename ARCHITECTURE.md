# 🤖 Autonomous Infrastructure AI Agent (Level 5)

This system is a **full-stack autonomous agent platform** designed for Smart City infrastructure management. It has evolved through 5 levels of maturity to become a production-grade "System of Systems".

---

## 🏗️ System Architecture

### 1. **Sensory Layer (IoT & Input)**
- **Voice Command Interface**: React Speech Recognition for natural language reporting ("Jarvis Mode").
- **IoT Ingestion API**: `POST /iot/data` endpoint for real-time sensor streams (vibration, camera streams).
- **Computer Vision**: OpenCV-based edge detection for automated pothole recognition from images.

### 2. **Intelligence Layer (The "Brain")**
- **Autonomous Agent**: A heuristic-driven logic engine (`agent.py`) that combines:
  - **LLM Analysis**: OpenAI/GPT parsing of unstructured text.
  - **Context Gathering**: Weather, Location, and History tools.
  - **Predictive ML**: Random Forest model (`pothole_model.pkl`) predicting failure probability.
- **Reinforcement Learning**: Q-Learning optimizer (`optimization.py`) for dispatching repair teams.

### 3. **Action Layer (The "Hands")**
- **Celery Workers**: Asynchronous task queue for non-blocking intelligence processing.
- **Redis Pub/Sub**: Real-time event bus for broadcasting system state.
- **Action Tools**: Notification triggers, SLA monitoring, and Emergency Alerts.

### 4. **Presentation Layer (The "Face")**
- **Real-Time Dashboard**: React + Vite + Tailwind CSS.
- **Live Maps**: Leaflet integration for geospatial visualization.
- **WebSocket Feeds**: Instant updates via `ws://localhost:8000/ws`.

---

## 🚀 Deployment Modes

### A. Developer Mode (Fast Iteration)
Use this for coding and testing features.
**Prerequisite**: Redis running on port 6379.

```bash
# Windows
run_system.bat
```

### B. Production Mode (Docker)
Use this for deployment. Orchestrates 5 containers (Frontend, Backend, Worker, DB, Redis).

```bash
docker-compose up --build
```

---

## 🧠 AI Capabilities

| Feature | implementation | Value |
|:---|:---|:---|
| **Prediction** | Random Forest Classifier | Predicts failures *before* they happen based on weather/traffic. |
| **Optimization** | Q-Learning Agent | Optimizes repair team routes to minimize travel time. |
| **Vision** | OpenCV | Detects anomalies in image feeds automatically. |
| **Voice** | Speech-to-Text | Hands-free field reporting. |

---

## 📂 Project Structure

```
/backend
  /app
    /services
       agent.py       # Main Logic
       prediction.py  # ML Model
       optimization.py # RL Agent
       iot_processor.py # Computer Vision
    /models           # DB Schemas
  /scripts            # ML Training
/frontend
  /src
    /components
       VoiceAssistant # Voice AI
       MapComponent   # Live Maps
    /pages            # Dashboard
```

_System V.5.0 - "Smart City Edition"_
