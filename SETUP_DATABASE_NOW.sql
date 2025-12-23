-- =============================================
-- QUICK DATABASE SETUP - COPY THIS ENTIRE FILE
-- =============================================
-- This is a MINIMAL setup to get you started quickly
-- Run this FIRST, then run database_setup.sql for complete setup

-- Step 1: Create PASSES table
CREATE TABLE IF NOT EXISTS passes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  duration INTEGER NOT NULL DEFAULT 1,
  price NUMERIC(10, 2) NOT NULL DEFAULT 0,
  benefits TEXT[] DEFAULT '{}',
  accommodation_eligible BOOLEAN DEFAULT FALSE,
  recommended BOOLEAN DEFAULT FALSE,
  status TEXT DEFAULT 'active',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE passes ENABLE ROW LEVEL SECURITY;

-- Drop and recreate policy
DROP POLICY IF EXISTS "Anyone can view passes" ON passes;
CREATE POLICY "Anyone can view passes" ON passes
  FOR SELECT USING (true);

-- Insert test passes (₹1 for testing)
INSERT INTO passes (name, duration, price, benefits, accommodation_eligible, recommended, status) VALUES
('One-Day Pass', 1, 1, ARRAY['Access to all sessions', 'Lunch included', 'Conference kit', 'Networking session'], FALSE, FALSE, 'active'),
('Two-Day Pass', 2, 1, ARRAY['Access to all sessions', 'Lunch both days', 'Conference kit', 'Networking dinner', 'Workshop access'], FALSE, TRUE, 'active'),
('Three-Day Pass', 3, 1, ARRAY['Access to all sessions', 'All meals included', 'Premium conference kit', 'VIP networking events', 'Workshop access', 'Priority seating'], TRUE, FALSE, 'active')
ON CONFLICT DO NOTHING;

-- =============================================
-- DONE! Now refresh your website
-- =============================================

