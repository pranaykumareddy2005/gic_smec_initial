# 🚀 Quick Database Setup Guide

## ⚡ Fast Setup (Copy-Paste Method)

### Step 1: Open Supabase SQL Editor
**Direct Link:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/sql/new

Or navigate:
1. Go to https://supabase.com/dashboard
2. Select your project: `pzauyykfrxtghxouvfni`
3. Click **SQL Editor** in left sidebar
4. Click **New Query**

---

### Step 2: Copy Database Setup SQL

**Option A: Copy from file**
1. Open `database_setup.sql` file in your project
2. Select ALL content (Ctrl+A / Cmd+A)
3. Copy (Ctrl+C / Cmd+C)

**Option B: Use this quick setup (minimal)**

If you just want to get started quickly, copy this:

```sql
-- Quick Setup: Creates passes table and inserts test data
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

-- Insert test passes (₹1 for testing)
INSERT INTO passes (name, duration, price, benefits, accommodation_eligible, recommended, status) VALUES
('One-Day Pass', 1, 1, ARRAY['Access to all sessions', 'Lunch included'], FALSE, FALSE, 'active'),
('Two-Day Pass', 2, 1, ARRAY['Access to all sessions', 'Lunch both days'], FALSE, TRUE, 'active'),
('Three-Day Pass', 3, 1, ARRAY['Access to all sessions', 'All meals included'], TRUE, FALSE, 'active')
ON CONFLICT DO NOTHING;
```

---

### Step 3: Paste and Run

1. **Paste** the SQL into Supabase SQL Editor
2. Click **"Run"** button (or press `Ctrl+Enter` / `Cmd+Enter`)
3. Wait for **"Success"** message

---

### Step 4: Verify Setup

1. Go to **Table Editor** in Supabase
2. Click on **`passes`** table
3. You should see **3 passes** with ₹1 prices ✅

---

## 📋 Complete Database Setup

For **full setup** (all tables including payments, accommodations, etc.):

1. Open `database_setup.sql` file
2. Copy **ENTIRE** file content
3. Paste in Supabase SQL Editor
4. Click **Run**

This will create:
- ✅ `passes` table
- ✅ `users` table  
- ✅ `accommodations` table
- ✅ `payments` table
- ✅ `user_accommodations` table
- ✅ `event_passes_student` table
- ✅ `event_passes_professional` table
- ✅ `event_passes_entrepreneur` table
- ✅ All RLS policies
- ✅ Sample data

---

## 🔍 Verify Connection

### Check Supabase Project:
- **Project URL:** `https://pzauyykfrxtghxouvfni.supabase.co`
- **API Key:** Already configured in `.env` file

### Test Connection:
After running SQL, refresh your website:
- Go to: http://localhost:5173
- Login
- Passes should load without timeout ✅

---

## 🆘 Troubleshooting

### Error: "relation does not exist"
- **Solution:** Run the CREATE TABLE statements first

### Error: "permission denied"
- **Solution:** Make sure RLS policies are created
- Check: Authentication → Policies in Supabase

### Error: "duplicate key"
- **Solution:** This is normal if tables already exist
- The SQL uses `IF NOT EXISTS` and `ON CONFLICT` to handle this

### Still timing out?
1. Check Supabase project is active
2. Verify API keys in `.env` file
3. Check browser console for specific errors
4. Try refreshing the page

---

## ✅ Success Checklist

After setup, verify:
- [ ] `passes` table exists in Table Editor
- [ ] 3 passes visible in `passes` table
- [ ] All passes have ₹1 price (for testing)
- [ ] Website loads passes without timeout
- [ ] Can select a pass
- [ ] Payment gateway appears

---

## 📞 Quick Links

- **SQL Editor:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/sql/new
- **Table Editor:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/editor
- **Project Settings:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/settings/general

---

**Time Required:** 2-5 minutes  
**Difficulty:** Easy (just copy-paste)  
**Status:** Ready to run! 🚀

