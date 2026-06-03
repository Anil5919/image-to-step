#!/bin/bash

# Image-to-STEP Project Start Script
# This script starts both backend and frontend servers

echo "🚀 Starting Image-to-STEP Application..."
echo ""

# Check if Python is installed
if ! command -v python &> /dev/null; then
    echo "❌ Python not found. Please install Python 3.9 or higher."
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install Node.js 16 or higher."
    exit 1
fi

# Start backend
echo "📦 Starting Backend (FastAPI)..."
cd backend
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python -m venv venv
fi

source venv/bin/activate
pip install -q -r requirements.txt

python app.py &
BACKEND_PID=$!
echo "✓ Backend started (PID: $BACKEND_PID)"
echo "  API: http://localhost:8000"
echo ""

# Wait for backend to start
sleep 3

# Start frontend
cd ../frontend
echo "🎨 Starting Frontend (React)..."
if [ ! -d "node_modules" ]; then
    echo "Installing Node packages..."
    npm install -q
fi

npm start &
FRONTEND_PID=$!
echo "✓ Frontend started (PID: $FRONTEND_PID)"
echo "  UI: http://localhost:3000"
echo ""

echo "========================================"
echo "✅ Application is running!"
echo "========================================"
echo ""
echo "Frontend: http://localhost:3000"
echo "Backend:  http://localhost:8000"
echo "API Docs: http://localhost:8000/docs"
echo ""
echo "Press Ctrl+C to stop all services"
echo ""

# Wait for services
wait $BACKEND_PID $FRONTEND_PID
