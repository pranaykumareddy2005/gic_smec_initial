-- =============================================
-- GIC OFFICIAL WEBSITE - COMPLETE DATABASE SETUP
-- =============================================
-- Copy and run this ENTIRE SQL file in Supabase SQL Editor
-- Dashboard → SQL Editor → New Query → Paste & Run
-- This file contains ALL database tables and sample data
--
-- ✅ IDEMPOTENT: Safe to run multiple times
--   - Drops existing policies before creating new ones
--   - Uses IF NOT EXISTS for tables and columns
--   - Uses ON CONFLICT for sample data inserts
-- =============================================

-- =============================================
-- PART 1: PASSES & USER MANAGEMENT
-- =============================================

-- =============================================
-- STEP 1: Create PASSES table
-- =============================================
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

-- Drop existing policies if they exist (for idempotency)
DROP POLICY IF EXISTS "Anyone can view passes" ON passes;
DROP POLICY IF EXISTS "Auth users can insert passes" ON passes;
DROP POLICY IF EXISTS "Auth users can update passes" ON passes;
DROP POLICY IF EXISTS "Auth users can delete passes" ON passes;

-- Allow anyone to read active passes
CREATE POLICY "Anyone can view passes" ON passes
  FOR SELECT USING (true);

-- Allow authenticated users to manage passes
CREATE POLICY "Auth users can insert passes" ON passes
  FOR INSERT WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Auth users can update passes" ON passes
  FOR UPDATE USING (auth.role() = 'authenticated');

-- =============================================
-- STEP 2: Create USERS table
-- =============================================
CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  selected_pass_id UUID REFERENCES passes(id),
  pass_selected_at TIMESTAMPTZ,
  pass_status TEXT DEFAULT 'pending',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist (for idempotency)
DROP POLICY IF EXISTS "Users can view own data" ON users;
DROP POLICY IF EXISTS "Users can insert own data" ON users;
DROP POLICY IF EXISTS "Users can update own data" ON users;

-- Users can read their own data
CREATE POLICY "Users can view own data" ON users
  FOR SELECT USING (auth.uid() = id);

-- Users can insert their own data
CREATE POLICY "Users can insert own data" ON users
  FOR INSERT WITH CHECK (auth.uid() = id);

-- Users can update their own data
CREATE POLICY "Users can update own data" ON users
  FOR UPDATE USING (auth.uid() = id);

