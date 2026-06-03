# 🚀 Quick Start Guide

## What You Have

A fully structured image-to-STEP converter project with:
- ✅ FastAPI backend (Python)
- ✅ React frontend
- ✅ OpenCV image processing
- ✅ CadQuery CAD generation
- ✅ REST API with CORS
- ✅ Docker support

## 5-Minute Setup

### 1️⃣ Backend (Python)

**Windows:**
```bash
cd backend
python -m venv venv
venv\Scripts\activate.bat
pip install -r requirements.txt
python app.py
```

**macOS/Linux:**
```bash
cd backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python app.py
```

✅ Backend runs at `http://localhost:8000`

### 2️⃣ Frontend (Node.js)

**In a new terminal:**
```bash
cd frontend
npm install
npm start
```

✅ Frontend opens at `http://localhost:3000`

## ✨ Features

### Upload
- Drag-and-drop or file selection
- JPG/PNG support
- Real-time validation

### Process
- OpenCV circle detection
- Hole counting
- Dimension extraction
- JSON export

### Generate
- CadQuery 3D modeling
- Flange generation
- Bore and mounting holes
- STEP export

### Download
- Browser download
- STEP format (CAD compatible)

## 📁 Project Structure

```
image-to-step/
├── backend/                      # Python FastAPI
│   ├── app.py                   # Main API (5 endpoints)
│   ├── image_processor.py       # OpenCV processing
│   ├── cad_generator.py         # CadQuery models
│   ├── requirements.txt         # Dependencies
│   ├── test_api.py             # API tests
│   └── Dockerfile              # Container setup
│
├── frontend/                     # React app
│   ├── App.js                  # Main component
│   ├── App.css                 # Styling
│   ├── components/             # UI components
│   │   ├── UploadButton.js
│   │   ├── ProcessButton.js
│   │   ├── GenerateButton.js
│   │   ├── DownloadButton.js
│   │   └── StatusDisplay.js
│   ├── package.json            # Dependencies
│   └── Dockerfile              # Container setup
│
├── uploads/                     # Uploaded images
├── generated/                   # Generated STEP files
├── README.md                   # Full documentation
├── SETUP.md                    # Environment setup
├── ROADMAP.md                  # Future features
├── docker-compose.yml          # Docker setup
├── start.sh                    # Linux/macOS launcher
└── start.bat                   # Windows launcher
```

## 🔗 API Endpoints

| Method | Endpoint | Purpose |
|--------|----------|---------|
| GET | `/` | Health check |
| POST | `/upload` | Upload image |
| POST | `/process?filename=...` | Analyze image |
| POST | `/generate-step?filename=...` | Generate STEP |
| GET | `/download/{filename}` | Download file |
| GET | `/status/{filename}` | Check status |

## 📊 Workflow

```
1. Upload Image
        ↓
2. Analyze (OpenCV)
        ↓
3. Generate STEP (CadQuery)
        ↓
4. Download
```

## 🧪 Testing

```bash
# Test API endpoints
cd backend
python test_api.py

# The test suite checks:
# ✓ Health check
# ✓ Image upload
# ✓ Image processing
# ✓ STEP generation
# ✓ Status tracking
```

## 🐳 Docker (Optional)

```bash
# Build and run everything
docker-compose up

# Services will be available at:
# Frontend: http://localhost:3000
# Backend:  http://localhost:8000
```

## 🛠️ Common Issues

### "Port 8000 already in use"
```bash
# Windows: Find and kill the process
netstat -ano | findstr :8000
taskkill /PID <PID> /F

# macOS/Linux
lsof -i :8000
kill -9 <PID>
```

### "CadQuery install fails"
```bash
pip install --upgrade pip setuptools wheel
pip install cadquery
```

### "Connection refused"
- Ensure backend is running (`python app.py`)
- Check port 8000 is accessible
- Check CORS is enabled (should be automatic)

## 📚 Next Steps

1. **Try it out** - Upload a mechanical part image
2. **Refine detection** - Adjust OpenCV parameters in `image_processor.py`
3. **Add features** - Customize CAD generation in `cad_generator.py`
4. **Deploy** - Use Docker for production
5. **Expand** - Add YOLO detection (Stage 5)

## 🎯 Build Order Followed

✅ 1. Python setup  
✅ 2. CadQuery  
✅ 3. STEP Export  
✅ 4. OpenCV  
✅ 5. FastAPI  
✅ 6. React  
⏳ 7. YOLO (Next)  
⏳ 8. Three.js Viewer (Future)  

## 📖 Documentation

- [README.md](README.md) - Full project documentation
- [SETUP.md](SETUP.md) - Detailed environment setup
- [ROADMAP.md](ROADMAP.md) - Feature roadmap
- [Backend API docs](http://localhost:8000/docs) - Interactive Swagger UI

## 🚀 Ready to Deploy?

1. Test locally with `python test_api.py`
2. Build with Docker: `docker-compose build`
3. Run with: `docker-compose up`
4. Access at `http://localhost:3000`

## 💡 Tips

- Images work best with clear, well-lit mechanical parts
- Circular features (flanges, holes) are detected best
- Accuracy improves with consistent lighting
- Dimension calibration coming in Stage 3

---

**Need help?** See [SETUP.md](SETUP.md) or [README.md](README.md)
