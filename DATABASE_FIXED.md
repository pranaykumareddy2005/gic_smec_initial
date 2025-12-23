# ✅ Database Setup - READY TO RUN

## 🚀 Quick Setup (2 Minutes)

### Step 1: Open Supabase SQL Editor
**Click this link:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/sql/new

### Step 2: Copy the SQL File
1. Open file: **`RUN_THIS_IN_SUPABASE.sql`** in your project
2. Select ALL (Ctrl+A / Cmd+A)
3. Copy (Ctrl+C / Cmd+C)

### Step 3: Paste and Run
1. Paste into Supabase SQL Editor
2. Click **"Run"** button (or press Ctrl+Enter)
3. Wait for **"Success"** message ✅

### Step 4: Verify
1. Go to **Table Editor** in Supabase
2. Check if you see these tables:
   - ✅ `passes` (should have 3 passes)
   - ✅ `users`
   - ✅ `accommodations` (should have 1 accommodation)
   - ✅ `payments`
   - ✅ `user_accommodations`
   - ✅ `event_passes_student`
   - ✅ `event_passes_professional`
   - ✅ `event_passes_entrepreneur`

### Step 5: Refresh Website
1. Go to: http://localhost:5173
2. Refresh page (F5)
3. Login
4. Click "Select Your Pass"
5. **Should work now!** ✅

---

## 📋 What Gets Created

### Tables:
- ✅ **passes** - 3 test passes (₹1 each)
- ✅ **users** - User data and selections
- ✅ **accommodations** - 1 accommodation (₹1 per night)
- ✅ **payments** - Payment transactions
- ✅ **user_accommodations** - User bookings
- ✅ **event_passes_student** - Student registrations
- ✅ **event_passes_professional** - Professional registrations
- ✅ **event_passes_entrepreneur** - Entrepreneur registrations

### Security:
- ✅ Row Level Security (RLS) enabled on all tables
- ✅ Policies configured for public read access
- ✅ User-specific data access policies

### Sample Data:
- ✅ 3 Passes (One-Day, Two-Day, Three-Day) - ₹1 each
- ✅ 1 Accommodation - ₹1 per night

---

## 🔍 Verify Setup Worked

### Check Passes Table:
```sql
SELECT * FROM passes;
```
Should return 3 rows with ₹1 prices.

### Check Accommodations Table:
```sql
SELECT * FROM accommodations;
```
Should return 1 row with ₹1 price_per_night.

---

## 🆘 If Something Goes Wrong

### Error: "relation already exists"
- **Solution:** This is OK! The SQL uses `IF NOT EXISTS`, so it's safe.

### Error: "permission denied"
- **Solution:** Make sure you're running as the project owner
- Check: Settings → API → Service Role Key

### Still timing out?
1. Check Supabase project is active
2. Verify you're using the correct project
3. Check browser console for specific errors
4. Try running the SQL in smaller chunks

---

## ✅ Success Indicators

After running the SQL:
- ✅ "Success" message in SQL Editor
- ✅ Tables appear in Table Editor
- ✅ 3 passes visible in `passes` table
- ✅ 1 accommodation visible in `accommodations` table
- ✅ Website loads passes without timeout
- ✅ Can select passes
- ✅ Payment gateway works

---

## 📞 Quick Links

- **SQL Editor:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/sql/new
- **Table Editor:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/editor
- **Project Dashboard:** https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni

---

**Status:** ✅ Ready to run  
**File:** `RUN_THIS_IN_SUPABASE.sql`  
**Time:** 2 minutes  
**Difficulty:** Easy (copy-paste-run)