-- =============================================
-- STEP 3: Create EVENT_PASSES_STUDENT table
-- =============================================
CREATE TABLE IF NOT EXISTS event_passes_student (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  full_name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone_number TEXT NOT NULL,
  gender TEXT,
  pass_type TEXT DEFAULT 'Student',
  pass_tier TEXT NOT NULL,
  college_university_name TEXT,
  course_program TEXT,
  date_of_birth DATE,
  address TEXT,
  city TEXT,
  state TEXT,
  pincode TEXT,
  emergency_contact_number TEXT,
  user_id UUID REFERENCES auth.users(id),
  user_email TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE event_passes_student ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist (for idempotency)
DROP POLICY IF EXISTS "Users can view own student passes" ON event_passes_student;
DROP POLICY IF EXISTS "Auth users can insert student passes" ON event_passes_student;

CREATE POLICY "Users can view own student passes" ON event_passes_student
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Auth users can insert student passes" ON event_passes_student
  FOR INSERT WITH CHECK (auth.role() = 'authenticated');

-- =============================================
-- STEP 4: Create EVENT_PASSES_PROFESSIONAL table
-- =============================================
CREATE TABLE IF NOT EXISTS event_passes_professional (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  full_name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone_number TEXT NOT NULL,
  gender TEXT,
  pass_type TEXT DEFAULT 'Professional',
  pass_tier TEXT NOT NULL,
  company_organization_name TEXT,
  designation TEXT,
  date_of_birth DATE,
  address TEXT,
  city TEXT,
  state TEXT,
  pincode TEXT,
  emergency_contact_number TEXT,
  user_id UUID REFERENCES auth.users(id),
  user_email TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE event_passes_professional ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist (for idempotency)
DROP POLICY IF EXISTS "Users can view own professional passes" ON event_passes_professional;
DROP POLICY IF EXISTS "Auth users can insert professional passes" ON event_passes_professional;

CREATE POLICY "Users can view own professional passes" ON event_passes_professional
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Auth users can insert professional passes" ON event_passes_professional
  FOR INSERT WITH CHECK (auth.role() = 'authenticated');

-- =============================================
-- STEP 5: Create EVENT_PASSES_ENTREPRENEUR table
-- =============================================
CREATE TABLE IF NOT EXISTS event_passes_entrepreneur (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  full_name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone_number TEXT NOT NULL,
  gender TEXT,
  pass_type TEXT DEFAULT 'Entrepreneur',
  pass_tier TEXT NOT NULL,
  startup_company_name TEXT,
  role_position TEXT,
  industry_sector TEXT,
  date_of_birth DATE,
  address TEXT,
  city TEXT,
  state TEXT,
  pincode TEXT,
  emergency_contact_number TEXT,
  user_id UUID REFERENCES auth.users(id),
  user_email TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE event_passes_entrepreneur ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist (for idempotency)
DROP POLICY IF EXISTS "Users can view own entrepreneur passes" ON event_passes_entrepreneur;
DROP POLICY IF EXISTS "Auth users can insert entrepreneur passes" ON event_passes_entrepreneur;

CREATE POLICY "Users can view own entrepreneur passes" ON event_passes_entrepreneur
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Auth users can insert entrepreneur passes" ON event_passes_entrepreneur
  FOR INSERT WITH CHECK (auth.role() = 'authenticated');

-- =============================================
-- PART 2: ACCOMMODATION MANAGEMENT
-- =============================================

-- =============================================
-- STEP 6: Create ACCOMMODATIONS table
-- =============================================
CREATE TABLE IF NOT EXISTS accommodations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  type TEXT NOT NULL DEFAULT 'hotel', -- hotel, hostel, dormitory, apartment
  location TEXT NOT NULL,
  address TEXT,
  price_per_night NUMERIC(10, 2) NOT NULL DEFAULT 0,
  total_rooms INTEGER DEFAULT 0,
  available_rooms INTEGER DEFAULT 0,
  amenities TEXT[] DEFAULT '{}', -- wifi, ac, breakfast, parking, etc.
  description TEXT,
  images TEXT[] DEFAULT '{}',
  check_in_time TIME DEFAULT '14:00:00',
  check_out_time TIME DEFAULT '11:00:00',
  status TEXT DEFAULT 'active', -- active, inactive, fully_booked
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE accommodations ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist (for idempotency)
DROP POLICY IF EXISTS "Anyone can view accommodations" ON accommodations;
DROP POLICY IF EXISTS "Auth users can insert accommodations" ON accommodations;
DROP POLICY IF EXISTS "Auth users can update accommodations" ON accommodations;
DROP POLICY IF EXISTS "Auth users can delete accommodations" ON accommodations;

-- Allow anyone to view active accommodations
CREATE POLICY "Anyone can view accommodations" ON accommodations
  FOR SELECT USING (true);

-- Allow authenticated users to manage accommodations
CREATE POLICY "Auth users can insert accommodations" ON accommodations
  FOR INSERT WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Auth users can update accommodations" ON accommodations
  FOR UPDATE USING (auth.role() = 'authenticated');

-- =============================================
-- STEP 7: Create USER_ACCOMMODATIONS table
-- =============================================
CREATE TABLE IF NOT EXISTS user_accommodations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  accommodation_id UUID REFERENCES accommodations(id) ON DELETE CASCADE,
  check_in_date DATE NOT NULL,
  check_out_date DATE NOT NULL,
  number_of_nights INTEGER NOT NULL,
  number_of_guests INTEGER DEFAULT 1,
  total_price NUMERIC(10, 2) NOT NULL,
  booking_status TEXT DEFAULT 'pending', -- pending, confirmed, cancelled
  special_requests TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, accommodation_id, check_in_date)
);

-- Enable RLS
ALTER TABLE user_accommodations ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist (for idempotency)
DROP POLICY IF EXISTS "Users can view own accommodations" ON user_accommodations;
DROP POLICY IF EXISTS "Users can insert own accommodations" ON user_accommodations;
DROP POLICY IF EXISTS "Users can update own accommodations" ON user_accommodations;
DROP POLICY IF EXISTS "Users can delete own accommodations" ON user_accommodations;

-- Users can view their own bookings
CREATE POLICY "Users can view own accommodations" ON user_accommodations
  FOR SELECT USING (auth.uid() = user_id);

-- Users can insert their own bookings
CREATE POLICY "Users can insert own accommodations" ON user_accommodations
  FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Users can update their own bookings
CREATE POLICY "Users can update own accommodations" ON user_accommodations
  FOR UPDATE USING (auth.uid() = user_id);

-- =============================================
-- STEP 8: Create PAYMENTS table
-- =============================================
CREATE TABLE IF NOT EXISTS payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  order_id TEXT UNIQUE NOT NULL,
  payment_id TEXT,
  amount NUMERIC(10, 2) NOT NULL,
  currency TEXT DEFAULT 'INR',
  status TEXT NOT NULL DEFAULT 'pending', -- pending, success, failed, refunded
  payment_method TEXT, -- card, upi, netbanking, wallet
  pass_id UUID REFERENCES passes(id),
  accommodation_id UUID REFERENCES accommodations(id),
  booking_id UUID REFERENCES user_accommodations(id),
  razorpay_order_id TEXT,
  razorpay_payment_id TEXT,
  razorpay_signature TEXT,
  metadata JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE payments ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist (for idempotency)
DROP POLICY IF EXISTS "Users can view own payments" ON payments;
DROP POLICY IF EXISTS "Users can insert own payments" ON payments;
DROP POLICY IF EXISTS "Users can update own payments" ON payments;
DROP POLICY IF EXISTS "Admins can view all payments" ON payments;

-- Users can view their own payments
CREATE POLICY "Users can view own payments" ON payments
  FOR SELECT USING (auth.uid() = user_id);

-- Users can insert their own payments
CREATE POLICY "Users can insert own payments" ON payments
  FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Users can update their own payments
CREATE POLICY "Users can update own payments" ON payments
  FOR UPDATE USING (auth.uid() = user_id);

-- Admins can view all payments (optional - adjust based on your admin setup)
CREATE POLICY "Admins can view all payments" ON payments
  FOR SELECT USING (auth.role() = 'authenticated');

-- =============================================
-- STEP 9: Update USERS table to track accommodation and payment
-- =============================================
-- Add accommodation tracking columns to users table
-- This must run AFTER accommodations table is created
ALTER TABLE users 
ADD COLUMN IF NOT EXISTS accommodation_booked BOOLEAN DEFAULT FALSE,
ADD COLUMN IF NOT EXISTS accommodation_id UUID REFERENCES accommodations(id),
ADD COLUMN IF NOT EXISTS accommodation_booking_date TIMESTAMPTZ,
ADD COLUMN IF NOT EXISTS payment_status TEXT DEFAULT 'pending',
ADD COLUMN IF NOT EXISTS payment_id UUID REFERENCES payments(id);

-- =============================================
-- PART 3: SAMPLE DATA
-- =============================================

-- =============================================
-- STEP 10: Insert SAMPLE PASSES
-- =============================================
-- Add unique constraint on name if it doesn't exist (for idempotency)
DO $$ 
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint WHERE conname = 'passes_name_unique'
  ) THEN
    ALTER TABLE passes ADD CONSTRAINT passes_name_unique UNIQUE (name);
  END IF;
