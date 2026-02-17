# Deployment Guide - No Blockchain Version

## Overview
This version uses cryptographic hashing instead of blockchain for vote verification.

## System Components
1. **Backend**: FastAPI (Python) - Face recognition + API
2. **Frontend**: React + TypeScript + Vite
3. **Database**: Supabase (PostgreSQL)
4. **Security**: SHA-256 transaction hashing

## Installation Steps

### 1. Prerequisites
- Python 3.8+ (Download: https://python.org)
- Node.js 16+ (Download: https://nodejs.org)
- Git (Optional)

### 2. Install Dependencies
Run `install-no-blockchain.bat`

### 3. Configure Database
Edit `backend\.env`:
```env
SUPABASE_URL=your_supabase_url
SUPABASE_KEY=your_supabase_key
```

### 4. Start System
- **Local**: `start-system.bat`
- **Network**: `start-network.bat`
- **Production**: `start-production.bat`

## Deployment Options

### Option 1: Local Development
```bash
# Terminal 1
cd backend
python app.py

# Terminal 2
npm run dev
```
Access: http://localhost:5173

### Option 2: Network Deployment
```bash
start-network.bat
```
Access from any device: http://YOUR_IP:5173

### Option 3: Production Build
```bash
npm run build
npm run preview
```
Access: http://localhost:4173

## Security Features
- Cryptographic random hash generation
- Biometric face verification
- EPIC number validation
- Session timeout (60 seconds)
- Secure vote storage in Supabase

## Transaction Hash System
Instead of blockchain, votes generate secure hashes:
```javascript
// 256-bit cryptographic random hash
const array = new Uint8Array(32);
crypto.getRandomValues(array);
const hash = '0x' + Array.from(array)
  .map(b => b.toString(16).padStart(2, '0'))
  .join('');
```

## Firewall Configuration
```powershell
# Run as Administrator
netsh advfirewall firewall add rule name="Election Backend" dir=in action=allow protocol=TCP localport=5000
netsh advfirewall firewall add rule name="Election Frontend" dir=in action=allow protocol=TCP localport=5173
```

## Troubleshooting

### Backend won't start
- Check Python installation: `python --version`
- Install dependencies: `cd backend && pip install -r requirements.txt`
- Check port 5000: `netstat -ano | findstr :5000`

### Frontend won't start
- Check Node.js: `node --version`
- Install dependencies: `npm install`
- Clear cache: `npm cache clean --force`

### Camera not working
- Allow browser camera permissions
- Use Chrome/Edge (recommended)
- Check if another app is using camera

### Database connection failed
- Verify Supabase credentials in `backend\.env`
- Check internet connection
- Ensure Supabase project is active

## Production Checklist
- [ ] Change admin password
- [ ] Update SECRET_KEY in .env
- [ ] Configure firewall rules
- [ ] Test on multiple devices
- [ ] Setup database backups
- [ ] Monitor logs in backend/logs/

## Support
For issues, run `health-check.bat` to diagnose problems.
