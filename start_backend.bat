@echo off
title AutoReel Backend
echo ===================================================
echo Starting AutoReel Backend (FastAPI on Port 8000)...
echo ===================================================
cd /d "%~dp0backend"
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
pause
