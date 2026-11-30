# SafeSparks Guardian - Mobile App Quick Commands

## 🚀 Initial Setup (Run Once)

```bash
# 1. Install all dependencies
npm install

# 2. Build the web app
npm run build

# 3. Add Android platform
npx cap add android

# 4. Add iOS platform (Mac only)
npx cap add ios
```

---

## 🔄 Development Workflow (Daily Use)

```bash
# After making changes to React code:

# Option 1: Build and sync everything
npm run cap:sync

# Option 2: Build, sync, and open Android Studio
npm run cap:android

# Option 3: Build, sync, and open Xcode (Mac only)
npm run cap:ios
```

---

## 📱 Running on Device

### Android:
```bash
# Method 1: Using npm script
npm run cap:android

# Method 2: Manual steps
npm run build
npx cap sync android
npx cap open android
# Then click Run in Android Studio
```

### iOS (Mac only):
```bash
# Method 1: Using npm script
npm run cap:ios

# Method 2: Manual steps
npm run build
npx cap sync ios
npx cap open ios
# Then click Run in Xcode
```

---

## 🔧 Useful Commands

```bash
# Just sync (no build)
npx cap sync

# Sync specific platform
npx cap sync android
npx cap sync ios

# Update Capacitor
npm install @capacitor/core@latest @capacitor/cli@latest
npx cap sync

# Clean build
cd android
./gradlew clean
cd ..
npm run build
npx cap sync

# Check Capacitor doctor
npx cap doctor

# List installed plugins
npx cap ls
```

---

## 🐛 Troubleshooting Commands

```bash
# If Android build fails:
cd android
./gradlew clean
cd ..
npm run build
npx cap sync android

# If dependencies are messed up:
rm -rf node_modules package-lock.json
npm install
npm run build
npx cap sync

# View Android logs:
npx cap run android
# Or in Android Studio: View → Tool Windows → Logcat

# Check what's in the build:
npx cap copy android
```

---

## 📦 Building Release APK

```bash
# Debug APK (for testing):
cd android
./gradlew assembleDebug
# Output: android/app/build/outputs/apk/debug/app-debug.apk

# Release APK (for production):
cd android
./gradlew assembleRelease
# Output: android/app/build/outputs/apk/release/app-release.apk
```

---

## 🎯 Quick Test Checklist

After building, test these features:

- [ ] App launches successfully
- [ ] Location permission requested
- [ ] SMS permission requested (on first SMS send)
- [ ] Location tracking works
- [ ] SMS sending works
- [ ] Background location updates work
- [ ] Notifications appear
- [ ] Database sync works

---

## 💡 Pro Tips

1. **Always build before syncing:**
   ```bash
   npm run build && npx cap sync
   ```

2. **Use live reload during development:**
   ```bash
   npm run dev
   # In another terminal:
   npx cap run android -l --external
   ```

3. **Check if code is running on native:**
   ```typescript
   import { Capacitor } from '@capacitor/core';
   console.log('Is Native:', Capacitor.isNativePlatform());
   ```

4. **Debug on real device:**
   - Android: Open Chrome → chrome://inspect
   - iOS: Open Safari → Develop → [Your Device]

---

## 📱 Device Requirements

### Android:
- Android 7.0 (API 24) or higher
- Location services enabled
- SMS permissions granted

### iOS:
- iOS 13.0 or higher
- Location services enabled
- Proper provisioning profile

---

## 🔗 Helpful Links

- Capacitor Docs: https://capacitorjs.com/docs
- Android Studio: https://developer.android.com/studio
- Xcode: https://developer.apple.com/xcode/

---

## ⚡ Most Common Commands (Copy-Paste Ready)

```bash
# Full rebuild and open Android
npm run build && npx cap sync android && npx cap open android

# Full rebuild and open iOS
npm run build && npx cap sync ios && npx cap open ios

# Quick sync after code changes
npm run build && npx cap sync

# Install new plugin
npm install @capacitor/[plugin-name]
npx cap sync
```

---

**You're all set! Start building your mobile app! 🚀**
