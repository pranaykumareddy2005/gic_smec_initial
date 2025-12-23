# 🚨 URGENT: Database Setup Required

## ⚠️ Error: "Request timeout" or "No passes available"

This error means the database tables haven't been created yet. You need to run the database setup SQL in Supabase.

---

## 📋 Quick Fix (5 minutes)

### Step 1: Open Supabase SQL Editor
1. Go to: https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/sql/new
2. Or: Dashboard → SQL Editor → New Query

### Step 2: Copy Database Setup SQL
1. Open the file: `database_setup.sql` in your project
2. Select **ALL** content (Ctrl+A / Cmd+A)
3. Copy it (Ctrl+C / Cmd+C)

### Step 3: Run SQL in Supabase
1. Paste the SQL into Supabase SQL Editor
2. Click **"Run"** button (or press Ctrl+Enter)
3. Wait for success message (should say "Success. No rows returned" or similar)

### Step 4: Verify
1. Go to: Table Editor in Supabase
2. Check if you see these tables:
   - ✅ `passes`
   - ✅ `users`
   - ✅ `accommodations`
   - ✅ `payments`
   - ✅ `event_passes_student`
   - ✅ `event_passes_professional`
   - ✅ `event_passes_entrepreneur`
   - ✅ `user_accommodations`

### Step 5: Refresh Website
1. Go back to your website: http://localhost:5173
2. Refresh the page (F5)
3. Login again
4. Passes should now load! ✅

---

## 🔍 Verify Database Setup

### Check if passes table exists:
1. Go to Supabase Dashboard
2. Click **Table Editor**
3. Look for **`passes`** table
4. If it exists, click on it
5. You should see 3 passes (One-Day, Two-Day, Three-Day) with ₹1 prices

### If passes table is empty:
Run this SQL to insert sample data:
```sql
INSERT INTO passes (name, duration, price, benefits, accommodation_eligible, recommended, status) VALUES
('One-Day Pass', 1, 1, ARRAY['Access to all sessions', 'Lunch included', 'Conference kit', 'Networking session'], FALSE, FALSE, 'active'),
('Two-Day Pass', 2, 1, ARRAY['Access to all sessions', 'Lunch both days', 'Conference kit', 'Networking dinner', 'Workshop access'], FALSE, TRUE, 'active'),
('Three-Day Pass', 3, 1, ARRAY['Access to all sessions', 'All meals included', 'Premium conference kit', 'VIP networking events', 'Workshop access', 'Priority seating'], TRUE, FALSE, 'active')
ON CONFLICT (name) DO UPDATE SET price = 1;
```

---

## 🆘 Still Having Issues?

### Check RLS Policies:
1. Go to Supabase Dashboard
2. Click **Authentication** → **Policies**
3. Find **`passes`** table
4. Make sure there's a policy: **"Anyone can view passes"**
5. If missing, run this SQL:
```sql
CREATE POLICY "Anyone can view passes" ON passes
  FOR SELECT USING (true);
```

### Check Network Connection:
- Make sure you can access Supabase dashboard
- Check if Supabase project is active
- Verify project URL: `https://pzauyykfrxtghxouvfni.supabase.co`

---

## ✅ Success Indicators

After running `database_setup.sql`, you should see:
- ✅ "Success" message in SQL Editor
- ✅ Tables appear in Table Editor
- ✅ 3 passes visible in `passes` table
- ✅ 1 accommodation in `accommodations` table
- ✅ Website loads passes without timeout

---

## 📞 Quick Links

- **Supabase SQL Editor:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/sql/new
- **Supabase Table Editor:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/editor
- **Database Setup File:** `database_setup.sql` in your project folder

---

**Status:** ⚠️ Database setup required  
**Time to fix:** ~5 minutes  
**Difficulty:** Easy (just copy-paste SQL)

