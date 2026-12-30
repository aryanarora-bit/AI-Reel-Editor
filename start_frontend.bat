@echo off
title AutoReel Frontend
echo ===================================================
echo Starting AutoReel Frontend (Vite on Port 5173)...
echo ===================================================
cd /d "%~dp0frontend"
npm run dev -- --host 0.0.0.0 --port 5173
pause
