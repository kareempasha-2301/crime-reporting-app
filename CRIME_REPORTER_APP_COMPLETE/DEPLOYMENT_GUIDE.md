# 🚀 Deployment Guide

Complete guide to deploying your Crime Reporter App.

---

## 📋 Table of Contents

1. [Web Demo Deployment](#web-demo-deployment)
2. [Flutter App Deployment](#flutter-app-deployment)
3. [Firebase Setup](#firebase-setup)
4. [App Store Deployment](#app-store-deployment)
5. [Testing](#testing)
6. [Monitoring](#monitoring)

---

## 🌐 Web Demo Deployment

The web demo is the easiest to deploy - no build process needed!

### Option 1: Any Web Server

**Step 1:** Upload files
```bash
cd web_demo
# Upload these files to your web server:
# - index.html
# - styles.css
# - app.js
# - translations.js
```

**Step 2:** Access via URL
```
https://yourwebsite.com/crime-reporter/
```

### Option 2: Netlify (Free)

**Step 1:** Create account at netlify.com

**Step 2:** Drag and drop
```
1. Go to https://app.netlify.com/drop
2. Drag the web_demo folder
3. Get instant URL: https://yourapp.netlify.app
```

**Step 3:** Custom domain (optional)
```
Settings → Domain management → Add custom domain
```

### Option 3: GitHub Pages (Free)

**Step 1:** Create GitHub repository

**Step 2:** Push files
```bash
cd web_demo
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/yourusername/crime-reporter.git
git push -u origin main
```

**Step 3:** Enable GitHub Pages
```
Repository → Settings → Pages
Source: main branch
Save
```

**Access:** `https://yourusername.github.io/crime-reporter/`

### Option 4: Firebase Hosting

```bash
cd web_demo

# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Initialize
firebase init hosting

# Deploy
firebase deploy
```

**Access:** `https://your-project.web.app`

---

## 📱 Flutter App Deployment

### Prerequisites Checklist

```
□ Flutter SDK installed (3.0+)
□ Android Studio / Xcode installed
□ Firebase project created
□ google-services.json obtained
□ Package name decided (com.yourcompany.crimereporter)
□ App icon prepared (1024x1024 PNG)
```

### Step 1: Firebase Setup

See [Firebase Setup](#firebase-setup) section below.

### Step 2: Update Package Name

**For Android:**

1. Edit `android/app/build.gradle`:
```gradle
defaultConfig {
    applicationId "com.yourcompany.crimereporter"
    // ...
}
```

2. Update `AndroidManifest.xml`:
```xml
<manifest package="com.yourcompany.crimereporter">
```

3. Rename folders:
```bash
# Rename package folders
mv android/app/src/main/kotlin/com/example/rural_crime_reporter \
   android/app/src/main/kotlin/com/yourcompany/crimereporter
```

4. Update Firebase project with new package name

**For iOS:**

1. Open `ios/Runner.xcworkspace` in Xcode
2. Select Runner → General
3. Change Bundle Identifier: `com.yourcompany.crimereporter`

### Step 3: Update App Name

**Android:**
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<application android:label="Crime Reporter">
```

**iOS:**
Edit `ios/Runner/Info.plist`:
```xml
<key>CFBundleName</key>
<string>Crime Reporter</string>
```

### Step 4: Add App Icon

**Use this tool:** https://www.appicon.co/

1. Upload your 1024x1024 icon
2. Download generated assets
3. Replace:
   - Android: `android/app/src/main/res/mipmap-*`
   - iOS: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

### Step 5: Build Release Version

**For Android:**

```bash
# Clean previous builds
flutter clean
flutter pub get

# Build APK
flutter build apk --release

# Or build App Bundle (for Play Store)
flutter build appbundle --release
```

**Output locations:**
- APK: `build/app/outputs/flutter-apk/app-release.apk`
- Bundle: `build/app/outputs/bundle/release/app-release.aab`

**For iOS:**

```bash
# Build
flutter build ios --release

# Then open in Xcode:
open ios/Runner.xcworkspace

# Archive and submit via Xcode
```

### Step 6: Test Release Build

**Android:**
```bash
# Install on device
adb install build/app/outputs/flutter-apk/app-release.apk

# Or
flutter install --release
```

**iOS:**
Test via TestFlight before public release

---

## 🔥 Firebase Setup

Complete Firebase configuration for production.

### Step 1: Create Project

1. Go to https://console.firebase.google.com/
2. Click "Add project"
3. Name: "Crime Reporter Production"
4. Enable Google Analytics (recommended)
5. Click "Create project"

### Step 2: Add Android App

1. Click Android icon
2. Package name: `com.yourcompany.crimereporter`
3. Download `google-services.json`
4. Place in `flutter_app/android/app/`
5. Follow setup instructions

### Step 3: Add iOS App (if needed)

1. Click iOS icon
2. Bundle ID: `com.yourcompany.crimereporter`
3. Download `GoogleService-Info.plist`
4. Add to Xcode project

### Step 4: Enable Services

**Authentication:**
```
1. Authentication → Get started
2. Sign-in method → Email/Password
3. Enable and Save
```

**Firestore:**
```
1. Firestore Database → Create database
2. Start in production mode
3. Choose location (closest to users)
4. Enable
```

**Storage:**
```
1. Storage → Get started
2. Start in production mode
3. Done
```

### Step 5: Security Rules

**Firestore Rules:**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }

    // Crime reports collection
    match /crime_reports/{reportId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null &&
                       request.resource.data.reportedBy == request.auth.uid;
      allow update: if request.auth != null;
      allow delete: if request.auth != null &&
                       (resource.data.reportedBy == request.auth.uid ||
                        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin');
    }
  }
}
```

**Storage Rules:**
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /crime_images/{imageId} {
      // Allow read if authenticated
      allow read: if request.auth != null;

      // Allow write if authenticated and image is valid
      allow write: if request.auth != null &&
                      request.resource.size < 5 * 1024 * 1024 &&
                      request.resource.contentType.matches('image/.*');
    }
  }
}
```

### Step 6: Create Admin Users

1. Register a user normally in the app
2. Go to Firestore Console
3. Find the user in `users` collection
4. Add field: `role: "admin"`
5. Admin can now update report statuses

---

## 📲 App Store Deployment

### Google Play Store (Android)

**Prerequisites:**
```
□ Google Play Developer account ($25 one-time)
□ App Bundle (.aab file)
□ App icon (512x512)
□ Feature graphic (1024x500)
□ Screenshots (phone, tablet)
□ Privacy policy URL
```

**Steps:**

1. **Create App:**
   - Go to https://play.google.com/console
   - Create application
   - Fill app details

2. **Upload App Bundle:**
   - Production → Create new release
   - Upload `app-release.aab`
   - Add release notes

3. **Store Listing:**
   - App name: Crime Reporter
   - Short description (80 chars)
   - Full description (4000 chars)
   - Screenshots (2-8 images)
   - Icon (512x512)
   - Feature graphic (1024x500)

4. **Content Rating:**
   - Complete questionnaire
   - Get rating

5. **Pricing:**
   - Free (recommended)
   - Available countries

6. **Submit for Review:**
   - Review and submit
   - Wait 1-7 days for approval

### Apple App Store (iOS)

**Prerequisites:**
```
□ Apple Developer account ($99/year)
□ iOS device for testing
□ App Store Connect access
□ Screenshots for all device sizes
□ Privacy policy URL
```

**Steps:**

1. **App Store Connect:**
   - Create new app
   - Bundle ID: com.yourcompany.crimereporter
   - SKU: crimereporter

2. **Xcode:**
   - Open `ios/Runner.xcworkspace`
   - Product → Archive
   - Validate
   - Distribute to App Store

3. **App Information:**
   - Name, subtitle, description
   - Keywords
   - Screenshots
   - Privacy policy

4. **Submit for Review:**
   - Select build
   - Answer questions
   - Submit
   - Wait 1-3 days

---

## 🧪 Testing

### Pre-Deployment Testing

**Functional Testing:**
```
□ User registration works
□ Login/logout works
□ Password reset works
□ Language selection works
□ Crime reporting works
□ Photo upload works
□ GPS location works
□ Filtering works
□ Data persists correctly
```

**Device Testing:**
```
□ Test on Android phone
□ Test on Android tablet
□ Test on iOS phone (if applicable)
□ Test on different Android versions
□ Test with poor internet
□ Test offline (partial functionality)
```

**Security Testing:**
```
□ Authentication required for all actions
□ Users can't access others' data
□ Image upload size limits work
□ SQL injection prevented (N/A for Firebase)
□ XSS prevention works
```

### Beta Testing

**Android (Firebase App Distribution):**
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Upload APK
firebase appdistribution:distribute \
  build/app/outputs/flutter-apk/app-release.apk \
  --app YOUR_APP_ID \
  --groups "testers" \
  --release-notes "Beta version for testing"
```

**iOS (TestFlight):**
- Upload via Xcode
- Add internal testers
- Add external testers (after review)

---

## 📊 Monitoring

### Firebase Analytics

**Enable:**
```dart
// Already included in Firebase Core
// Automatic event tracking enabled
```

**Key Metrics to Track:**
- Daily active users
- Crime reports created
- Photo uploads
- Login/registration rate
- Crash-free users

### Crashlytics (Recommended)

**Add to pubspec.yaml:**
```yaml
firebase_crashlytics: ^3.4.8
```

**Initialize:**
```dart
await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
```

### Performance Monitoring

**Add to pubspec.yaml:**
```yaml
firebase_performance: ^0.9.3
```

**Monitor:**
- App startup time
- Screen rendering
- Network requests
- Custom traces

---

## 🔧 Post-Deployment

### Daily Tasks:
- Check Firebase quota usage
- Review new crime reports
- Monitor app crashes

### Weekly Tasks:
- Review user feedback
- Check analytics
- Update report statuses

### Monthly Tasks:
- Review security
- Check for updates
- Plan new features

---

## 💰 Cost Estimates

### Firebase (Blaze Plan - Pay as you go):

**Free Tier Included:**
- 50K Firestore reads/day
- 20K Firestore writes/day
- 5GB Storage
- 10K Auth verifications/month

**Estimated Monthly Cost:**
- **100 users:** $0 (free tier)
- **500 users:** $2-5
- **1,000 users:** $5-15
- **5,000 users:** $25-50

### App Stores:
- **Google Play:** $25 one-time
- **Apple Store:** $99/year

### Hosting (Web Demo):
- **Netlify/Vercel:** Free
- **Firebase Hosting:** Free (1GB)

---

## ✅ Deployment Checklist

```
□ Firebase project created
□ google-services.json added
□ Package name updated
□ App name customized
□ App icon added
□ Security rules configured
□ Admin users created
□ Release build tested
□ Privacy policy created
□ Store listings prepared
□ Screenshots taken
□ Beta testing completed
□ Final testing done
□ App submitted to store(s)
```

---

## 🆘 Troubleshooting

**Build fails:**
```bash
flutter clean
flutter pub get
flutter build apk --release
```

**Firebase not working:**
- Check google-services.json location
- Verify package name matches
- Check internet connection
- Review Firebase Console errors

**App crashes:**
- Enable Crashlytics
- Check Firebase Console logs
- Test on multiple devices

---

**Your app is ready to deploy! Choose web demo for quick deployment or Flutter app for full production use.** 🚀