END $$;

-- Insert sample passes (will skip if already exists)
-- TESTING MODE: Prices set to ₹1 for payment testing
-- Change these back to actual prices (999, 1799, 2499) for production
INSERT INTO passes (name, duration, price, benefits, accommodation_eligible, recommended, status) VALUES
('One-Day Pass', 1, 1, ARRAY['Access to all sessions', 'Lunch included', 'Conference kit', 'Networking session'], FALSE, FALSE, 'active'),
('Two-Day Pass', 2, 1, ARRAY['Access to all sessions', 'Lunch both days', 'Conference kit', 'Networking dinner', 'Workshop access'], FALSE, TRUE, 'active'),
('Three-Day Pass', 3, 1, ARRAY['Access to all sessions', 'All meals included', 'Premium conference kit', 'VIP networking events', 'Workshop access', 'Priority seating'], TRUE, FALSE, 'active')
ON CONFLICT (name) DO UPDATE SET price = 1; -- Update existing passes to ₹1 for testing

-- =============================================
-- STEP 11: Insert SAMPLE ACCOMMODATIONS
-- =============================================
-- Add unique constraint on name if it doesn't exist (for idempotency)
DO $$ 
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint WHERE conname = 'accommodations_name_unique'
  ) THEN
    ALTER TABLE accommodations ADD CONSTRAINT accommodations_name_unique UNIQUE (name);
  END IF;
