-- Tamil Nadu Election System - Supabase Database Setup
-- Copy and run this entire script in Supabase SQL Editor

-- 1. Users Table
CREATE TABLE IF NOT EXISTS public.users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  voter_id VARCHAR(50) UNIQUE NOT NULL,
  role VARCHAR(20) DEFAULT 'voter',
  created_at TIMESTAMP DEFAULT NOW()
);

-- 2. Parties Table
CREATE TABLE IF NOT EXISTS public.parties (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  symbol VARCHAR(10) NOT NULL,
  description TEXT,
  manifesto TEXT,
  image_url TEXT,
  votes INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW()
);

-- 3. Votes Table
CREATE TABLE IF NOT EXISTS public.votes (
  id SERIAL PRIMARY KEY,
  user_id VARCHAR(50) NOT NULL,
  party_name VARCHAR(255) NOT NULL,
  booth_id VARCHAR(50) DEFAULT 'ONLINE',
  tx_hash VARCHAR(255),
  timestamp TIMESTAMP DEFAULT NOW()
);

-- 4. Settings Table
CREATE TABLE IF NOT EXISTS public.settings (
  id INTEGER PRIMARY KEY DEFAULT 1,
  start_time TIMESTAMP,
  end_time TIMESTAMP,
  is_active BOOLEAN DEFAULT true,
  registration_open BOOLEAN DEFAULT true,
  min_voting_age INTEGER DEFAULT 18,
  updated_at TIMESTAMP DEFAULT NOW(),
  CONSTRAINT single_row CHECK (id = 1)
);

-- Insert default admin user
INSERT INTO public.users (username, password, voter_id, role) 
VALUES ('admin', 'admin123', 'ADMIN001', 'admin')
ON CONFLICT (username) DO NOTHING;

-- Insert default parties
INSERT INTO public.parties (name, symbol, description, manifesto, image_url, votes) VALUES
('Dravida Munnetra Kazhagam (DMK)', '☀️', 
 'Dravidian model of governance focused on Social Justice, Equality, and State Autonomy.',
 '1. State Autonomy
2. Social Justice & Equality
3. Women''s Rights & Empowerment
4. Education & Health for All
5. Economic Development & Industrial Growth',
 'https://upload.wikimedia.org/wikipedia/commons/e/ee/Flag_DMK.svg', 0),

('All India Anna Dravida Munnetra Kazhagam (AIADMK)', '🍃',
 'Working for the welfare of the poor and downtrodden.',
 '1. Welfare Schemes for Women
2. Free Education & Laptops
3. Protecting State Rights
4. Infrastructure Development
5. Farmer Welfare',
 'https://upload.wikimedia.org/wikipedia/commons/1/1d/AIADMK_Flag.svg', 0),

('Tamizhaga Vettri Kazhagam (TVK)', '🐘',
 'Working for the welfare of the people of Tamil Nadu',
 '1. Victory for Tamil Nadu
2. Welfare for All',
 'https://upload.wikimedia.org/wikipedia/en/2/29/Tamilaga_Vettri_Kazhagam_Flag.svg', 0)
ON CONFLICT (name) DO NOTHING;

-- Insert default settings
INSERT INTO public.settings (id, start_time, end_time, is_active, registration_open, min_voting_age)
VALUES (1, NOW(), NOW() + INTERVAL '24 hours', true, true, 18)
ON CONFLICT (id) DO NOTHING;

-- Create indexes for performance
CREATE INDEX IF NOT EXISTS idx_votes_user_id ON public.votes(user_id);
CREATE INDEX IF NOT EXISTS idx_votes_party_name ON public.votes(party_name);
CREATE INDEX IF NOT EXISTS idx_users_voter_id ON public.users(voter_id);

-- Enable Row Level Security (RLS)
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.parties ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.votes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.settings ENABLE ROW LEVEL SECURITY;

-- Allow public access (backend handles authentication)
CREATE POLICY "Allow all access" ON public.users FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all access" ON public.parties FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all access" ON public.votes FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all access" ON public.settings FOR ALL USING (true) WITH CHECK (true);
