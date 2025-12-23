-- =============================================
-- RESTORE PRODUCTION PRICES
-- =============================================
-- Run this SQL in Supabase SQL Editor to restore actual production prices
-- Use this when you're done testing and ready for production

-- Restore pass prices to actual values
UPDATE passes 
SET price = 999 
WHERE name = 'One-Day Pass';

UPDATE passes 
SET price = 1799 
WHERE name = 'Two-Day Pass';

UPDATE passes 
SET price = 2499 
WHERE name = 'Three-Day Pass';

-- Restore accommodation price to actual value
UPDATE accommodations 
SET price_per_night = 2500 
WHERE name = 'GIC Accommodation';

-- Verify the updates
SELECT name, price as "Pass Price" FROM passes ORDER BY price;
SELECT name, price_per_night as "Price Per Night" FROM accommodations;

-- =============================================
-- DONE! Production prices restored
-- =============================================

