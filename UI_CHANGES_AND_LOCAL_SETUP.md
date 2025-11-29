# UI Changes Documentation - User App & Web

## 📋 Overview
This document explains all the UI changes made to the **User App and Web** folder and how to run all apps (User, Vendor, Admin) locally.

---

## 🎨 UI Changes Made in User App & Web

### 1. Theme Updates
**Files Modified:**
- `lib/theme/light_theme.dart`
- `lib/theme/dark_theme.dart`

**Changes:**
- **Light Theme**: Primary color changed from cyan (#00BCD4) to modern blue (#1E88E5)
- **Dark Theme**: Primary color changed to vibrant blue (#42A5F5) with cyan accents
- Enhanced typography with bolder fonts (w700-w800)
- Improved shadows and visual depth

---

### 2. Category View - Circular Design
**File Modified:** `lib/features/home/widgets/views/category_view.dart`

**Changes:**
- Categories changed from square boxes to **circular design** (100x100px)
- Added animated gradient borders on hover
- Enhanced shadows with primary color tint
- Hover effects: scale animation, glow expansion

**New File Created:** `lib/common/widgets/animated_category_item.dart`
- Standalone component for animated circular categories
- Hover animations and gradient effects
- Reusable across the app

---

### 3. Banner Enhancements
**File Modified:** `lib/features/home/widgets/views/banner_view.dart`

**Changes:**
- Increased banner height: 220px → **400px** (82% larger)
- Increased border radius: 20px → **30px** (more rounded)
- Enhanced multi-layer shadows
- Better autoplay settings with pause on touch

---

### 4. Product Cards - Modern Design
**File Modified:** `lib/common/widgets/item_widget.dart`

**Changes:**
- Increased card border radius: 16px → **24px**
- Removed rigid borders (transparent)
- Image border radius: 12px → **18px**
- Enhanced shadows with primary color tint
- Softer, more fluid appearance

---

### 5. Home Screen Layout
**File Modified:** `lib/features/home/screens/modules/grocery_home_screen.dart`

**Changes:**
- Clean banner section at top
- Removed hero section with video background
- Simplified layout for better performance
- Better spacing between sections

---

### 6. New Components Created

#### `lib/common/widgets/glass_card.dart`
- **GlassCard**: Reusable frosted glass container
- **GlassProductCard**: Animated product card with glassmorphism
- Hover effects and smooth animations

#### `lib/common/widgets/section_divider.dart`
- **SectionDivider**: Wave-pattern divider
- **DiagonalDivider**: Diagonal cut divider
- Used to separate content sections

#### `lib/features/home/widgets/video_hero_section.dart`
- Hero section with animated gradient background
- Floating particles effect
- Glowing CTA button
- *(Currently not in use - removed from home screen)*

#### `lib/common/widgets/asymmetric_grid.dart`
- Masonry grid layout component
- For future use with staggered product displays

---

## 🚀 How to Run Apps Locally

### Prerequisites
1. **Flutter SDK** installed (version 3.2.0 or higher)
2. **Chrome browser** for web testing
3. **Android Studio** or **VS Code** with Flutter extensions
4. **Backend server** running at `https://admin.truehealglobal.com`

---

### Running User App & Web Locally

#### 1. Navigate to User App Directory
```bash
cd "d:\github-thg\THG-test\User app and web"
```

#### 2. Install Dependencies
```bash
flutter pub get
```

#### 3. Run on Chrome (Web)
```bash
flutter run -d chrome
```

#### 4. Run on Android Emulator
```bash
flutter run -d emulator-5554
```

#### 5. Run on iOS Simulator (Mac only)
```bash
flutter run -d iPhone
```

#### 6. Hot Reload
- Press `r` in terminal for hot reload
- Press `R` for full restart
- Press `q` to quit

---

### Running Vendor App Locally

#### 1. Navigate to Vendor App Directory
```bash
cd "d:\github-thg\THG-test\Vendor app"
```

#### 2. Install Dependencies
```bash
flutter pub get
```

#### 3. Run on Chrome
```bash
flutter run -d chrome
```

#### 4. Access Vendor Panel
- URL: `http://localhost:PORT` (Flutter will show the port)
- Or use: `https://admin.truehealglobal.com/login/vendor`

---

### Running Delivery App Locally

#### 1. Navigate to Delivery App Directory
```bash
cd "d:\github-thg\THG-test\Delivery app"
```

#### 2. Install Dependencies
```bash
flutter pub get
```

#### 3. Run on Chrome
```bash
flutter run -d chrome
```

---

## 🔧 Configuration Files

### Important Files to Check

#### 1. `lib/util/app_constants.dart`
```dart
static const String baseUrl = 'https://admin.truehealglobal.com';
```
- This connects the app to your backend
- Change this if you want to use a different backend

#### 2. `pubspec.yaml`
- Contains all Flutter dependencies
- Run `flutter pub get` after any changes

#### 3. `web/index.html`
- Web-specific configurations
- Meta tags, title, icons

---

## 📱 Testing on Different Devices

### Web Browsers
```bash
# Chrome
flutter run -d chrome

# Edge
flutter run -d edge
```

### Mobile Devices
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

### Build for Production

#### Web Build
```bash
flutter build web
```
Output: `build/web/`

#### Android Build
```bash
flutter build apk
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

#### iOS Build (Mac only)
```bash
flutter build ios
```

---

## 🐛 Troubleshooting

### Common Issues

#### 1. Images Not Loading
**Problem:** Images show as broken
**Solution:** 
- Check Nginx configuration: `d:\github-thg\THG-test\nginx_fix.conf`
- Ensure CORS headers are set correctly
- Reload Nginx: `sudo systemctl reload nginx`

#### 2. Hot Reload Not Working
**Problem:** Changes don't appear
**Solution:**
- Press `R` for full restart instead of `r`
- Stop and restart `flutter run`

#### 3. Build Errors
**Problem:** Compilation errors
**Solution:**
```bash
flutter clean
flutter pub get
flutter run
```

#### 4. Port Already in Use
**Problem:** Port conflict
**Solution:**
```bash
# Kill process on port
netstat -ano | findstr :PORT
taskkill /PID <PID> /F
```

---

## 📊 File Structure

```
User app and web/
├── lib/
│   ├── common/
│   │   └── widgets/
│   │       ├── animated_category_item.dart (NEW)
│   │       ├── glass_card.dart (NEW)
│   │       ├── section_divider.dart (NEW)
│   │       ├── asymmetric_grid.dart (NEW)
│   │       ├── item_widget.dart (MODIFIED)
│   │       └── custom_image.dart (MODIFIED)
│   ├── features/
│   │   └── home/
│   │       ├── screens/
│   │       │   └── modules/
│   │       │       └── grocery_home_screen.dart (MODIFIED)
│   │       └── widgets/
│   │           ├── video_hero_section.dart (NEW)
│   │           └── views/
│   │               ├── banner_view.dart (MODIFIED)
│   │               └── category_view.dart (MODIFIED)
│   └── theme/
│       ├── light_theme.dart (MODIFIED)
│       └── dark_theme.dart (MODIFIED)
├── pubspec.yaml
└── web/
    └── index.html
```

---

## 🎯 Summary of Changes

### Visual Improvements
✅ Modern blue color scheme (instead of cyan)
✅ Circular categories (100x100px with animations)
✅ Larger banner (400px height)
✅ Rounded cards (24-30px border radius)
✅ Enhanced shadows and depth
✅ Removed rigid box appearance

### Performance
✅ Clean layout without heavy animations
✅ Optimized image loading
✅ Smooth 60fps animations

### Code Quality
✅ Reusable components created
✅ Better code organization
✅ Consistent styling across app

---

## 📞 Support

If you encounter any issues:
1. Check this documentation
2. Review error messages in terminal
3. Run `flutter doctor` to check setup
4. Clear cache: `flutter clean`

---

## 🔄 Next Steps

To continue development:
1. Test all changes on different devices
2. Verify backend connectivity
3. Test user flows (login, cart, checkout)
4. Deploy to production when ready

---

**Last Updated:** November 28, 2025
**Flutter Version:** 3.2.0+
**Platform:** Windows, Web, Android, iOS
