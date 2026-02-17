# Tamil Nadu Online Election System

A secure, biometric-verified online voting system with real-time results.

## 🚀 Features
- ✅ Face Recognition & Liveness Detection
- ✅ EPIC Number Verification
- ✅ Real-time Vote Counting
- ✅ Admin Dashboard
- ✅ Secure Transaction Hashing
- ✅ Multi-language Support (Tamil/English)

## 📋 Prerequisites
- Python 3.8+
- Node.js 16+
- Supabase Account (free tier works)

## ⚡ Quick Start

### 1. Clone Repository
```bash
git clone https://github.com/Bhalaharini/electoral-system.git
cd electoral-system
```

### 2. Install Dependencies

**Backend:**
```bash
cd backend
pip install -r requirements.txt
```

**Frontend:**
```bash
npm install
```

### 3. Setup Database
1. Create Supabase project at https://supabase.com
2. Copy `backend/supabase_setup.sql` to Supabase SQL Editor
3. Run the SQL script
4. Get credentials from Settings → API

### 4. Configure Environment
Create `backend/.env`:
```env
SUPABASE_URL=your_supabase_url
SUPABASE_KEY=your_supabase_key
```

### 5. Run Application

**Terminal 1 - Backend:**
```bash
cd backend
python app.py
```

**Terminal 2 - Frontend:**
```bash
npm run dev
```

Access: http://localhost:5173

## 🔐 Default Credentials
- **Admin:** username: `admin`, password: `admin123`
- **Voter:** Use EPIC numbers from `public/voter_list_final.csv`

## 🌐 Deployment

### Vercel (Frontend)
```bash
npm run build
# Deploy dist/ folder to Vercel
```

### Railway/Render (Backend)
```bash
# Deploy backend/ folder
# Set environment variables in dashboard
```

## 📁 Project Structure
```
electoral-system/
├── backend/          # FastAPI backend
│   ├── app.py       # Main application
│   ├── requirements.txt
│   └── supabase_setup.sql
├── src/             # React frontend
├── public/          # Static assets
└── package.json
```

## 🛠️ Tech Stack
- **Frontend:** React, TypeScript, Vite, TailwindCSS
- **Backend:** FastAPI, Python
- **Database:** Supabase (PostgreSQL)
- **ML:** MediaPipe, OpenCV, YOLO

## 📝 License
MIT License

## 👥 Contributors
- Bhalaharini

## 🐛 Issues
Report issues at: https://github.com/Bhalaharini/electoral-system/issues
