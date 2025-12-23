# GIC Official Website

Official website for GIC (Global Innovation Conference) event management system.

## Features

- ✅ User Authentication (Email/Password, Google OAuth, Phone OTP)
- ✅ Pass Selection (One-Day, Two-Day, Three-Day passes)
- ✅ Event Registration Forms (Student, Professional, Entrepreneur)
- ✅ Accommodation Booking System
- ✅ Admin Panel for Pass Management
- ✅ Gender field in registration
- ✅ Comprehensive Indian cities database

## Tech Stack

- **Frontend**: React + Vite
- **Backend**: Supabase (PostgreSQL + Auth)
- **Styling**: CSS

## Setup Instructions

1. Clone the repository:
```bash
git clone https://github.com/pranaykumareddy2005/gic_website-.git
cd gic_website-
```

2. Install dependencies:
```bash
npm install
```

3. Set up environment variables:
Create a `.env` file in the root directory:
```
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

4. Set up the database:
- Go to Supabase SQL Editor
- Copy and run the entire `database_setup.sql` file

5. Run the development server:
```bash
npm run dev
```

## Project Structure

```
├── src/
│   ├── App.jsx                 # Main app component
│   ├── SignUp.jsx              # Authentication component
│   ├── PassSelection.jsx      # Pass selection component
│   ├── TicketingForm.jsx      # Registration form
│   ├── AccommodationSelection.jsx  # Accommodation booking
│   ├── AdminPassManagement.jsx    # Admin panel
│   └── indianCitiesData.js    # Cities database
├── supabase.js                # Supabase client & functions
├── database_setup.sql         # Complete database schema
└── package.json
```

## Database Schema

- **passes**: Event passes (One-Day, Two-Day, Three-Day)
- **users**: User data and pass selections
- **event_passes_student**: Student registrations
- **event_passes_professional**: Professional registrations
- **event_passes_entrepreneur**: Entrepreneur registrations
- **accommodations**: Accommodation options (₹2500/night)
- **user_accommodations**: User bookings

## Deployment

See `DEPLOYMENT.md` and `PHASE3_DEPLOYMENT.md` for detailed deployment instructions.

## License

Private project - All rights reserved

