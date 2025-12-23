# 📧 Phase 5: Email Notifications & Communications

## 🎯 Objective
Implement automated email notifications for user actions, payment confirmations, booking confirmations, and important event updates to enhance user engagement and communication.

---

## 📋 Phase 5 Tasks

### 5.1 Email Service Integration

#### Option A: Supabase Email (Built-in)
- **Why Supabase:**
  - ✅ Already integrated
  - ✅ Free tier available
  - ✅ Easy to use
  - ✅ Templates supported
  - ⚠️ Limited customization

#### Option B: SendGrid
- **Why SendGrid:**
  - ✅ Excellent deliverability
  - ✅ Rich templates
  - ✅ Analytics dashboard
  - ✅ Free tier: 100 emails/day
  - ✅ Good documentation

#### Option C: Resend
- **Why Resend:**
  - ✅ Modern API
  - ✅ Great developer experience
  - ✅ Good deliverability
  - ✅ Free tier: 3,000 emails/month

#### Option D: AWS SES
- **Why AWS SES:**
  - ✅ Very cost-effective
  - ✅ Highly scalable
  - ✅ Good for high volume
  - ⚠️ More complex setup

**Recommended:** Start with Supabase Email, upgrade to SendGrid if needed

---

### 5.2 Email Templates

#### 5.2.1 Welcome Email
**Trigger:** User signs up
**Content:**
- Welcome message
- Account activation link (if needed)
- Event information
- Next steps

#### 5.2.2 Pass Selection Confirmation
**Trigger:** User selects a pass
**Content:**
- Pass details
- Pass benefits
- Payment link (if not paid)
- Event date/time

#### 5.2.3 Payment Confirmation
**Trigger:** Payment successful
**Content:**
- Payment receipt
- Transaction ID
- Amount paid
- Pass/Booking details
- Download invoice link

#### 5.2.4 Accommodation Booking Confirmation
**Trigger:** Accommodation booked
**Content:**
- Booking details
- Check-in/Check-out dates
- Accommodation address
- Payment status
- Contact information

#### 5.2.5 Registration Confirmation
**Trigger:** User submits registration form
**Content:**
- Registration summary
- Pass type and tier
- Personal details (summary)
- QR code (if applicable)
- Event schedule

#### 5.2.6 Payment Reminder
**Trigger:** Payment pending for 24 hours
**Content:**
- Reminder message
- Payment link
- Amount due
- Deadline

#### 5.2.7 Event Reminder
**Trigger:** 1 day before event
**Content:**
- Event reminder
- Date and time
- Venue address
- What to bring
- Contact information

#### 5.2.8 Password Reset
**Trigger:** User requests password reset
**Content:**
- Reset link
- Security notice
- Expiration time

---

### 5.3 Database Schema Updates

#### Create `email_logs` table:
```sql
CREATE TABLE email_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  email_type TEXT NOT NULL, -- welcome, payment, booking, etc.
  recipient_email TEXT NOT NULL,
  subject TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending', -- pending, sent, failed, bounced
  sent_at TIMESTAMPTZ,
  error_message TEXT,
  metadata JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- RLS Policies
ALTER TABLE email_logs ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can view own email logs" ON email_logs
  FOR SELECT USING (auth.uid() = user_id);
```

#### Create `email_preferences` table:
```sql
CREATE TABLE email_preferences (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE UNIQUE,
  marketing_emails BOOLEAN DEFAULT TRUE,
  event_updates BOOLEAN DEFAULT TRUE,
  payment_notifications BOOLEAN DEFAULT TRUE,
  booking_notifications BOOLEAN DEFAULT TRUE,
  reminder_emails BOOLEAN DEFAULT TRUE,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- RLS Policies
ALTER TABLE email_preferences ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can manage own preferences" ON email_preferences
  FOR ALL USING (auth.uid() = user_id);
```

---

### 5.4 Backend Functions (Supabase Edge Functions)

#### 5.4.1 Send Email Function
```javascript
// supabase/functions/send-email/index.ts
import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

serve(async (req) => {
  const { to, subject, template, data } = await req.json()
  
  // Send email using SendGrid/Resend
  // Log email in database
  // Return status
})
```

#### 5.4.2 Email Template Engine
- Use template engine (Handlebars, Mustache)
- Support HTML and plain text
- Dynamic content insertion
- Branding consistency

---

### 5.5 Frontend Implementation

#### 5.5.1 Email Preferences Component
**File:** `src/EmailPreferences.jsx`

**Features:**
- Toggle email preferences
- Save preferences
- Preview email types
- Unsubscribe option

#### 5.5.2 Email Notifications in Dashboard
- Show recent email notifications
- Email status indicators
- Resend option (if failed)
- Email history

---

### 5.6 Automated Email Triggers

