# Installation Instructions

## Quick Fix for "No module named cv2" Error

### Option 1: Run Fix Script (Fastest)
```cmd
fix-cv2-error.bat
```

### Option 2: Manual Installation
Open Command Prompt in project root:
```cmd
cd C:\Users\HP\online-election-system
pip install opencv-python
pip install numpy
pip install mediapipe
pip install fastapi
pip install uvicorn
pip install python-multipart
pip install supabase
pip install python-dotenv
```

### Option 3: Complete Installation
```cmd
install-all-dependencies.bat
```

## Step-by-Step Installation

### 1. Install Python (if not installed)
- Download: https://www.python.org/downloads/
- Version: Python 3.8 or higher
- ✅ Check "Add Python to PATH" during installation

### 2. Install Node.js (if not installed)
- Download: https://nodejs.org/
- Version: Node.js 16 or higher
- Use default settings

### 3. Install Backend Dependencies
Open Command Prompt:
```cmd
cd C:\Users\HP\online-election-system\backend
pip install -r requirements.txt
```

If errors occur:
```cmd
pip install --upgrade pip
pip install -r requirements.txt --no-cache-dir
```

### 4. Install Frontend Dependencies
```cmd
cd C:\Users\HP\online-election-system
npm install
```

### 5. Setup Supabase
- Follow: SUPABASE_QUICK_START.txt
- Update backend\.env with credentials

### 6. Start System
```cmd
start-system.bat
```

## Troubleshooting

### "pip is not recognized"
```cmd
python -m pip install opencv-python
```

### "python is not recognized"
- Reinstall Python with "Add to PATH" checked
- Or add manually: C:\Python3X\ to PATH

### TensorFlow/DeepFace errors
```cmd
pip install tensorflow==2.15.0
pip install tf-keras==2.15.0
pip install deepface
```

### Face recognition errors
```cmd
pip install cmake
pip install dlib
pip install face-recognition
```

### All else fails
```cmd
pip uninstall -r backend\requirements.txt -y
pip cache purge
pip install -r backend\requirements.txt
```

## Verify Installation

Test backend:
```cmd
cd backend
python -c "import cv2, mediapipe, fastapi; print('All modules OK')"
```

Test app:
```cmd
python app.py
```

Should see: "Election System Backend Server Running on: http://127.0.0.1:5000"
