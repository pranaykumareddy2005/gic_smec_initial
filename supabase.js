// Supabase Configuration and Functions
import { createClient } from '@supabase/supabase-js';

// Your Supabase project configuration
// Use environment variables in production, fallback to hardcoded values for development
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL || 'https://pzauyykfrxtghxouvfni.supabase.co';
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY || 'sb_publishable_Mx2bdKiS0-cOGkpR7RwrWg_ZPdAWEXg';

// Initialize Supabase client with additional options for browser compatibility
export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    autoRefreshToken: true,
    persistSession: true,
    detectSessionInUrl: true,
    storage: typeof window !== 'undefined' ? window.localStorage : undefined,
    flowType: 'pkce'
  },
  global: {
    headers: {
      'x-client-info': 'gic-website'
    }
  }
});

// ========== AUTHENTICATION FUNCTIONS ==========

// Sign up with email and password
export async function signUpWithEmail(email, password, metadata = {}) {
  const { data, error } = await supabase.auth.signUp({
    email,
    password,
    options: {
      data: {
        full_name: metadata.full_name || metadata.fullName || '',
        ...metadata
      }
    }
  });
  if (error) throw error;
  
  // Also create user record in users table
  if (data.user) {
    try {
      await supabase
        .from('users')
        .insert({
          id: data.user.id,
          created_at: new Date().toISOString()
        })
        .select()
        .single();
    } catch (userError) {
      // Ignore if user record already exists or table doesn't exist yet
      console.log('User record creation:', userError.message);
    }
  }
  
  return data.user;
}

// Sign in with email and password
export async function signInWithEmail(email, password) {
  const { data, error } = await supabase.auth.signInWithPassword({
    email,
    password
  });
  if (error) throw error;
  return data.user;
}

// Sign in with Google
export async function signInWithGoogle() {
  const { data, error } = await supabase.auth.signInWithOAuth({
    provider: 'google',
    options: {
      redirectTo: typeof window !== 'undefined' ? window.location.origin : 'http://localhost:5173'
    }
  });
  if (error) throw error;
  return data;
}

// Send OTP to phone number
export async function sendOTP(phoneNumber) {
  let formattedPhone = phoneNumber.trim();
  if (!formattedPhone.startsWith('+')) {
    formattedPhone = `+${formattedPhone}`;
  }
  
  const { data, error } = await supabase.auth.signInWithOtp({
    phone: formattedPhone
  });
  if (error) throw error;
  return data;
}

// Verify OTP
export async function verifyOTP(phoneNumber, token) {
  let formattedPhone = phoneNumber.trim();
  if (!formattedPhone.startsWith('+')) {
    formattedPhone = `+${formattedPhone}`;
  }
  
  const { data, error } = await supabase.auth.verifyOtp({
    phone: formattedPhone,
    token,
    type: 'sms'
  });
  if (error) throw error;
  return data.user;
}

// Send magic link to email
export async function sendEmailSignInLink(email) {
  const { data, error } = await supabase.auth.signInWithOtp({
    email,
    options: {
      emailRedirectTo: 'https://pzauyykfrxtghxouvfni.supabase.co/auth/v1/callback'
    }
  });
  if (error) throw error;
  
  if (typeof window !== 'undefined') {
    window.localStorage.setItem('emailForSignIn', email);
  }
  return data;
}

// Sign out
export async function signOut() {
  const { error } = await supabase.auth.signOut();
  if (error) throw error;
}

// Get current user
export async function getCurrentUser() {
  const { data: { user }, error } = await supabase.auth.getUser();
  if (error) throw error;
  return user;
}

// Helper function for timestamps
export function serverTimestamp() {
  return new Date().toISOString();
}

// ========== PASS MANAGEMENT FUNCTIONS ==========

// Get all active passes
export async function getAllPasses() {
  try {
    console.log('🔍 Querying passes table...');
    
    // First, try a simple query to check if table exists
    const { data: testData, error: testError } = await supabase
      .from('passes')
      .select('id')
      .limit(1);
    
    if (testError) {
      console.error('❌ Table access error:', testError);
      if (testError.code === 'PGRST301' || testError.message?.includes('relation') || testError.message?.includes('does not exist')) {
        throw new Error('Passes table does not exist. Please run database_setup.sql in Supabase SQL Editor.');
      }
      if (testError.code === '42501' || testError.message?.includes('permission')) {
        throw new Error('Permission denied. Please check Row Level Security (RLS) policies in Supabase.');
      }
      throw testError;
    }
    
    console.log('✅ Table exists, fetching all passes...');
    
    // Now get all active passes
    const { data, error } = await supabase
      .from('passes')
      .select('*')
      .eq('status', 'active')
      .order('price', { ascending: true });
    
    if (error) {
      console.error('❌ Error fetching passes:', error);
      // If status filter fails, try without it
      if (error.code === 'PGRST301' || error.message?.includes('permission')) {
        console.log('⚠️ Trying without status filter...');
        const { data: allData, error: allError } = await supabase
          .from('passes')
          .select('*')
          .order('price', { ascending: true });
        
        if (allError) {
          console.error('❌ Error fetching all passes:', allError);
          throw allError;
        }
        console.log('✅ Got passes without status filter:', allData?.length || 0);
        return allData || [];
      }
      throw error;
    }
    
    console.log('✅ Successfully fetched passes:', data?.length || 0);
    return data || [];
  } catch (err) {
    console.error('❌ getAllPasses error:', err);
    throw err;
  }
}

