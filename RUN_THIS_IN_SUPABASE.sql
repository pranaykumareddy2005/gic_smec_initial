-- =============================================
-- 🚀 COMPLETE DATABASE SETUP - COPY & RUN THIS
-- =============================================
-- Instructions:
-- 1. Go to: https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/sql/new
-- 2. Copy THIS ENTIRE FILE (Ctrl+A, Ctrl+C)
-- 3. Paste in Supabase SQL Editor
-- 4. Click "Run" button
-- 5. Wait for "Success" message
-- 6. Refresh your website!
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

ALTER TABLE passes ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Anyone can view passes" ON passes;
CREATE POLICY "Anyone can view passes" ON passes FOR SELECT USING (true);
DROP POLICY IF EXISTS "Auth users can insert passes" ON passes;
CREATE POLICY "Auth users can insert passes" ON passes FOR INSERT WITH CHECK (auth.role() = 'authenticated');
DROP POLICY IF EXISTS "Auth users can update passes" ON passes;
CREATE POLICY "Auth users can update passes" ON passes FOR UPDATE USING (auth.role() = 'authenticated');

-- =============================================
-- STEP 2: Create USERS table
-- =============================================
CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  selected_pass_id UUID REFERENCES passes(id),
  pass_selected_at TIMESTAMPTZ,
  pass_status TEXT DEFAULT 'pending',
  accommodation_booked BOOLEAN DEFAULT FALSE,
  accommodation_id UUID,
  accommodation_booking_date TIMESTAMPTZ,
  payment_status TEXT DEFAULT 'pending',
  payment_id UUID,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE users ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Users can view own data" ON users;
CREATE POLICY "Users can view own data" ON users FOR SELECT USING (auth.uid() = id);
DROP POLICY IF EXISTS "Users can insert own data" ON users;
CREATE POLICY "Users can insert own data" ON users FOR INSERT WITH CHECK (auth.uid() = id);
DROP POLICY IF EXISTS "Users can update own data" ON users;
CREATE POLICY "Users can update own data" ON users FOR UPDATE USING (auth.uid() = id);

-- =============================================
-- STEP 3: Create ACCOMMODATIONS table
-- =============================================
CREATE TABLE IF NOT EXISTS accommodations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  type TEXT NOT NULL DEFAULT 'hotel',
  location TEXT NOT NULL,
  address TEXT,
  price_per_night NUMERIC(10, 2) NOT NULL DEFAULT 0,
  total_rooms INTEGER DEFAULT 0,
  available_rooms INTEGER DEFAULT 0,
  amenities TEXT[] DEFAULT '{}',
  description TEXT,
  images TEXT[] DEFAULT '{}',
  check_in_time TIME DEFAULT '14:00:00',
  check_out_time TIME DEFAULT '11:00:00',
  status TEXT DEFAULT 'active',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE accommodations ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Anyone can view accommodations" ON accommodations;
CREATE POLICY "Anyone can view accommodations" ON accommodations FOR SELECT USING (true);
DROP POLICY IF EXISTS "Auth users can insert accommodations" ON accommodations;
CREATE POLICY "Auth users can insert accommodations" ON accommodations FOR INSERT WITH CHECK (auth.role() = 'authenticated');
DROP POLICY IF EXISTS "Auth users can update accommodations" ON accommodations;
CREATE POLICY "Auth users can update accommodations" ON accommodations FOR UPDATE USING (auth.role() = 'authenticated');

-- =============================================
-- STEP 4: Create USER_ACCOMMODATIONS table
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
  booking_status TEXT DEFAULT 'pending',
  payment_status TEXT DEFAULT 'pending',
  payment_id UUID,
  special_requests TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, accommodation_id, check_in_date)
);

ALTER TABLE user_accommodations ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Users can view own accommodations" ON user_accommodations;
CREATE POLICY "Users can view own accommodations" ON user_accommodations FOR SELECT USING (auth.uid() = user_id);
DROP POLICY IF EXISTS "Users can insert own accommodations" ON user_accommodations;
CREATE POLICY "Users can insert own accommodations" ON user_accommodations FOR INSERT WITH CHECK (auth.uid() = user_id);
DROP POLICY IF EXISTS "Users can update own accommodations" ON user_accommodations;
CREATE POLICY "Users can update own accommodations" ON user_accommodations FOR UPDATE USING (auth.uid() = user_id);

