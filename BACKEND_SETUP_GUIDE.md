# 🚀 Backend Setup Guide - SafeSparks Guardian

## Step 1: Apply Database Migrations to Supabase

### Option A: Using Supabase Dashboard (Easiest)

1. **Go to Supabase Dashboard**
   - Visit: https://supabase.com/dashboard
   - Login to your account
   - Select project: `xbclqpnqmpfmduljsnyn`

2. **Open SQL Editor**
   - Click "SQL Editor" in left sidebar
   - Click "New Query"

3. **Run Each Migration File**
   Copy and paste content from each file in order:

   **Migration 1:** `supabase/migrations/20251203070609_222e0022-c980-4611-ae5c-9a919ec09065.sql`
   - Creates: family_groups, group_members, user_locations tables
   - Click "Run" button

   **Migration 2:** `supabase/migrations/20251204200933_b46961ea-700c-4160-806c-44a422fbff23.sql`
   - Click "Run" button

   **Migration 3:** `supabase/migrations/20251206051141_a04f762b-f28a-4cd9-9dd5-72f4d94dd5f8.sql`
   - Click "Run" button

   **Migration 4:** `supabase/migrations/20251208055017_114069a7-2538-4839-96f4-356624acf1e3.sql`
   - Click "Run" button

   **Migration 5:** `supabase/migrations/20251209053228_6804c499-a3b3-4f30-8313-da46de4a3be7.sql`
   - Click "Run" button

   **Migration 6:** `supabase/migrations/20251209053527_840caf07-f74e-4529-8c6b-a89d418e921e.sql`
   - Creates: location_history table
   - Click "Run" button

   **Migration 7:** `supabase/migrations/20250212_add_battery_tracking.sql`
   - Creates: battery_tracking table
   - Click "Run" button

4. **Verify Tables Created**
   - Click "Table Editor" in left sidebar
   - You should see all tables listed

### Option B: Using Supabase CLI (Advanced)

```bash
# Install Supabase CLI (if not installed)
npm install -g supabase

# Login to Supabase
npx supabase login

# Link to your project
npx supabase link --project-ref xbclqpnqmpfmduljsnyn

# Push migrations
npx supabase db push
```

---

## Step 2: Enable Realtime for Tables

1. **Go to Database > Replication**
   - In Supabase Dashboard
   - Click "Database" → "Replication"

2. **Enable Realtime for:**
   - ✅ user_locations
   - ✅ location_history
   - ✅ battery_tracking

3. **Click "Save"**

---

## Step 3: Test Backend Connection

### Test in Browser Console:

```bash
# Run your app
npm run dev
```

Open browser console (F12) and test:

```javascript
// Test Supabase connection
const { data, error } = await supabase.auth.getSession();
console.log('Session:', data);

// Test database query
const { data: tables, error: dbError } = await supabase
  .from('location_history')
  .select('*')
  .limit(1);
console.log('Database works:', tables);
```

---

## Step 4: Setup SMS (For Production)

### Current Status:
- ✅ SMS works on Android/iOS app (native)
- ❌ SMS doesn't work on web browser

### For Production SMS (Optional):

#### Option 1: Twilio (Recommended)

1. **Sign up at Twilio**
   - Visit: https://www.twilio.com/
   - Get free trial credits

2. **Get Credentials**
   - Account SID
   - Auth Token
   - Phone Number

3. **Add to .env**
```env
VITE_TWILIO_ACCOUNT_SID=your_account_sid
VITE_TWILIO_AUTH_TOKEN=your_auth_token
VITE_TWILIO_PHONE_NUMBER=your_phone_number
```

4. **Create Supabase Edge Function**
```bash
npx supabase functions new send-sms
```

#### Option 2: AWS SNS

1. **Setup AWS Account**
2. **Enable SNS Service**
3. **Get API Keys**
4. **Create Lambda Function**

---

## Step 5: Verify Everything Works

### Checklist:

- [ ] Supabase connected (check .env file)
- [ ] All 7 migrations applied
- [ ] Tables visible in Supabase dashboard
- [ ] Realtime enabled for tracking tables
- [ ] App runs without errors (`npm run dev`)
- [ ] Can sign up/login
- [ ] Can save profile data
- [ ] Location tracking works (on mobile)

---

## Step 6: Build Mobile App

```bash
# Build and sync
npm run build
npx cap sync android

# Open in Android Studio
npx cap open android

# Build APK in Android Studio
# Build > Build Bundle(s) / APK(s) > Build APK(s)
```

---

## What Works Now:

✅ **Authentication** - Sign up, login, logout
✅ **Database** - Store user data, locations, contacts
✅ **Realtime** - Live location updates
✅ **Profile Management** - Save settings, contacts
✅ **Location Tracking** - GPS tracking on mobile
✅ **Location History** - View past locations
✅ **Battery Monitoring** - Track battery levels

## What Needs Mobile App:

⚠️ **SMS Sending** - Only works on Android/iOS
⚠️ **Background Updates** - Requires native app
⚠️ **Push Notifications** - Requires native app
⚠️ **Crash Detection** - Requires native sensors

---

## Quick Test Commands:

```bash
# Check if backend is accessible
curl https://xbclqpnqmpfmduljsnyn.supabase.co

# Test app locally
npm run dev

# Build for production
npm run build

# Sync with mobile
npx cap sync
```

---

## Troubleshooting:

### Error: "relation does not exist"
- Migrations not applied
- Run migrations in Supabase dashboard

### Error: "Invalid API key"
- Check .env file
- Verify credentials in Supabase dashboard

### SMS not working
- SMS only works on mobile app, not web
- Build APK and test on Android device

### Location not updating
- Grant location permissions
- Enable "Auto Location Updates" in Profile

---

## Next Steps:

1. ✅ Apply all migrations (Step 1)
2. ✅ Test app locally (Step 3)
3. ✅ Build Android APK (Step 6)
4. ✅ Test on real device
5. ⚠️ Add Twilio for production SMS (Optional)

---

**Your backend is 80% ready! Just apply migrations and you're good to go!** 🚀
