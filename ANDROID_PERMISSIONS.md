# Android Permissions Configuration

## Required Permissions for SafeSparks Guardian

Add these permissions to your `android/app/src/main/AndroidManifest.xml` file:

```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <!-- Location Permissions -->
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" />
    
    <!-- SMS Permissions -->
    <uses-permission android:name="android.permission.SEND_SMS" />
    <uses-permission android:name="android.permission.READ_SMS" />
    <uses-permission android:name="android.permission.RECEIVE_SMS" />
    
    <!-- Notification Permissions (Android 13+) -->
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
    
    <!-- Internet & Network -->
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
    
    <!-- Wake Lock (for background tasks) -->
    <uses-permission android:name="android.permission.WAKE_LOCK" />
    
    <!-- Foreground Service (for background location) -->
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_LOCATION" />

    <application
        android:allowBackup="true"
        android:icon="@mipmap/ic_launcher"
        android:label="@string/app_name"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:supportsRtl="true"
        android:theme="@style/AppTheme">

        <activity
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|locale|smallestScreenSize|screenLayout|uiMode"
            android:name=".MainActivity"
            android:label="@string/title_activity_main"
            android:theme="@style/AppTheme.NoActionBarLaunch"
            android:launchMode="singleTask"
            android:exported="true">

            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>

        </activity>

        <!-- Background Location Service -->
        <service
            android:name=".LocationService"
            android:enabled="true"
            android:exported="false"
            android:foregroundServiceType="location" />

    </application>

</manifest>
```

## Permission Descriptions

### Location Permissions:
- **ACCESS_FINE_LOCATION**: Precise location (GPS)
- **ACCESS_COARSE_LOCATION**: Approximate location (Network)
- **ACCESS_BACKGROUND_LOCATION**: Location when app is in background (Android 10+)

### SMS Permissions:
- **SEND_SMS**: Send SMS messages
- **READ_SMS**: Read SMS messages (optional)
- **RECEIVE_SMS**: Receive SMS messages (optional)

### Notification Permissions:
- **POST_NOTIFICATIONS**: Show notifications (Android 13+)

### Other Permissions:
- **INTERNET**: Network access for Supabase
- **ACCESS_NETWORK_STATE**: Check network connectivity
- **WAKE_LOCK**: Keep device awake for background tasks
- **FOREGROUND_SERVICE**: Run background services
- **FOREGROUND_SERVICE_LOCATION**: Specifically for location tracking

## Runtime Permission Requests

These permissions require runtime requests (handled by Capacitor plugins):

1. **Location** - Requested by `@capacitor/geolocation`
2. **SMS** - Requested by `@capacitor-community/sms`
3. **Notifications** - Requested by `@capacitor/local-notifications`

## Testing Permissions

### Check if permission is granted:
```typescript
import { Geolocation } from '@capacitor/geolocation';

const checkPermissions = async () => {
  const permission = await Geolocation.checkPermissions();
  console.log('Location permission:', permission.location);
};
```

### Request permission:
```typescript
const requestPermissions = async () => {
  const permission = await Geolocation.requestPermissions();
  console.log('Permission granted:', permission.location === 'granted');
};
```

## Important Notes

1. **Background Location (Android 10+)**:
   - Must request foreground location first
   - Then request background location separately
   - Show clear explanation to user

2. **SMS Permissions**:
   - Considered "dangerous" permissions
   - User can revoke at any time
   - Always check before sending

3. **Android 13+ Notifications**:
   - Must request POST_NOTIFICATIONS permission
   - Required for all notifications

4. **Google Play Store**:
   - Must provide privacy policy
   - Explain why each permission is needed
   - May require additional review for SMS/Location

## Privacy Policy Requirements

When publishing to Google Play Store, you must:

1. Create a privacy policy explaining:
   - What data you collect (location, SMS)
   - Why you collect it (family safety)
   - How you use it (sharing with family)
   - How you protect it (encryption, Supabase)

2. Link privacy policy in:
   - Google Play Store listing
   - App settings
   - First-time user flow

## Best Practices

1. **Request permissions when needed** (not all at once)
2. **Explain why** before requesting
3. **Handle denials gracefully**
4. **Provide alternative features** if permission denied
5. **Allow users to change** permissions in settings

---

**After adding permissions, rebuild and sync:**
```bash
npm run build
npx cap sync android
npx cap open android
```
