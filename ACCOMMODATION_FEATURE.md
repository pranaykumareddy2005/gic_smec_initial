# 🏨 Accommodation Feature - Implementation Guide

## ✅ What's Been Added

### 1. Database Tables
- **`accommodations`** - Stores accommodation options (hotels, hostels, etc.)
- **`user_accommodations`** - Stores user bookings
- **Updated `users` table** - Added accommodation tracking fields

### 2. New Components
- **`AccommodationSelection.jsx`** - Full accommodation booking interface
- **`AccommodationSelection.css`** - Styling for accommodation selection

### 3. Features
- ✅ View available accommodations
- ✅ Select check-in/check-out dates
- ✅ Choose number of guests
- ✅ Calculate total price automatically
- ✅ View amenities for each accommodation
- ✅ Book accommodation
- ✅ Update existing bookings
- ✅ View current booking details

---

## 📋 Setup Instructions

### Step 1: Run Accommodation SQL

1. Go to Supabase Dashboard:
   ```
   https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/sql/new
   ```

2. Open `accommodation_setup.sql` file

3. Copy the entire content and paste in SQL Editor

4. Click **"Run"**

This will create:
- `accommodations` table with 4 sample accommodations
- `user_accommodations` table for bookings
- Updates `users` table with accommodation fields

### Step 2: Verify Tables Created

1. Go to: Table Editor
2. Check for:
   - ✅ `accommodations` table (should have 4 records)
   - ✅ `user_accommodations` table (empty initially)
   - ✅ `users` table (should have new columns)

### Step 3: Test the Feature

1. Start your dev server: `npm run dev`
2. Login to your account
3. Click **"🏨 Book Accommodation"** button
4. Select dates and accommodation
5. Complete booking

---

## 🎯 How It Works

### User Flow:
1. User logs in
2. User sees "🏨 Book Accommodation" button in dashboard
3. User clicks button → Opens accommodation selection page
4. User selects:
   - Check-in date
   - Check-out date
   - Number of guests
   - Accommodation option
5. System calculates total price automatically
6. User clicks "Book Accommodation"
7. Booking is saved to database
8. User can view/update booking anytime

### Sample Accommodations:
1. **GIC Premium Hotel** - ₹2,500/night
   - Location: Near Venue
   - Amenities: WiFi, AC, Breakfast, Parking, Gym, Pool

2. **GIC Budget Hostel** - ₹800/night
   - Location: Near Venue
   - Amenities: WiFi, AC, Common Kitchen, Laundry

3. **GIC Dormitory** - ₹500/night
   - Location: Campus
   - Amenities: WiFi, AC, Common Bathroom, Study Room

4. **GIC Serviced Apartments** - ₹3,500/night
   - Location: City Center
   - Amenities: WiFi, AC, Kitchen, Parking, Gym, Room Service

---

## 🔧 Customization

### Add More Accommodations:
1. Go to Supabase → Table Editor → `accommodations`
2. Click "Insert" → "Insert row"
3. Fill in:
   - `name` - Accommodation name
   - `type` - hotel, hostel, dormitory, apartment
   - `location` - Location description
   - `price_per_night` - Price in rupees
   - `amenities` - Array of amenities (e.g., ["WiFi", "AC", "Breakfast"])
   - `description` - Description text
   - `status` - "active" or "inactive"

### Modify Pricing:
- Edit `price_per_night` in `accommodations` table
- Prices update automatically in the UI

### Add Amenities:
- Update `amenities` array in database
- They will display automatically

---

## 📊 Database Schema

### accommodations table:
```sql
- id (UUID)
- name (TEXT)
- type (TEXT) - hotel, hostel, dormitory, apartment
- location (TEXT)
- address (TEXT)
- price_per_night (NUMERIC)
- total_rooms (INTEGER)
- available_rooms (INTEGER)
- amenities (TEXT[])
- description (TEXT)
- status (TEXT) - active, inactive
```

### user_accommodations table:
```sql
- id (UUID)
- user_id (UUID) - References auth.users
- accommodation_id (UUID) - References accommodations
- check_in_date (DATE)
- check_out_date (DATE)
- number_of_nights (INTEGER)
- number_of_guests (INTEGER)
- total_price (NUMERIC)
- booking_status (TEXT) - pending, confirmed, cancelled
- special_requests (TEXT)
```

---

## ✅ Features Included

- ✅ Separate accommodation booking (independent of pass selection)
- ✅ Date selection with validation
- ✅ Automatic price calculation
- ✅ Multiple accommodation types
- ✅ Amenities display
- ✅ Availability checking
- ✅ Booking management (view/update)
- ✅ Responsive design
- ✅ Error handling
- ✅ Loading states

---

## 🚀 Next Steps (Optional Enhancements)

- [ ] Payment integration for accommodation
- [ ] Email confirmations for bookings
- [ ] Cancellation feature
- [ ] Reviews/ratings for accommodations
- [ ] Image gallery for accommodations
- [ ] Admin panel for managing accommodations
- [ ] Room availability tracking
- [ ] Multiple room booking

---

## 📝 Notes

- Accommodation booking is **completely separate** from pass selection
- Users can book accommodation even without selecting a pass
- Bookings are linked to user accounts
- All bookings are stored securely with RLS policies
- Prices are calculated automatically based on dates and accommodation

---

**Status:** ✅ Ready to Use  
**Last Updated:** December 22, 2025


