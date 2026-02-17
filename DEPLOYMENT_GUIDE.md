# Online Election System - Deployment Guide

## System Requirements
- Windows 10/11
- Python 3.8+
- Node.js 16+
- 4GB RAM minimum
- 10GB free disk space

## Quick Start (Local Hosting)

### 1. Install Dependencies

#### Backend Setup
```bash
cd backend
pip install -r requirements.txt
```

#### Frontend Setup
```bash
npm install
```

### 2. Configure Environment
Edit `backend\.env` with your Supabase credentials or use local database.

### 3. Start the System

#### Option A: Using Startup Scripts (Recommended)
Double-click `start-system.bat` in the root directory.

#### Option B: Manual Start
**Terminal 1 - Backend:**
```bash
cd backend
python app.py
```

**Terminal 2 - Frontend:**
```bash
npm run dev
```

### 4. Access the Application
- Frontend: http://localhost:5173
- Backend API: http://localhost:5000

## Production Deployment

### Backend (FastAPI)
```bash
cd backend
uvicorn app:app --host 0.0.0.0 --port 5000 --workers 4
```

### Frontend (Build & Serve)
```bash
npm run build
npm run preview
```

## Network Access
To allow other devices on your network to access:
1. Find your local IP: `ipconfig` (look for IPv4 Address)
2. Update frontend API URL in `src/hooks/useElection.ts`
3. Access from other devices: `http://YOUR_IP:5173`

## Troubleshooting
- Port conflicts: Change ports in `backend/app.py` and `vite.config.ts`
- Firewall: Allow Python and Node.js through Windows Firewall
- Camera issues: Ensure browser has camera permissions
