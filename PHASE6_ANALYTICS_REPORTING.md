# 📊 Phase 6: Analytics, Reporting & Admin Enhancements

## 🎯 Objective
Implement comprehensive analytics, reporting dashboard, and enhanced admin features to track user behavior, monitor business metrics, and manage the event effectively.

---

## 📋 Phase 6 Tasks

### 6.1 Analytics Integration

#### Option A: Google Analytics 4 (GA4)
- **Why GA4:**
  - ✅ Free
  - ✅ Comprehensive tracking
  - ✅ Real-time analytics
  - ✅ Custom events
  - ✅ User journey tracking
  - ✅ Conversion tracking

#### Option B: Mixpanel
- **Why Mixpanel:**
  - ✅ Event-based analytics
  - ✅ User segmentation
  - ✅ Funnel analysis
  - ✅ ⚠️ Paid (free tier limited)

#### Option C: PostHog
- **Why PostHog:**
  - ✅ Open source option
  - ✅ Self-hosted available
  - ✅ Product analytics
  - ✅ Session recordings

**Recommended:** Google Analytics 4 (free, comprehensive)

---

### 6.2 Database Schema for Analytics

#### Create `analytics_events` table:
```sql
CREATE TABLE analytics_events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
  event_type TEXT NOT NULL, -- page_view, button_click, form_submit, etc.
  event_name TEXT NOT NULL,
  page_path TEXT,
  metadata JSONB,
  user_agent TEXT,
  ip_address INET,
  referrer TEXT,
  session_id TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes for performance
CREATE INDEX idx_analytics_user_id ON analytics_events(user_id);
CREATE INDEX idx_analytics_event_type ON analytics_events(event_type);
CREATE INDEX idx_analytics_created_at ON analytics_events(created_at);

-- RLS Policies
ALTER TABLE analytics_events ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can view own analytics" ON analytics_events
  FOR SELECT USING (auth.uid() = user_id OR auth.role() = 'service_role');
```

#### Create `user_sessions` table:
```sql
CREATE TABLE user_sessions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  session_id TEXT UNIQUE NOT NULL,
  started_at TIMESTAMPTZ DEFAULT NOW(),
  ended_at TIMESTAMPTZ,
  duration_seconds INTEGER,
  page_views INTEGER DEFAULT 0,
  device_type TEXT, -- desktop, mobile, tablet
  browser TEXT,
  os TEXT,
  country TEXT,
  city TEXT
);

-- RLS Policies
ALTER TABLE user_sessions ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can view own sessions" ON user_sessions
  FOR SELECT USING (auth.uid() = user_id);
```

---

### 6.3 Admin Dashboard Enhancements

#### 6.3.1 Dashboard Overview
**Metrics to Display:**
- Total registrations
- Total revenue
- Pass sales breakdown
- Accommodation bookings
- Active users
- Conversion rates
- Payment success rate
- Daily/weekly/monthly trends

#### 6.3.2 User Management
**Features:**
- View all users
- Search and filter users
- User details view
- Registration status
- Payment status
- Export user data (CSV/Excel)
- User activity log

#### 6.3.3 Registration Management
**Features:**
- View all registrations
- Filter by pass type (Student/Professional/Entrepreneur)
- Filter by status
- View registration details
- Export registrations
- Bulk actions
- Registration statistics

#### 6.3.4 Payment Management
**Features:**
- Payment dashboard
- Transaction history
- Refund management
- Payment analytics
- Revenue reports
- Export financial data
- Payment status updates

#### 6.3.5 Accommodation Management
**Features:**
- View all bookings
- Room availability
- Booking calendar view
- Check-in/Check-out management
- Booking statistics
- Revenue from accommodations

---

### 6.4 Reporting Features

#### 6.4.1 Registration Reports
- Total registrations by type
- Registrations by date
- Registrations by location
- Gender distribution
- Age group distribution
- Pass tier distribution

#### 6.4.2 Revenue Reports
- Total revenue
- Revenue by pass type
- Revenue by date
- Payment method breakdown
- Refund statistics
- Revenue trends

#### 6.4.3 User Reports
- Active users
- New signups
- User retention
- User engagement metrics
- Drop-off points

#### 6.4.4 Export Functionality
- Export to CSV
- Export to Excel
- Export to PDF
- Scheduled reports (email)
- Custom date ranges

---

### 6.5 Analytics Tracking Implementation

#### 6.5.1 Page View Tracking
```javascript
// Track page views
function trackPageView(path) {
  // Send to GA4
  // Store in database
  // Update session
}
```

#### 6.5.2 Event Tracking
**Events to Track:**
- User signup
- Pass selection
- Payment initiation
- Payment success/failure
- Registration form submission
- Accommodation booking
- Button clicks
- Form field interactions

#### 6.5.3 Conversion Funnels
**Funnel 1: Registration Flow**
1. Landing page visit
2. Sign up
3. Pass selection
4. Payment
5. Registration form
6. Completion

**Funnel 2: Accommodation Flow**
1. Accommodation page visit
2. Date selection
3. Booking confirmation
4. Payment
5. Booking complete

---

### 6.6 Real-time Dashboard

#### 6.6.1 Live Metrics
- Real-time user count
- Active sessions
- Recent registrations
- Recent payments
- Live revenue counter

#### 6.6.2 Charts & Visualizations
- Line charts (trends)
- Bar charts (comparisons)
- Pie charts (distributions)
- Area charts (cumulative)
- Heatmaps (activity)

**Library:** Chart.js or Recharts

---

### 6.7 Admin Panel Components

#### 6.7.1 Admin Dashboard Component
**File:** `src/AdminDashboard.jsx`