-- =============================================
-- STEP 5: Create PAYMENTS table
-- =============================================
CREATE TABLE IF NOT EXISTS payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  order_id TEXT UNIQUE NOT NULL,
  payment_id TEXT,
  amount NUMERIC(10, 2) NOT NULL,
  currency TEXT DEFAULT 'INR',
  status TEXT NOT NULL DEFAULT 'pending',
  payment_method TEXT,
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

ALTER TABLE payments ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Users can view own payments" ON payments;
CREATE POLICY "Users can view own payments" ON payments FOR SELECT USING (auth.uid() = user_id);
DROP POLICY IF EXISTS "Users can insert own payments" ON payments;
CREATE POLICY "Users can insert own payments" ON payments FOR INSERT WITH CHECK (auth.uid() = user_id);
DROP POLICY IF EXISTS "Users can update own payments" ON payments;
CREATE POLICY "Users can update own payments" ON payments FOR UPDATE USING (auth.uid() = user_id);

-- =============================================
-- STEP 6: Create EVENT_PASSES tables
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
DROP POLICY IF EXISTS "Users can view own student passes" ON event_passes_student;
CREATE POLICY "Users can view own student passes" ON event_passes_student FOR SELECT USING (auth.uid() = user_id);
DROP POLICY IF EXISTS "Auth users can insert student passes" ON event_passes_student;
CREATE POLICY "Auth users can insert student passes" ON event_passes_student FOR INSERT WITH CHECK (auth.role() = 'authenticated');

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
DROP POLICY IF EXISTS "Users can view own professional passes" ON event_passes_professional;
CREATE POLICY "Users can view own professional passes" ON event_passes_professional FOR SELECT USING (auth.uid() = user_id);
DROP POLICY IF EXISTS "Auth users can insert professional passes" ON event_passes_professional;
CREATE POLICY "Auth users can insert professional passes" ON event_passes_professional FOR INSERT WITH CHECK (auth.role() = 'authenticated');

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
DROP POLICY IF EXISTS "Users can view own entrepreneur passes" ON event_passes_entrepreneur;
CREATE POLICY "Users can view own entrepreneur passes" ON event_passes_entrepreneur FOR SELECT USING (auth.uid() = user_id);
DROP POLICY IF EXISTS "Auth users can insert entrepreneur passes" ON event_passes_entrepreneur;
CREATE POLICY "Auth users can insert entrepreneur passes" ON event_passes_entrepreneur FOR INSERT WITH CHECK (auth.role() = 'authenticated');

-- =============================================
-- STEP 7: Add unique constraints
-- =============================================
DO $$ 
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'passes_name_unique') THEN
    ALTER TABLE passes ADD CONSTRAINT passes_name_unique UNIQUE (name);
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'accommodations_name_unique') THEN
    ALTER TABLE accommodations ADD CONSTRAINT accommodations_name_unique UNIQUE (name);
  END IF;
END $$;

-- =============================================
-- STEP 8: Insert SAMPLE DATA (₹1 for testing)
-- =============================================
INSERT INTO passes (name, duration, price, benefits, accommodation_eligible, recommended, status) VALUES
('One-Day Pass', 1, 1, ARRAY['Access to all sessions', 'Lunch included', 'Conference kit', 'Networking session'], FALSE, FALSE, 'active'),
('Two-Day Pass', 2, 1, ARRAY['Access to all sessions', 'Lunch both days', 'Conference kit', 'Networking dinner', 'Workshop access'], FALSE, TRUE, 'active'),
('Three-Day Pass', 3, 1, ARRAY['Access to all sessions', 'All meals included', 'Premium conference kit', 'VIP networking events', 'Workshop access', 'Priority seating'], TRUE, FALSE, 'active')
ON CONFLICT (name) DO UPDATE SET price = 1, status = 'active';

INSERT INTO accommodations (name, type, location, address, price_per_night, total_rooms, available_rooms, amenities, description, status) VALUES
('GIC Accommodation', 'hotel', 'Near Venue', '123 Main Street, City Center', 1, 100, 100, ARRAY['WiFi', 'AC', 'Breakfast', 'Parking'], 'Comfortable accommodation with all essential amenities, located near the event venue', 'active')
ON CONFLICT (name) DO UPDATE SET price_per_night = 1, status = 'active';

-- =============================================
-- ✅ DONE! Database setup complete
-- =============================================
-- Now refresh your website and everything should work!
-- =============================================