// Get a single pass by ID
export async function getPassById(passId) {
  const { data, error } = await supabase
    .from('passes')
    .select('*')
    .eq('id', passId)
    .single();
  
  if (error && error.code !== 'PGRST116') throw error;
  return data;
}

// Get user's selected pass
export async function getUserSelectedPass(userId) {
  const { data: userData, error } = await supabase
    .from('users')
    .select('selected_pass_id')
    .eq('id', userId)
    .single();
  
  if (error && error.code !== 'PGRST116') throw error;
  
  if (userData?.selected_pass_id) {
    return await getPassById(userData.selected_pass_id);
  }
  return null;
}

// Select a pass for user
export async function selectPassForUser(userId, passId) {
  const pass = await getPassById(passId);
  if (!pass) throw new Error('Pass not found');
  if (pass.status !== 'active') throw new Error('This pass is not available');
  
  const { data: existingUser, error: fetchError } = await supabase
    .from('users')
    .select('*')
    .eq('id', userId)
    .single();
  
  if (fetchError && fetchError.code !== 'PGRST116') throw fetchError;
  
  if (existingUser) {
    if (existingUser.pass_status === 'paid' || existingUser.pass_status === 'locked') {
      throw new Error('Cannot change pass after payment initiation');
    }
    
    const { error: updateError } = await supabase
      .from('users')
      .update({
        selected_pass_id: passId,
        pass_selected_at: serverTimestamp(),
        pass_status: 'selected',
        updated_at: serverTimestamp()
      })
      .eq('id', userId);
    
    if (updateError) throw updateError;
  } else {
    const { error: insertError } = await supabase
      .from('users')
      .insert({
        id: userId,
        selected_pass_id: passId,
        pass_selected_at: serverTimestamp(),
        pass_status: 'selected',
        created_at: serverTimestamp(),
        updated_at: serverTimestamp()
      });
    
    if (insertError) throw insertError;
  }
  
  return pass;
}

// ========== USER REGISTRATION FUNCTIONS ==========

// Check if user has already filled registration details
export async function hasUserRegistrationDetails(userId) {
  try {
    // Check all three tables
    const [student, professional, entrepreneur] = await Promise.all([
      supabase.from('event_passes_student').select('id').eq('user_id', userId).limit(1).single(),
      supabase.from('event_passes_professional').select('id').eq('user_id', userId).limit(1).single(),
      supabase.from('event_passes_entrepreneur').select('id').eq('user_id', userId).limit(1).single()
    ]);

    // Return the first found registration
    if (student.data) return { exists: true, type: 'student', data: student.data };
    if (professional.data) return { exists: true, type: 'professional', data: professional.data };
    if (entrepreneur.data) return { exists: true, type: 'entrepreneur', data: entrepreneur.data };

    return { exists: false };
  } catch (err) {
    return { exists: false };
  }
}

// Get user's saved registration details
export async function getUserRegistrationDetails(userId) {
  try {
    const registration = await hasUserRegistrationDetails(userId);
    if (!registration.exists) return null;

    const tableName = `event_passes_${registration.type}`;
    const { data, error } = await supabase
      .from(tableName)
      .select('*')
      .eq('user_id', userId)
      .order('created_at', { ascending: false })
      .limit(1)
      .single();

    if (error) throw error;
    return data;
  } catch (err) {
    console.error('Error getting registration details:', err);
    return null;
  }
}

// ========== ADMIN FUNCTIONS ==========

// Create a new pass
export async function createPass(passData) {
  const newPass = {
    name: passData.name,
    duration: passData.duration,
    price: passData.price,
    benefits: passData.benefits || [],
    accommodation_eligible: passData.accommodationEligible || false,
    status: passData.status || 'active',
    recommended: passData.recommended || false,
    created_at: serverTimestamp(),
    updated_at: serverTimestamp()
  };
  
  const { data, error } = await supabase
    .from('passes')
    .insert(newPass)
    .select()
    .single();
  
  if (error) throw error;
  return { ...data, accommodationEligible: data.accommodation_eligible };
}

