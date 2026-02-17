# Deployment Configuration

## Backend (Render)
- URL: https://electoral-system-kmkl.onrender.com
- Status: ✅ Deployed

## Frontend (To Deploy)
- Platform: Vercel / Netlify
- Build Command: `npm run build`
- Output Directory: `dist`

## Environment Variables

### Backend (.env on Render)
```
SUPABASE_URL=your_supabase_url
SUPABASE_KEY=your_supabase_key
PORT=10000
```

### Frontend (Updated in code)
- API URL: https://electoral-system-kmkl.onrender.com
- Already configured in `src/hooks/useElection.ts`

## Next Steps

1. **Test Backend:**
   ```
   https://electoral-system-kmkl.onrender.com/api/get-db
   ```

2. **Build Frontend:**
   ```bash
   npm run build
   ```

3. **Deploy Frontend to Vercel:**
   - Go to https://vercel.com
   - Import GitHub repo
   - Deploy automatically

4. **Or Deploy to Netlify:**
   - Go to https://netlify.com
   - Drag & drop `dist` folder

## Testing
- Backend API: https://electoral-system-kmkl.onrender.com/api/get-db
- Frontend: Will be available after deployment
