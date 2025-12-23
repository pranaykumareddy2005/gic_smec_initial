-- =============================================
-- UPDATE PRICES TO ₹1 FOR TESTING
-- =============================================
-- Run this SQL in Supabase SQL Editor to set all prices to ₹1 for testing
-- This is safe to run multiple times

-- Update all passes to ₹1
UPDATE passes 
SET price = 1 
WHERE price != 1;

-- Update accommodation to ₹1 per night
UPDATE accommodations 
SET price_per_night = 1 
WHERE price_per_night != 1;

-- Verify the updates
SELECT name, price as "Pass Price" FROM passes ORDER BY price;
SELECT name, price_per_night as "Price Per Night" FROM accommodations;

-- =============================================
-- DONE! All prices updated to ₹1 for testing
-- =============================================