// Update a pass
export async function updatePass(passId, passData) {
  const updateData = {
    ...(passData.name && { name: passData.name }),
    ...(passData.duration !== undefined && { duration: passData.duration }),
    ...(passData.price !== undefined && { price: passData.price }),
    ...(passData.benefits && { benefits: passData.benefits }),
    ...(passData.accommodationEligible !== undefined && { accommodation_eligible: passData.accommodationEligible }),
    ...(passData.status && { status: passData.status }),
    ...(passData.recommended !== undefined && { recommended: passData.recommended }),
    updated_at: serverTimestamp()
  };
  
  const { error } = await supabase
    .from('passes')
    .update(updateData)
    .eq('id', passId);
  
  if (error) throw error;
  return await getPassById(passId);
}

// Deactivate a pass
export async function deactivatePass(passId) {
  const { error } = await supabase
    .from('passes')
    .update({ status: 'inactive', updated_at: serverTimestamp() })
    .eq('id', passId);
  
  if (error) throw error;
  return await getPassById(passId);
}

// Get all passes (admin)
export async function getAllPassesAdmin() {
  const { data, error } = await supabase
    .from('passes')
    .select('*')
    .order('price', { ascending: true });
  
  if (error) throw error;
  return (data || []).map(pass => ({
    ...pass,
    accommodationEligible: pass.accommodation_eligible
  }));
}

// =============================================
// PAYMENT FUNCTIONS (Razorpay Integration)
// =============================================

// Create a payment order
export async function createPaymentOrder(amount, currency = 'INR', metadata = {}) {
  try {
    const { data: { user } } = await supabase.auth.getUser();
    if (!user) throw new Error('User not authenticated');

    // Generate unique order ID
    const orderId = `order_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`;

    // Create payment record in database
    const { data: paymentData, error: dbError } = await supabase
      .from('payments')
      .insert({
        user_id: user.id,
        order_id: orderId,
        amount: amount,
        currency: currency,
        status: 'pending',
        metadata: metadata,
        pass_id: metadata.passId || null,
        accommodation_id: metadata.accommodationId || null,
        booking_id: metadata.bookingId || null
      })
      .select()
      .single();

    if (dbError) throw dbError;

    return {
      orderId: orderId,
      amount: amount,
      currency: currency,
      paymentId: paymentData.id,
      metadata: metadata
    };
  } catch (error) {
    console.error('Error creating payment order:', error);
    throw error;
  }
}

// Update payment status after Razorpay payment
export async function updatePaymentStatus(paymentId, razorpayOrderId, razorpayPaymentId, razorpaySignature, status, paymentMethod = null) {
  try {
    const { data: { user } } = await supabase.auth.getUser();
    if (!user) throw new Error('User not authenticated');

    const updateData = {
      razorpay_order_id: razorpayOrderId,
      razorpay_payment_id: razorpayPaymentId,
      razorpay_signature: razorpaySignature,
      status: status,
      updated_at: new Date().toISOString()
    };

    if (paymentMethod) {
      updateData.payment_method = paymentMethod;
    }

    // Update payment record
    const { data, error } = await supabase
      .from('payments')
      .update(updateData)
      .eq('id', paymentId)
      .eq('user_id', user.id)
      .select()
      .single();

    if (error) throw error;

    // If payment successful, update user or booking status
    if (status === 'success' && data) {
      // Update user payment status if it's a pass payment
      if (data.pass_id) {
        await supabase
          .from('users')
          .update({ 
            payment_status: 'paid',
            payment_id: paymentId
          })
          .eq('id', user.id);
      }

      // Update accommodation booking status if it's an accommodation payment
      if (data.booking_id) {
        await supabase
          .from('user_accommodations')
          .update({ 
            payment_status: 'paid',
            payment_id: paymentId,
            booking_status: 'confirmed'
          })
          .eq('id', data.booking_id);
      }
    }

    return data;
  } catch (error) {
    console.error('Error updating payment status:', error);
    throw error;
  }
}

// Get user payment history
export async function getUserPayments() {
  try {
    const { data: { user } } = await supabase.auth.getUser();
    if (!user) throw new Error('User not authenticated');

    const { data, error } = await supabase
      .from('payments')
      .select(`
        *,
        passes:pass_id (name, price),
        accommodations:accommodation_id (name, price_per_night)
      `)
      .eq('user_id', user.id)
      .order('created_at', { ascending: false });

    if (error) throw error;
    return data || [];
  } catch (error) {
    console.error('Error fetching user payments:', error);
    throw error;
  }
}

// Get payment by ID
export async function getPaymentById(paymentId) {
  try {
    const { data: { user } } = await supabase.auth.getUser();
    if (!user) throw new Error('User not authenticated');

    const { data, error } = await supabase
      .from('payments')
      .select(`
        *,
        passes:pass_id (name, price),
        accommodations:accommodation_id (name, price_per_night)
      `)
      .eq('id', paymentId)
      .eq('user_id', user.id)
      .single();

    if (error) throw error;
    return data;
  } catch (error) {
    console.error('Error fetching payment:', error);
    throw error;
  }
}