#### Database Triggers (PostgreSQL)
```sql
-- Trigger for pass selection
CREATE OR REPLACE FUNCTION send_pass_selection_email()
RETURNS TRIGGER AS $$
BEGIN
  -- Call email function
  PERFORM send_email(NEW.user_id, 'pass_selection', NEW);
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER pass_selected_email
AFTER INSERT OR UPDATE ON users
FOR EACH ROW
WHEN (NEW.selected_pass_id IS NOT NULL)
EXECUTE FUNCTION send_pass_selection_email();
```

#### Application-Level Triggers
- After payment success → Send confirmation
- After booking → Send booking confirmation
- Scheduled reminders → Cron job or Supabase Cron

---

### 5.7 Email Content Guidelines

#### Best Practices:
- Clear subject lines
- Professional tone
- Mobile-friendly design
- Clear call-to-action buttons
- Brand consistency
- Include unsubscribe link
- Plain text alternative

#### HTML Email Template Structure:
```html
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>
  <!-- Header with logo -->
  <!-- Main content -->
  <!-- Footer with unsubscribe -->
</body>
</html>
```

---

### 5.8 SMS Notifications (Optional)

#### Integration Options:
- Twilio
- AWS SNS
- TextLocal (India)
- MSG91 (India)

#### Use Cases:
- OTP verification (already implemented)
- Payment confirmations
- Booking confirmations
- Event reminders

---

### 5.9 Push Notifications (Future)

#### Options:
- Firebase Cloud Messaging
- OneSignal
- Pusher Beams

#### Use Cases:
- Real-time updates
- Event reminders
- Payment confirmations
- Important announcements

---

### 5.10 Testing Checklist

- [ ] Test welcome email on signup
- [ ] Test pass selection email
- [ ] Test payment confirmation email
- [ ] Test booking confirmation email
- [ ] Test registration confirmation email
- [ ] Test email preferences
- [ ] Test unsubscribe functionality
- [ ] Test email templates (HTML & plain text)
- [ ] Test email delivery across providers
- [ ] Test email logging
- [ ] Test error handling
- [ ] Test scheduled emails

---

### 5.11 Files to Create/Update

**New Files:**
- `supabase/functions/send-email/index.ts` - Email function
- `src/EmailPreferences.jsx` - Email preferences component
- `src/EmailPreferences.css` - Email preferences styling
- `email-templates/welcome.html` - Welcome email template
- `email-templates/payment.html` - Payment email template
- `email-templates/booking.html` - Booking email template
- `email-templates/registration.html` - Registration email template

**Update Files:**
- `database_setup.sql` - Add email tables
- `supabase.js` - Add email functions
- `src/App.jsx` - Add email preferences route
- `src/PassSelection.jsx` - Trigger email after selection
- `src/AccommodationSelection.jsx` - Trigger email after booking

---

### 5.12 Environment Variables

Add to `.env`:
```
VITE_EMAIL_SERVICE=sendgrid  # or resend, ses
VITE_SENDGRID_API_KEY=your_sendgrid_key
VITE_EMAIL_FROM=noreply@gicevent.com
VITE_EMAIL_FROM_NAME=GIC Event
```

---

### 5.13 Implementation Steps

1. **Choose Email Service**
   - Sign up for email service
   - Get API keys
   - Verify domain (for production)

2. **Database Setup**
   - Create email_logs table
   - Create email_preferences table
   - Set up RLS policies

3. **Email Templates**
   - Design HTML templates
   - Create plain text versions
   - Add branding

4. **Backend Functions**
   - Create email sending function
   - Set up template engine
   - Implement email logging

5. **Frontend Integration**
   - Add email triggers
   - Create preferences component
   - Add email status display

6. **Testing**
   - Test all email types
   - Verify delivery
   - Test error handling

7. **Production**
   - Configure production email service
   - Set up domain verification
   - Monitor email delivery

---

### 5.14 Success Criteria

- ✅ Welcome emails sent on signup
- ✅ Payment confirmations sent
- ✅ Booking confirmations sent
- ✅ Registration confirmations sent
- ✅ Email preferences working
- ✅ Email logging functional
- ✅ Email delivery rate > 95%
- ✅ Unsubscribe working
- ✅ Mobile-friendly emails

---

### 5.15 Estimated Timeline

- **Email Service Setup:** 1 day
- **Database & Templates:** 2 days
- **Backend Functions:** 2 days
- **Frontend Integration:** 2 days
- **Testing & Refinement:** 2 days
- **Total:** ~9 days

---

### 5.16 Dependencies

- Email service account (SendGrid/Resend)
- Supabase Edge Functions
- Email template design
- Domain verification (for production)

---

**Status:** 📋 Planned  
**Priority:** High  
**Estimated Effort:** 9 days

