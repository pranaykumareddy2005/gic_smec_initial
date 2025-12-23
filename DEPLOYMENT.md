# 🚀 Deployment Guide for GIC Official Website

## ⚠️ Important: Pre-Deployment Checklist

### 1. **Environment Variables** (Optional but Recommended)
Create a `.env` file in the root directory:
```env
VITE_SUPABASE_URL=https://pzauyykfrxtghxouvfni.supabase.co
VITE_SUPABASE_ANON_KEY=sb_publishable_Mx2bdKiS0-cOGkpR7RwrWg_ZPdAWEXg
```

**Note:** The app will work without this file (uses hardcoded values), but it's better for security.

### 2. **Supabase Configuration** ⚠️ CRITICAL

#### A. Add Production URL to Supabase Redirect URLs
1. Go to: https://supabase.com/dashboard/project/pzauyykfrxtghxouvfni/auth/url-configuration
2. Under "Redirect URLs", add your production domain:
   ```
   https://yourdomain.com
   https://www.yourdomain.com
   ```
3. Click "Save"

#### B. Update Google OAuth Redirect URI
1. Go to: https://console.cloud.google.com/apis/credentials
2. Find your OAuth 2.0 Client ID
3. Under "Authorized redirect URIs", add:
   ```
   https://pzauyykfrxtghxouvfni.supabase.co/auth/v1/callback
   ```
   (This should already be there, but verify)

### 3. **Database Setup** ✅
- Make sure you've run `database_setup.sql` in Supabase
- Verify the `passes` table has data
- Check RLS policies are enabled

### 4. **Build the Project**
```bash
npm run build
```
This creates a `dist` folder with production-ready files.

### 5. **Deploy to Your Hosting Platform**

#### Option A: Vercel (Recommended)
```bash
npm install -g vercel
vercel
```
- Follow the prompts
- Add environment variables in Vercel dashboard if using `.env`

#### Option B: Netlify
```bash
npm install -g netlify-cli
netlify deploy --prod
```
- Add environment variables in Netlify dashboard

#### Option C: GitHub Pages / Any Static Host
1. Upload the `dist` folder contents
2. Make sure the server supports SPA routing (redirects all routes to `index.html`)

### 6. **Post-Deployment Checklist**

✅ **Test These Features:**
- [ ] Login with Email/Password
- [ ] Login with Google OAuth
- [ ] Sign Up functionality
- [ ] Pass selection page loads
- [ ] Registration form works
- [ ] Admin panel accessible

### 7. **Common Issues & Solutions**

#### Issue: "Redirect URI mismatch" after deployment
**Solution:** Add your production URL to Supabase redirect URLs (Step 2A above)

#### Issue: Google OAuth not working
**Solution:** 
- Verify redirect URI in Google Cloud Console
- Check Supabase Auth settings

#### Issue: "Loading passes..." forever
**Solution:**
- Check browser console for errors
- Verify database has data
- Check RLS policies in Supabase

#### Issue: CORS errors
**Solution:** 
- Supabase handles CORS automatically
- If issues persist, check Supabase project settings

### 8. **Security Notes**

✅ **Safe to Deploy:**
- The `anon` key is safe to expose in frontend code
- Supabase RLS policies protect your data
- No sensitive data in client code

⚠️ **Never Deploy:**
- Service role key (secret key)
- Database passwords
- API keys with write permissions

### 9. **Performance Optimization**

The build process already:
- Minifies code
- Tree-shakes unused code
- Optimizes assets

For better performance:
- Enable CDN on your hosting platform
- Use HTTPS (most platforms do this automatically)

### 10. **Monitoring**

After deployment, monitor:
- Supabase Dashboard → Logs (for API errors)
- Browser Console (for client errors)
- Your hosting platform's analytics

---

## 🎯 Quick Deployment Commands

```bash
# Build for production
npm run build

# Preview production build locally
npm run preview

# Deploy to Vercel
vercel --prod

# Deploy to Netlify
netlify deploy --prod
```

---

## ✅ Final Checklist Before Going Live

- [ ] Database tables created and populated
- [ ] Supabase redirect URLs configured
- [ ] Google OAuth redirect URI configured
- [ ] Production build tested locally (`npm run preview`)
- [ ] All authentication methods tested
- [ ] Pass selection works
- [ ] Registration form works
- [ ] HTTPS enabled (automatic on most platforms)
- [ ] Error handling tested
- [ ] Mobile responsiveness checked

---

**Need Help?** Check the browser console (F12) for detailed error messages.


