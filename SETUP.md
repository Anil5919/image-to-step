# Environment Setup Guide

## Backend Environment

### Windows PowerShell

```powershell
# Create virtual environment
python -m venv venv

# Activate virtual environment
.\venv\Scripts\Activate.ps1

# Install dependencies
cd backend
pip install -r requirements.txt

# Run backend
python app.py
```

### macOS/Linux

```bash
# Create virtual environment
python3 -m venv venv

# Activate virtual environment
source venv/bin/activate

# Install dependencies
cd backend
pip install -r requirements.txt

# Run backend
python app.py
```

## Frontend Environment

### Install Node.js

Download from: https://nodejs.org/ (LTS version recommended)

### Setup

```bash
cd frontend

# Install dependencies
npm install

# Start development server
npm start

# Build for production
npm build
```

## Running Together

### Option 1: Two Terminals

**Terminal 1 - Backend:**
```bash
cd backend
python app.py
# Backend runs on http://localhost:8000
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm start
# Frontend opens on http://localhost:3000
```

### Option 2: Docker (Advanced)

Create `docker-compose.yml` in project root:

```yaml
version: '3.8'
services:
  backend:
    build: ./backend
    ports:
      - "8000:8000"
    volumes:
      - ./uploads:/app/uploads
      - ./generated:/app/generated

  frontend:
    build: ./frontend
    ports:
      - "3000:3000"
    depends_on:
      - backend
```

Run:
```bash
docker-compose up
```

## Troubleshooting

### Python Package Issues

```bash
# Clear pip cache
pip cache purge

# Upgrade pip
pip install --upgrade pip

# Install with verbose output
pip install -r requirements.txt -v
```

### Node Package Issues

```bash
# Clear npm cache
npm cache clean --force

# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install
```

### Port Conflicts

**Check what's using port 8000:**
```bash
# Windows
netstat -ano | findstr :8000

# macOS/Linux
lsof -i :8000
```

**Kill process (Windows):**
```bash
taskkill /PID <PID> /F
```

**Kill process (macOS/Linux):**
```bash
kill -9 <PID>
```

### CadQuery Installation Issues

```bash
# Update pip, setuptools, wheel first
pip install --upgrade pip setuptools wheel

# Install CadQuery
pip install cadquery

# If still fails, try conda
conda install -c conda-forge cadquery
```

## Verified Configurations

- Python 3.9, 3.10, 3.11
- Node.js 16, 18, 20
- Windows 10/11, macOS 11+, Ubuntu 20.04+