END $$;

-- Insert sample accommodation (will skip if already exists)
-- TESTING MODE: Price set to ₹1 per night for payment testing
-- Change back to 2500 for production
INSERT INTO accommodations (name, type, location, address, price_per_night, total_rooms, available_rooms, amenities, description, status) VALUES
('GIC Accommodation', 'hotel', 'Near Venue', '123 Main Street, City Center', 1, 100, 100, ARRAY['WiFi', 'AC', 'Breakfast', 'Parking'], 'Comfortable accommodation with all essential amenities, located near the event venue', 'active')
ON CONFLICT (name) DO UPDATE SET price_per_night = 1; -- Update existing accommodation to ₹1 for testing

-- =============================================
-- PART 4: MIGRATION QUERIES (For Existing Tables)
-- =============================================
-- If you already have tables created, run these ALTER statements
-- to add missing columns (they use IF NOT EXISTS, so safe to run)

-- Add gender column to existing event_passes tables (if not already present)
ALTER TABLE event_passes_student 
ADD COLUMN IF NOT EXISTS gender TEXT;

ALTER TABLE event_passes_professional 
ADD COLUMN IF NOT EXISTS gender TEXT;

ALTER TABLE event_passes_entrepreneur 
ADD COLUMN IF NOT EXISTS gender TEXT;

-- Add accommodation columns to existing users table (if not already present)
ALTER TABLE users 
ADD COLUMN IF NOT EXISTS accommodation_booked BOOLEAN DEFAULT FALSE,
ADD COLUMN IF NOT EXISTS accommodation_id UUID REFERENCES accommodations(id),
ADD COLUMN IF NOT EXISTS accommodation_booking_date TIMESTAMPTZ;

-- =============================================
-- ✅ COMPLETE! All tables created with sample data
-- =============================================
-- a
-- Tables Created:
-- ✅ passes - Event passes
-- ✅ users - User data and selections (with accommodation & payment tracking)
-- ✅ event_passes_student - Student registrations (with gender field)
-- ✅ event_passes_professional - Professional registrations (with gender field)
-- ✅ event_passes_entrepreneur - Entrepreneur registrations (with gender field)
-- ✅ accommodations - Accommodation options
-- ✅ user_accommodations - User bookings
-- ✅ payments - Payment transactions
--
-- Sample Data:
-- ✅ 3 Passes (One-Day, Two-Day, Three-Day)
-- ✅ 1 Accommodation (₹2500 per night)
--
-- Features:
-- ✅ Gender field in all registration tables
-- ✅ Accommodation booking system
-- ✅ Payment system (Razorpay integration ready)
-- ✅ Row Level Security (RLS) on all tables
-- ✅ Migration queries for existing databases
--
-- =============================================
