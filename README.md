# 🎬 AutoReel — AI Video Highlight Generator
### B.Tech Final Year Project

AutoReel automatically turns your personal photo and video library into short-form social media reels, powered by Gemini AI, CLIP, DeepFace, and FFmpeg.

---

## 📁 Project Structure

```
autoreel/
├── backend/          # FastAPI Python backend
├── frontend/         # React + Vite frontend
└── docs/             # Documentation
```

---

## 🚀 Quick Start

### Prerequisites
- Python 3.10+
- Node.js 18+
- FFmpeg installed and on PATH ([download](https://ffmpeg.org/download.html))

### 1. Backend Setup

```bash
cd backend

# Create virtual environment
python -m venv venv
venv\Scripts\activate        # Windows
# source venv/bin/activate   # macOS/Linux

# Install dependencies
pip install -r requirements.txt

# Configure API keys
copy .env.example .env
# Edit .env and add your GEMINI_API_KEY and YOUTUBE_API_KEY

# Run the server
uvicorn main:app --reload --port 8000
```

Backend API runs at: http://localhost:8000
Swagger docs at:    http://localhost:8000/docs

### 2. Frontend Setup

```bash
cd frontend
npm install
npm run dev
```

Frontend runs at: http://localhost:5173

---

## 🔑 API Keys Needed

| Key | Where to get |
|-----|-------------|
| `GEMINI_API_KEY` | https://aistudio.google.com/app/apikey |
| `YOUTUBE_API_KEY` | https://console.cloud.google.com → YouTube Data API v3 |

---

## 🛠️ Tech Stack

| Layer | Tech |
|-------|------|
| Backend | FastAPI, Python |
| AI / Vision | Gemini API, OpenCLIP, DeepFace, YOLOv8 |
| Video | MoviePy, FFmpeg, PySceneDetect |
| Audio | librosa |
| Frontend | React, Vite, Tailwind CSS |

---

## 📖 API Documentation

Visit http://localhost:8000/docs for interactive Swagger UI.

### Key Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/api/upload/` | Upload photos & videos |
| `POST` | `/api/analyze/{session_id}` | Run AI analysis |
| `GET`  | `/api/trends/auto` | Fetch YouTube trends |
| `POST` | `/api/trends/manual` | Set manual theme |
| `POST` | `/api/compose/` | Generate the reel |

---

## 👨‍💻 Author

B.Tech Final Year Project — Computer Science & Engineering
