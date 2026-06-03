@echo off
REM Image-to-STEP Project Start Script (Windows)
REM This script starts both backend and frontend servers

echo.
echo 🚀 Starting Image-to-STEP Application...
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python not found. Please install Python 3.9 or higher.
    exit /b 1
)

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js not found. Please install Node.js 16 or higher.
    exit /b 1
)

REM Start backend
echo.
echo 📦 Starting Backend (FastAPI)...
cd backend

if not exist "venv" (
    echo Creating virtual environment...
    python -m venv venv
)

call venv\Scripts\activate.bat
pip install -q -r requirements.txt

start cmd /k python app.py
echo ✓ Backend started
echo   API: http://localhost:8000
echo.

REM Wait for backend to start
timeout /t 3 /nobreak >nul

REM Start frontend
cd ..\frontend
echo.
echo 🎨 Starting Frontend (React)...

if not exist "node_modules" (
    echo Installing Node packages...
    npm install -q
)

start cmd /k npm start
echo ✓ Frontend started
echo   UI: http://localhost:3000
echo.

echo ========================================
echo ✅ Application is running!
echo ========================================
echo.
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:8000
echo API Docs: http://localhost:8000/docs
echo.
echo Close these windows to stop the services
echo.

pause
