# 💳 Phase 4: Payment Integration

## 🎯 Objective
Integrate secure payment processing for pass purchases and accommodation bookings, enabling users to complete transactions directly on the platform.

---

## 📋 Phase 4 Tasks

### 4.1 Payment Gateway Integration

#### Option A: Razorpay (Recommended for India)
- **Why Razorpay:**
  - ✅ Best for Indian market (UPI, Cards, Net Banking, Wallets)
  - ✅ Easy integration
  - ✅ Low transaction fees
  - ✅ Excellent documentation
  - ✅ Supports recurring payments

#### Option B: Stripe (International)
- **Why Stripe:**
  - ✅ Global payment support
  - ✅ Excellent security
  - ✅ Subscription support
  - ✅ More expensive for Indian market

#### Option C: PayU (Alternative)
- **Why PayU:**
  - ✅ Good for Indian market
  - ✅ Multiple payment options
  - ✅ Competitive pricing

**Recommended:** Razorpay for primary Indian market

---

### 4.2 Database Schema Updates

#### Create `payments` table:
```sql
CREATE TABLE payments (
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

-- RLS Policies
ALTER TABLE payments ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can view own payments" ON payments
  FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own payments" ON payments
  FOR INSERT WITH CHECK (auth.uid() = user_id);
```

#### Update `users` table:
```sql
ALTER TABLE users 
ADD COLUMN IF NOT EXISTS payment_status TEXT DEFAULT 'pending',
ADD COLUMN IF NOT EXISTS payment_id UUID REFERENCES payments(id);
```

#### Update `user_accommodations` table:
```sql
ALTER TABLE user_accommodations
ADD COLUMN IF NOT EXISTS payment_id UUID REFERENCES payments(id),
ADD COLUMN IF NOT EXISTS payment_status TEXT DEFAULT 'pending';
```

---

### 4.3 Frontend Implementation

#### 4.3.1 Install Razorpay SDK
```bash
npm install razorpay
```

#### 4.3.2 Create Payment Component
**File:** `src/PaymentGateway.jsx`

**Features:**
- Payment method selection (UPI, Card, Net Banking, Wallet)
- Amount display
- Order summary
- Payment button
- Success/Failure handling
- Loading states

#### 4.3.3 Update Pass Selection Flow
- After pass selection → Show payment option
- Calculate total (pass price + accommodation if selected)
- Redirect to payment gateway
- Handle payment success/failure
- Update user status after payment

#### 4.3.4 Update Accommodation Booking Flow
- After accommodation booking → Payment option
- Calculate total (accommodation price × nights)
- Payment integration
- Update booking status after payment

---

### 4.4 Backend Functions (Supabase)

#### 4.4.1 Create Payment Order
```javascript
// supabase.js
export async function createPaymentOrder(amount, currency = 'INR', metadata = {}) {
  // Create order in Razorpay
  // Store order in database
  // Return order details
}
```

#### 4.4.2 Verify Payment
```javascript
export async function verifyPayment(paymentId, orderId, signature) {
  // Verify Razorpay signature
  // Update payment status in database
  // Update user/booking status
  // Return verification result
}
```

#### 4.4.3 Get Payment History
```javascript
export async function getUserPayments(userId) {
  // Fetch all payments for user
  // Return payment history
}
```

---

### 4.5 Payment Flow

#### Flow 1: Pass Purchase
1. User selects pass
2. User clicks "Proceed to Payment"
3. System creates payment order
4. User redirected to Razorpay checkout
5. User completes payment
6. System verifies payment
7. Pass activated for user
8. Confirmation email sent

#### Flow 2: Accommodation Booking
1. User books accommodation
2. User clicks "Pay Now"
3. System calculates total
4. Payment gateway opens
5. Payment completed
6. Booking confirmed
7. Confirmation sent

---

### 4.6 Security Considerations

- ✅ Never store card details
- ✅ Use Razorpay's secure checkout
- ✅ Verify payment signatures server-side
- ✅ Implement webhook for payment status updates
- ✅ Add payment retry mechanism
- ✅ Handle payment failures gracefully
- ✅ Implement refund functionality (if needed)

---

### 4.7 Testing Checklist

- [ ] Test successful payment flow
- [ ] Test payment failure handling
- [ ] Test payment cancellation
- [ ] Test different payment methods (UPI, Card, Net Banking)
- [ ] Test payment verification
- [ ] Test order creation
- [ ] Test payment history
- [ ] Test refund process (if applicable)
- [ ] Test concurrent payments
- [ ] Test payment timeout handling

---

### 4.8 UI/UX Enhancements

- Payment progress indicator
- Order summary before payment
- Payment method icons
- Secure payment badge
- Payment success animation
- Payment failure error messages
- Payment history page
- Invoice generation (optional)

---

### 4.9 Files to Create/Update

**New Files:**
- `src/PaymentGateway.jsx` - Payment component
- `src/PaymentGateway.css` - Payment styling
- `src/PaymentHistory.jsx` - Payment history component
- `src/PaymentHistory.css` - Payment history styling

**Update Files:**
- `supabase.js` - Add payment functions
- `database_setup.sql` - Add payment tables
- `src/PassSelection.jsx` - Add payment flow
- `src/AccommodationSelection.jsx` - Add payment flow
- `src/App.jsx` - Add payment routes

---

### 4.10 Environment Variables

Add to `.env`:
```
VITE_RAZORPAY_KEY_ID=your_razorpay_key_id
VITE_RAZORPAY_KEY_SECRET=your_razorpay_key_secret
```

**Note:** Key secret should be stored securely (use Supabase Edge Functions for server-side operations)

---

### 4.11 Implementation Steps

1. **Setup Razorpay Account**
   - Create account at https://razorpay.com
   - Get API keys (Test & Live)
   - Configure webhook URL

2. **Database Setup**
   - Run payment table creation SQL
   - Update existing tables
   - Set up RLS policies

3. **Backend Functions**
   - Create payment order function
   - Payment verification function
   - Payment history function

4. **Frontend Components**
   - Create PaymentGateway component
   - Integrate with Pass Selection
   - Integrate with Accommodation Booking

5. **Testing**
   - Test with Razorpay test mode
   - Verify all payment methods
   - Test error handling

6. **Production**
   - Switch to live API keys
   - Configure production webhook
   - Monitor payment transactions

---

### 4.12 Success Criteria

- ✅ Users can pay for passes
- ✅ Users can pay for accommodations
- ✅ Payment verification works correctly
- ✅ Payment history is accessible
- ✅ All payment methods supported
- ✅ Error handling works
- ✅ Security measures in place
- ✅ Payment confirmation emails sent

---

### 4.13 Estimated Timeline

- **Setup & Database:** 1 day
- **Backend Functions:** 2 days
- **Frontend Integration:** 3 days
- **Testing & Refinement:** 2 days
- **Total:** ~8 days

---

### 4.14 Dependencies

- Razorpay account
- Razorpay SDK
- Supabase Edge Functions (for webhooks)
- Email service (for confirmations)

---

**Status:** 📋 Planned  
**Priority:** High  
**Estimated Effort:** 8 days