**Sections:**
- Overview cards (metrics)
- Revenue chart
- Registration chart
- Recent activity
- Quick actions

#### 6.7.2 User Management Component
**File:** `src/AdminUserManagement.jsx`

**Features:**
- User list with pagination
- Search functionality
- Filter options
- User detail modal
- Export button

#### 6.7.3 Reports Component
**File:** `src/AdminReports.jsx`

**Features:**
- Report type selection
- Date range picker
- Report generation
- Export options
- Report history

---

### 6.8 Backend Functions

#### 6.8.1 Analytics Functions
```javascript
// supabase.js
export async function trackEvent(eventType, eventName, metadata) {
  // Store event in database
  // Send to GA4
}

export async function getAnalytics(startDate, endDate) {
  // Fetch analytics data
  // Aggregate metrics
  // Return formatted data
}
```

#### 6.8.2 Reporting Functions
```javascript
export async function generateReport(reportType, filters) {
  // Query database
  // Format data
  // Return report data
}

export async function exportReport(reportType, format, filters) {
  // Generate report
  // Convert to requested format
  // Return download link
}
```

---

### 6.9 Database Views for Analytics

#### Create materialized views:
```sql
-- Daily registrations
CREATE MATERIALIZED VIEW daily_registrations AS
SELECT 
  DATE(created_at) as date,
  COUNT(*) as total,
  COUNT(*) FILTER (WHERE pass_type = 'Student') as students,
  COUNT(*) FILTER (WHERE pass_type = 'Professional') as professionals,
  COUNT(*) FILTER (WHERE pass_type = 'Entrepreneur') as entrepreneurs
FROM event_passes_student
GROUP BY DATE(created_at)
UNION ALL
SELECT 
  DATE(created_at) as date,
  COUNT(*) as total,
  0 as students,
  COUNT(*) FILTER (WHERE pass_type = 'Professional') as professionals,
  0 as entrepreneurs
FROM event_passes_professional
GROUP BY DATE(created_at)
-- ... (similar for entrepreneur table)

-- Revenue by date
CREATE MATERIALIZED VIEW daily_revenue AS
SELECT 
  DATE(created_at) as date,
  SUM(amount) as total_revenue,
  COUNT(*) as transaction_count
FROM payments
WHERE status = 'success'
GROUP BY DATE(created_at);
```

---

### 6.10 Security & Access Control

#### Admin Role Management
```sql
-- Create admin_users table
CREATE TABLE admin_users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  role TEXT NOT NULL DEFAULT 'admin', -- admin, super_admin, viewer
  permissions JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- RLS Policy
ALTER TABLE admin_users ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Only admins can view admin users" ON admin_users
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM admin_users 
      WHERE id = auth.uid()
    )
  );
```

#### Frontend Route Protection
```javascript
// Check if user is admin
const isAdmin = async () => {
  const { data } = await supabase
    .from('admin_users')
    .select('*')
    .eq('id', user.id)
    .single();
  return !!data;
};
```

---

### 6.11 Testing Checklist

- [ ] Analytics events tracked correctly
- [ ] Page views recorded
- [ ] Conversion funnels working
- [ ] Admin dashboard loads correctly
- [ ] Reports generate accurately
- [ ] Export functionality works
- [ ] Real-time updates working
- [ ] Charts display correctly
- [ ] User management features work
- [ ] Access control enforced
- [ ] Performance optimized

---

### 6.12 Files to Create/Update

**New Files:**
- `src/AdminDashboard.jsx` - Main admin dashboard
- `src/AdminDashboard.css` - Dashboard styling
- `src/AdminUserManagement.jsx` - User management
- `src/AdminReports.jsx` - Reports component
- `src/Analytics.jsx` - Analytics tracking utility
- `src/components/Chart.jsx` - Chart component
- `src/components/MetricCard.jsx` - Metric card component

**Update Files:**
- `supabase.js` - Add analytics functions
- `database_setup.sql` - Add analytics tables
- `src/App.jsx` - Add admin routes
- `src/AdminPassManagement.jsx` - Enhance existing admin panel

---

### 6.13 Environment Variables

Add to `.env`:
```
VITE_GA4_MEASUREMENT_ID=G-XXXXXXXXXX
VITE_ANALYTICS_ENABLED=true
```

---

### 6.14 Implementation Steps

1. **Setup Analytics**
   - Create GA4 property
   - Get measurement ID
   - Install tracking code

2. **Database Setup**
   - Create analytics tables
   - Create materialized views
   - Set up RLS policies

3. **Backend Functions**
   - Create analytics tracking functions
   - Create reporting functions
   - Set up admin access control

4. **Frontend Components**
   - Create admin dashboard
   - Create reporting components
   - Integrate analytics tracking

5. **Testing**
   - Test analytics tracking
   - Test report generation
   - Test admin features

6. **Production**
   - Configure production analytics
   - Set up admin users
   - Monitor performance

---

### 6.15 Success Criteria

- ✅ Analytics tracking implemented
- ✅ Admin dashboard functional
- ✅ Reports generate correctly
- ✅ Export functionality works
- ✅ Real-time metrics available
- ✅ User management working
- ✅ Access control enforced
- ✅ Performance optimized

---

### 6.16 Estimated Timeline

- **Analytics Setup:** 2 days
- **Database & Views:** 2 days
- **Backend Functions:** 3 days
- **Frontend Components:** 4 days
- **Testing & Refinement:** 3 days
- **Total:** ~14 days

---

### 6.17 Dependencies

- Google Analytics 4 account
- Chart.js or Recharts library
- Admin access control system
- Export libraries (if needed)

---

**Status:** 📋 Planned  
**Priority:** Medium  
**Estimated Effort:** 14 days

