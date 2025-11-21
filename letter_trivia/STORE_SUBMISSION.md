# 📱 Store Submission Checklist

This document outlines the steps needed to submit **Letter Trivia** to the App Store and Google Play Store.

## ✅ Pre-Submission Checklist

### Code & Build
- [x] App name updated in all config files
- [x] App bundle ID configured (`com.lettertrivia.app`)
- [x] Version number set (`1.0.0+1` in `pubspec.yaml`)
- [x] Splash screen configured
- [x] App icons generated
- [x] All assets properly configured
- [ ] Test on physical devices (Android & iOS)
- [ ] Test on different screen sizes
- [ ] Verify all sound effects work
- [ ] Test game flow end-to-end

### Assets Needed

#### App Store (iOS)
- [ ] App icon (1024x1024 PNG, no transparency)
- [ ] Screenshots (required sizes):
  - iPhone 6.7" (1290x2796) - 3-10 screenshots
  - iPhone 6.5" (1242x2688) - optional
  - iPhone 5.5" (1242x2208) - optional
  - iPad Pro 12.9" (2048x2732) - optional
- [ ] App preview video (optional but recommended)
- [ ] Privacy policy URL (required for some categories)

#### Google Play Store (Android)
- [ ] App icon (512x512 PNG)
- [ ] Feature graphic (1024x500 PNG)
- [ ] Screenshots (minimum 2, recommended 8):
  - Phone: 16:9 or 9:16 aspect ratio
  - Tablet: 16:9 or 9:16 aspect ratio
- [ ] App preview video (optional)
- [ ] Privacy policy URL (required)

## 📋 App Store Submission (iOS)

### Prerequisites
1. **Apple Developer Account** ($99/year)
   - Sign up at: https://developer.apple.com/programs/
2. **Xcode** (latest version)
   - Install from Mac App Store
   - Run: `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`
   - Run: `sudo xcodebuild -runFirstLaunch`
3. **CocoaPods**
   ```bash
   sudo gem install cocoapods
   cd ios && pod install && cd ..
   ```

### Steps

1. **Build for Release**
   ```bash
   flutter build ios --release
   ```

2. **Open in Xcode**
   ```bash
   open ios/Runner.xcworkspace
   ```

3. **Configure Signing**
   - Select "Runner" in project navigator
   - Go to "Signing & Capabilities"
   - Select your team
   - Ensure bundle identifier is `com.lettertrivia.app`

4. **Archive**
   - Product → Archive
   - Wait for build to complete
   - Click "Distribute App"
   - Choose "App Store Connect"
   - Follow the wizard

5. **App Store Connect**
   - Go to: https://appstoreconnect.apple.com
   - Create new app
   - Fill in:
     - Name: "Letter Trivia"
     - Primary Language: English
     - Bundle ID: `com.lettertrivia.app`
     - SKU: `letter-trivia-001`
   - Add app information:
     - Category: Games → Trivia
     - Age Rating: 4+ (or appropriate)
     - Description: [Write compelling description]
     - Keywords: trivia, game, knowledge, quiz, letters
     - Support URL: [Your website/support]
     - Privacy Policy URL: [Required]
   - Upload screenshots and app preview
   - Submit for review

### App Store Listing Details

**App Name**: Letter Trivia  
**Subtitle**: Spin, Think, Score!  
**Description**:
```
Spin the wheel, test your knowledge! Letter Trivia is a fun, engaging trivia game where you answer questions based on random letters.

🎡 FEATURES:
• Spin wheel for random letter selection (A-Z)
• Multiple difficulty levels (Easy, Medium, Hard, Genius)
• Progressive scoring system
• Beautiful, kid-friendly interface
• Sound effects and celebrations
• No ads, no in-app purchases

🎯 HOW TO PLAY:
1. Spin the wheel to get a random letter
2. Choose your difficulty level
3. Answer questions based on the letter
4. Earn points and advance through stages
5. Unlock Genius mode for challenging riddles!

Perfect for kids and adults who love trivia and word games!
```

**Keywords**: trivia,game,knowledge,quiz,letters,word,education,fun,kids

## 📋 Google Play Store Submission (Android)

### Prerequisites
1. **Google Play Developer Account** ($25 one-time fee)
   - Sign up at: https://play.google.com/console/signup
2. **Android Studio** (for signing)
   - Or use command line tools

### Steps

1. **Create Keystore** (if not exists)
   ```bash
   keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
   - Save the password securely!

2. **Configure Signing**
   - Create `android/key.properties`:
   ```properties
   storePassword=<your-keystore-password>
   keyPassword=<your-key-password>
   keyAlias=upload
   storeFile=<path-to-keystore>
   ```
   - Update `android/app/build.gradle.kts` to use signing config

3. **Build App Bundle**
   ```bash
   flutter build appbundle --release
   ```
   - Output: `build/app/outputs/bundle/release/app-release.aab`

4. **Google Play Console**
   - Go to: https://play.google.com/console
   - Create new app
   - Fill in:
     - App name: "Letter Trivia"
     - Default language: English
     - App or game: Game
     - Free or paid: Free
   - Complete store listing:
     - Short description: "Spin the wheel, test your knowledge!"
     - Full description: [Use same as App Store]
     - Graphics: Upload screenshots, feature graphic, icon
     - Category: Games → Trivia
     - Content rating: Complete questionnaire
   - Upload APK/AAB in "Production" track
   - Complete content rating questionnaire
   - Submit for review

### Play Store Listing Details

**App Name**: Letter Trivia  
**Short Description**: Spin the wheel, test your knowledge!  
**Full Description**: [Same as App Store description]

## 🔒 Privacy Policy

You'll need a privacy policy URL. Create a simple one covering:
- What data you collect (if any)
- How you use it
- Third-party services (Google Fonts, etc.)
- User rights

You can use:
- GitHub Pages (free)
- Simple HTML page
- Privacy policy generators

## 📸 Screenshot Guidelines

### Tips for Great Screenshots
1. Show the spin wheel prominently
2. Display different difficulty levels
3. Show the scoring/progress system
4. Include the home screen
5. Show confetti celebration
6. Use consistent branding/colors

### Tools
- Use iOS Simulator or Android Emulator
- Take screenshots at key moments
- Edit if needed (add text overlays, frames)

## ⏱️ Timeline

- **App Store Review**: 1-3 days typically
- **Play Store Review**: 1-7 days typically
- **First submission**: May take longer due to initial setup

## 🐛 Common Issues

### iOS
- **Code signing errors**: Ensure team is selected in Xcode
- **Missing icons**: Run `flutter pub run flutter_launcher_icons`
- **CocoaPods issues**: Run `cd ios && pod install`

### Android
- **Signing errors**: Verify `key.properties` is correct
- **Version code conflicts**: Increment in `pubspec.yaml`
- **Missing permissions**: Check `AndroidManifest.xml`

## 📞 Support

If you encounter issues:
1. Check Flutter documentation
2. Review store-specific guidelines
3. Check error messages carefully
4. Test on physical devices

---

**Good luck with your submission! 🚀**

