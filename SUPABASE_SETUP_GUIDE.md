# Supabase Setup Guide

## Step 1: Create Supabase Account
1. Go to https://supabase.com
2. Click "Start your project"
3. Sign up with GitHub/Google/Email

## Step 2: Create New Project
1. Click "New Project"
2. Enter:
   - **Name**: `tamil-nadu-election`
   - **Database Password**: (Save this!)
   - **Region**: Choose closest to you
3. Click "Create new project"
4. Wait 2-3 minutes for setup

## Step 3: Get API Credentials
1. Go to **Settings** (gear icon) → **API**
2. Copy these values:
   - **Project URL** → This is your `SUPABASE_URL`
   - **anon public** key → This is your `SUPABASE_KEY`

## Step 4: Update .env File
Edit `backend\.env`:
```env
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_KEY=your-anon-public-key-here
```

## Step 5: Create Database Tables
1. Go to **SQL Editor** (left sidebar)
2. Click "New query"
3. Copy entire content from `supabase-setup.sql`
4. Paste into SQL Editor
5. Click "Run" (or press Ctrl+Enter)
6. You should see: "Success. No rows returned"

## Step 6: Verify Tables Created
1. Go to **Table Editor** (left sidebar)
2. You should see 4 tables:
   - ✅ users
   - ✅ parties
   - ✅ votes
   - ✅ settings

## Step 7: Check Default Data
Click on each table to verify:

### users table:
- Should have 1 row: admin user

### parties table:
- Should have 3 rows: DMK, AIADMK, TVK

### settings table:
- Should have 1 row: election settings

### votes table:
- Should be empty (0 rows)

## Step 8: Configure Row Level Security (Optional)
For production, enable RLS:

1. Go to **Authentication** → **Policies**
2. For each table, click "Enable RLS"
3. Add policies:

```sql
-- Allow public read access
CREATE POLICY "Public read access" ON users FOR SELECT USING (true);
CREATE POLICY "Public read access" ON parties FOR SELECT USING (true);
CREATE POLICY "Public read access" ON votes FOR SELECT USING (true);
CREATE POLICY "Public read access" ON settings FOR SELECT USING (true);

-- Allow public insert for votes
CREATE POLICY "Public insert votes" ON votes FOR INSERT WITH CHECK (true);
```

## Step 9: Test Connection
1. Start your backend: `cd backend && python app.py`
2. Open browser: http://localhost:5000/api/get-db
3. You should see JSON with users, parties, votes, settings

## Troubleshooting

### Error: "relation does not exist"
- Run the SQL script again in SQL Editor

### Error: "Invalid API key"
- Check SUPABASE_KEY in backend\.env
- Make sure you copied the "anon public" key, not "service_role"

### Error: "Failed to fetch"
- Check SUPABASE_URL is correct
- Check internet connection
- Verify project is not paused (free tier pauses after 1 week inactivity)

### Empty response from /api/get-db
- Check if tables have data in Table Editor
- Run SQL script again to insert default data

## Quick Test Commands

### Test in Python:
```python
from supabase import create_client
url = "your-url"
key = "your-key"
supabase = create_client(url, key)
print(supabase.table("users").select("*").execute())
```

### Test in Browser Console:
```javascript
fetch('http://localhost:5000/api/get-db')
  .then(r => r.json())
  .then(console.log)
```

## Free Tier Limits
- 500 MB database
- 1 GB file storage
- 2 GB bandwidth/month
- Pauses after 1 week inactivity

**Sufficient for testing and small elections!**
