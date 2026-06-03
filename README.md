# Image-to-STEP Converter

Convert 2D images of mechanical parts to 3D CAD models (STEP format).

## 🎯 Project Overview

This project follows a 5-stage pipeline:

1. **Upload Image** - User uploads JPG/PNG image
2. **Analyze Image** - OpenCV detects circles, holes, edges
3. **Extract Dimensions** - Convert image features to CAD dimensions
4. **Generate STEP** - CadQuery creates 3D model
5. **Download** - User downloads the STEP file

## 📁 Project Structure

```
image-to-step/
├── backend/                 # FastAPI backend
│   ├── app.py              # Main API
│   ├── image_processor.py  # OpenCV image processing
│   ├── cad_generator.py    # CadQuery STEP generation
│   └── requirements.txt    # Python dependencies
├── frontend/               # React frontend
│   ├── App.js             # Main app component
│   ├── App.css            # Styling
│   ├── components/        # React components
│   ├── public/            # Static files
│   ├── index.js           # React entry point
│   └── package.json       # Node dependencies
├── uploads/               # Uploaded images (auto-created)
└── generated/             # Generated STEP files (auto-created)
```

## 🚀 Quick Start

### Prerequisites
- Python 3.9+
- Node.js 16+
- Git

### Backend Setup

```bash
cd backend
pip install -r requirements.txt
python app.py
```

The API will run at `http://localhost:8000`

API endpoints:
- `GET /` - Health check
- `POST /upload` - Upload image
- `POST /process?filename=...` - Analyze image
- `POST /generate-step?filename=...` - Generate STEP
- `GET /download/{filename}` - Download STEP file

### Frontend Setup

```bash
cd frontend
npm install
npm start
```

The app will open at `http://localhost:3000`

## 📊 Build Order (Recommended)

1. ✅ **Python Setup** - Install FastAPI, OpenCV, CadQuery
2. ✅ **CadQuery** - Generate STEP files
3. ✅ **STEP Export** - Export to STEP format
4. ✅ **OpenCV** - Image feature detection
5. ✅ **FastAPI** - REST API
6. ✅ **React** - Frontend UI
7. ⏳ **YOLO** - AI object detection (Stage 5)
8. ⏳ **Three.js Viewer** - 3D preview (Future)

## 🔧 Workflow

```
User Upload Image (Frontend)
        ↓
REST API (/upload)
        ↓
Image Processor (OpenCV)
        ↓
Detect circles, holes, edges
        ↓
Extract dimensions → dimensions.json
        ↓
REST API (/process)
        ↓
CAD Generator (CadQuery)
        ↓
Generate 3D model
        ↓
Export to STEP
        ↓
REST API (/generate-step)
        ↓
Download (REST API /download)
        ↓
User saves STEP file
```

## 📦 Dependencies

### Backend
- **FastAPI** - REST API framework
- **OpenCV** - Image processing
- **CadQuery** - 3D CAD generation
- **Uvicorn** - ASGI server

### Frontend
- **React** - UI framework
- **Axios** - HTTP client

## 🎨 Features Implemented (Stage 2)

✅ Image upload button  
✅ Image analysis (OpenCV)  
✅ Dimension detection (circles, holes)  
✅ STEP file generation (CadQuery)  
✅ Download functionality  
✅ Processing workflow  
✅ Status display  
✅ Error handling  
✅ Responsive UI  

## 🔮 Upcoming Features (Stages 3-5)

- YOLO-based feature detection
- Advanced edge detection
- Chamfer & groove detection
- Multi-view processing
- 3D preview (Three.js)
- PostgreSQL database
- Cloud storage integration

## 🛠️ API Reference

### Upload Endpoint
```bash
POST /upload
Content-Type: multipart/form-data

Form Data:
  file: <image_file>

Response:
{
  "status": "success",
  "filename": "part.jpg",
  "path": "/path/to/uploads/part.jpg"
}
```

### Process Endpoint
```bash
POST /process?filename=part.jpg

Response:
{
  "status": "success",
  "filename": "part.jpg",
  "dimensions": {
    "flange_od": 120,
    "hole_count": 4,
    "hole_diameter": 10
  }
}
```

### Generate STEP Endpoint
```bash
POST /generate-step?filename=part.jpg

Response:
{
  "status": "success",
  "step_file": "/path/to/generated/part_model.step",
  "filename": "part_model.step"
}
```

### Download Endpoint
```bash
GET /download/part_model.step

Returns: Binary STEP file
```

## 📝 Example Workflow

```python
# 1. Install dependencies
pip install fastapi uvicorn opencv-python cadquery

# 2. Start backend
cd backend
python app.py

# 3. In another terminal, start frontend
cd frontend
npm install
npm start

# 4. Upload an image via UI
# 5. Click "Analyze Image"
# 6. Click "Generate STEP"
# 7. Click "Download STEP"
```

## 🎓 Learning Resources

- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [OpenCV Tutorials](https://docs.opencv.org/)
- [CadQuery Guide](https://cadquery.readthedocs.io/)
- [React Documentation](https://react.dev/)
- [STEP File Format](https://en.wikipedia.org/wiki/ISO_10303)

## 📜 License

MIT

## 👥 Contributing

Contributions welcome! Please follow the build order recommendations.

## ❓ Troubleshooting

**CadQuery install fails:**
```bash
pip install --upgrade pip setuptools wheel
pip install cadquery
```

**Port 8000/3000 already in use:**
```bash
# Backend on different port
python app.py --port 8001

# Frontend on different port
PORT=3001 npm start
```

**CORS errors:**
Make sure both frontend and backend are running and frontend points to `http://localhost:8000`

## 🚀 Next Steps

1. Test with sample images
2. Improve OpenCV detection
3. Add YOLO integration (Stage 5)
4. Implement 3D viewer
5. Add database for results history
6. Deploy to production
