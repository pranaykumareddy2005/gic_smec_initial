# 🧪 Testing Mode - ₹1 Prices

## ⚠️ TESTING CONFIGURATION ACTIVE

The database has been configured with **₹1 prices** for easy payment testing.

---

## 📋 Current Test Prices

### Passes:
- **One-Day Pass:** ₹1 (normally ₹999)
- **Two-Day Pass:** ₹1 (normally ₹1,799)
- **Three-Day Pass:** ₹1 (normally ₹2,499)

### Accommodation:
- **GIC Accommodation:** ₹1 per night (normally ₹2,500 per night)

---

## 🔄 How to Update Prices

### Option 1: Update via SQL (Recommended)
Run this SQL in Supabase to update prices:

```sql
-- Update passes to actual prices
UPDATE passes SET price = 999 WHERE name = 'One-Day Pass';
UPDATE passes SET price = 1799 WHERE name = 'Two-Day Pass';
UPDATE passes SET price = 2499 WHERE name = 'Three-Day Pass';

-- Update accommodation to actual price
UPDATE accommodations SET price_per_night = 2500 WHERE name = 'GIC Accommodation';
```

### Option 2: Update via Admin Panel
1. Go to Admin Panel in the app
2. Edit each pass
3. Update prices to actual values
4. Save changes

### Option 3: Re-run database_setup.sql
1. Edit `database_setup.sql`
2. Change prices back to actual values:
   - Passes: 999, 1799, 2499
   - Accommodation: 2500
3. Re-run the SQL file in Supabase

---

## ✅ Testing Checklist

With ₹1 prices, you can test:
- [ ] Pass selection and payment
- [ ] Accommodation booking and payment
- [ ] Payment success flow
- [ ] Payment failure handling
- [ ] Payment history
- [ ] Different payment methods (UPI, Card, etc.)
- [ ] Multiple transactions

---

## 💡 Testing Tips

1. **Use Test Cards:** Razorpay provides test card numbers for testing
   - Success: `4111 1111 1111 1111`
   - Failure: `4000 0000 0000 0002`

2. **Test UPI:** Use any UPI ID in test mode

3. **Monitor Transactions:** Check Razorpay dashboard for all test transactions

4. **Test Edge Cases:**
   - Payment cancellation
   - Payment failure
   - Network errors
   - Multiple rapid payments

---

## 🚨 Important Notes

- ⚠️ **These are TEST prices** - Don't use in production!
- ⚠️ Change prices back before going live
- ✅ Safe to test with real payment methods (₹1 transactions)
- ✅ All test transactions will appear in Razorpay dashboard

---

## 📝 Production Prices Reference

When ready for production, use these prices:

**Passes:**
- One-Day Pass: ₹999
- Two-Day Pass: ₹1,799
- Three-Day Pass: ₹2,499

**Accommodation:**
- GIC Accommodation: ₹2,500 per night

---

**Status:** 🧪 Testing Mode Active  
**Last Updated:** December 22, 2025

