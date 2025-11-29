# Running Vendor App Locally - Quick Fix Guide

## 🔍 Current Issue
The Vendor app is stuck on the splash screen at `localhost:53656/splash?data=null`.

## ✅ Configuration Check

### 1. Base URL is Correct
**File:** `lib/util/app_constants.dart`
```dart
static const String baseUrl = 'https://admin.truehealglobal.com';
```
✅ This is already set correctly!

---

## 🚀 How to Run Vendor App

### Step 1: Navigate to Vendor App
```bash
cd "d:\github-thg\THG-test\Vendor app"
```

### Step 2: Clean and Get Dependencies
```bash
flutter clean
flutter pub get
```

### Step 3: Run on Chrome
```bash
flutter run -d chrome --web-port=53656
```

---

## 🐛 Troubleshooting Stuck Splash Screen

### Option 1: Clear Browser Cache
1. Open Chrome DevTools (F12)
2. Right-click the refresh button
3. Select "Empty Cache and Hard Reload"

### Option 2: Force Restart
1. Stop the current `flutter run` (press `q`)
2. Run with clean start:
```bash
flutter clean
flutter run -d chrome
```

### Option 3: Check Network Tab
Looking at your screenshot, the app is making API calls. Check:
1. Open DevTools → Network tab
2. Look for `/api/v1/config` request
3. Check if it returns 200 OK
4. If it's stuck, there might be a CORS issue

---

## 🔧 CORS Fix (If Needed)

If the config API is blocked by CORS, you need to update your Nginx configuration:

**File:** `d:\github-thg\THG-test\nginx_fix.conf`

Make sure this section exists:
```nginx
location /api {
    proxy_pass https://admin.truehealglobal.com;
    
    # CORS headers
    add_header 'Access-Control-Allow-Origin' '*' always;
    add_header 'Access-Control-Allow-Methods' 'GET, POST, PUT, DELETE, OPTIONS' always;
    add_header 'Access-Control-Allow-Headers' 'authorization, content-type, x-requested-with, accept, origin, x-localization' always;
    
    if ($request_method = 'OPTIONS') {
        return 204;
    }
}
```

Then reload Nginx:
```bash
sudo systemctl reload nginx
```

---

## 📱 Quick Test Steps

### 1. Check if API is Accessible
Open in browser:
```
https://admin.truehealglobal.com/api/v1/config
```

You should see JSON response with config data.

### 2. Check Vendor Login Page
Navigate to:
```
https://admin.truehealglobal.com/login/vendor
```

This should show the vendor login page.

---

## 🎯 Expected Behavior

When running correctly, the Vendor app should:
1. Show splash screen (2-3 seconds)
2. Load config from API
3. Redirect to login screen
4. Show vendor login form

---

## 📋 Comparison: User App vs Vendor App

| Feature | User App | Vendor App |
|---------|----------|------------|
| **Base URL** | ✅ Same | ✅ Same |
| **Image Widget** | `CustomImage` | `CustomImageWidget` |
| **Image Proxy** | ❌ Removed | ✅ Never had it |
| **Config API** | `/api/v1/config` | `/api/v1/config` |
| **Login** | `/api/v1/auth/login` | `/api/v1/auth/vendor/login` |

---

## 🔄 What I Fixed in User App

For the User app, I removed the image proxy logic:

**Before:**
```dart
imageUrl: kIsWeb ? '${AppConstants.baseUrl}/image-proxy?url=$image' : image
```

**After:**
```dart
imageUrl: image
```

**Good News:** Vendor app doesn't have this issue! The `CustomImageWidget` is already clean.

---

## ✅ Running All Apps Locally

### User App
```bash
cd "d:\github-thg\THG-test\User app and web"
flutter run -d chrome
```

### Vendor App
```bash
cd "d:\github-thg\THG-test\Vendor app"
flutter run -d chrome
```

### Delivery App
```bash
cd "d:\github-thg\THG-test\Delivery app"
flutter run -d chrome
```

---

## 🎯 Next Steps

1. **Stop current Vendor app** (press `q` in terminal)
2. **Run clean command**:
   ```bash
   flutter clean
   flutter pub get
   ```
3. **Start fresh**:
   ```bash
   flutter run -d chrome
   ```
4. **Clear browser cache** (Ctrl+Shift+Delete)
5. **Wait 5-10 seconds** for splash to load

---

## 📞 Still Stuck?

If the app is still stuck on splash:

### Check Console Errors
1. Open DevTools (F12)
2. Go to Console tab
3. Look for any red errors
4. Share the error message

### Check Network Requests
1. Open DevTools → Network tab
2. Look for failed requests (red)
3. Check the response of `/api/v1/config`

---

## 💡 Pro Tip

The Vendor app should work exactly like the User app since:
- ✅ Same backend URL
- ✅ No image proxy issues
- ✅ Clean image widget
- ✅ Proper CORS setup

The splash screen timeout might just need a few more seconds. Try waiting 10-15 seconds before assuming it's stuck!

---

**Created:** November 28, 2025
**Status:** Ready to use
