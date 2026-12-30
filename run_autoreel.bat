@echo off
title AutoReel Launcher
echo ===================================================
echo Launching AutoReel (Backend + Frontend)...
echo Network Host: 0.0.0.0 (Accessible from Phone)
echo ===================================================

start "AutoReel Backend" cmd /k "cd /d %~dp0backend && python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000"
timeout /t 3 /nobreak >nul

start "AutoReel Frontend" cmd /k "cd /d %~dp0frontend && npm run dev -- --host 0.0.0.0 --port 5173"
timeout /t 2 /nobreak >nul

echo Both servers started!
echo - PC:    http://localhost:5173
echo - Phone: http://192.168.1.13:5173
start http://localhost:5173
