# Live Deployment Guide

## Option 1: Vercel (Frontend) + Render (Backend)

### Deploy Frontend to Vercel
1. Go to https://vercel.com
2. Import GitHub repository: `Bhalaharini/electoral-system`
3. Build settings:
   - Framework: Vite
   - Build Command: `npm run build`
   - Output Directory: `dist`
4. Deploy

### Deploy Backend to Render
1. Go to https://render.com
2. New → Web Service
3. Connect GitHub repo
4. Settings:
   - Root Directory: `backend`
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `uvicorn app:app --host 0.0.0.0 --port $PORT`
5. Environment Variables:
   - `SUPABASE_URL`: your_url
   - `SUPABASE_KEY`: your_key
6. Deploy

### Update Frontend API URL
After backend deploys, update `src/hooks/useElection.ts`:
```typescript
const API_URL = 'https://your-backend.onrender.com';
```

---

## Option 2: Railway (Full Stack)

### Deploy Backend
1. Go to https://railway.app
2. New Project → Deploy from GitHub
3. Select `electoral-system` repo
4. Root Directory: `backend`
5. Add environment variables
6. Deploy

### Deploy Frontend
1. New Service in same project
2. Root Directory: `/`
3. Build Command: `npm run build`
4. Start Command: `npm run preview`
5. Deploy

---

## Option 3: Netlify (Frontend) + PythonAnywhere (Backend)

### Deploy Frontend to Netlify
1. Go to https://netlify.com
2. Import from GitHub
3. Build settings:
   - Build command: `npm run build`
   - Publish directory: `dist`
4. Deploy

### Deploy Backend to PythonAnywhere
1. Go to https://pythonanywhere.com
2. Upload backend files
3. Create virtual environment
4. Install requirements
5. Configure WSGI

---

## Environment Variables Required

### Backend (.env)
```env
SUPABASE_URL=https://xxxxx.supabase.co
SUPABASE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### Frontend (Update in code)
```typescript
const API_URL = 'https://your-backend-url.com';
```

---

## Post-Deployment Checklist
- [ ] Backend is accessible
- [ ] Frontend connects to backend
- [ ] Supabase tables created
- [ ] Admin login works
- [ ] Camera permissions work
- [ ] Vote submission works
- [ ] SSL/HTTPS enabled

---

## Free Hosting Limits
- **Vercel:** Unlimited bandwidth, 100GB/month
- **Render:** 750 hours/month free
- **Railway:** $5 free credit/month
- **Netlify:** 100GB bandwidth/month
- **Supabase:** 500MB database, 2GB bandwidth

---

## Troubleshooting

### CORS Errors
Add your frontend URL to backend CORS:
```python
app.add_middleware(
    CORSMiddleware,
    allow_origins=["https://your-frontend.vercel.app"],
    ...
)
```

### Camera Not Working
- Ensure HTTPS is enabled
- Check browser permissions
- Use Chrome/Edge

### Database Connection Failed
- Verify Supabase credentials
- Check if project is paused
- Ensure RLS policies are set
