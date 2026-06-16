@echo off
echo ===================================================
echo    STARTING WAREHOUSE DIGITAL TWIN SYSTEM...
echo ===================================================

echo 1. Starting Master Dispatcher...
start "Node.js Dispatcher" cmd /k "cd websocket-server && node server.js"

echo 2. Starting Python AI Engine...
start "Python AI" cmd /k "cd backend-engine && call .\venv\Scripts\activate && uvicorn main:app --reload"

echo 3. Starting React Dashboard...
start "React UI" cmd /k "cd frontend-dashboard && npm run dev"

echo ===================================================
echo All systems launching! Opening your browser in 5 seconds...
timeout /t 5 >nul
start http://localhost:5173/