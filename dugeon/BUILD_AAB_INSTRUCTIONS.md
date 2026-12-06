# 🏗️ Build AAB untuk Google Play Store - Step by Step

## ✅ Prerequisites Check

Sebelum mulai, pastikan:
- [ ] Flutter SDK terinstall
- [ ] Android SDK terinstall
- [ ] Java JDK terinstall
- [ ] Internet connection available

Verifikasi dengan:
```bash
flutter doctor -v
```

## 🔐 STEP 1: Create Keystore (Hanya Sekali)

### Opsi A: Menggunakan Script (Windows)
```bash
# Double click file ini:
create_keystore.bat
```

### Opsi B: Manual Command
```bash
keytool -genkey -v -keystore android/app/dugeon-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias dugeon
```

Jawab pertanyaan:
```
Enter keystore password: [buat password kuat, CATAT!]
Re-enter new password: [ketik ulang password]

What is your first and last name?
  [Name]: John Doe

What is the name of your organizational unit?
  [Unit]: Development

What is the name of your organization?
  [Organization]: My Company

What is the name of your City or Locality?
  [City]: Jakarta

What is the name of your State or Province?
  [State]: DKI Jakarta

What is the two-letter country code for this unit?
  [Code]: ID

Is CN=..., OU=..., O=..., L=..., ST=..., C=... correct?
  [no]: yes

Enter key password for <dugeon>
	(RETURN if same as keystore password): [Enter saja atau buat password berbeda]
```

⚠️ **SANGAT PENTING**: 
- Simpan password di tempat AMAN!
- Backup file `.jks` di multiple locations
- Jika hilang, TIDAK BISA update app di Play Store!

## 🔧 STEP 2: Configure Key Properties

### A. Create key.properties file
```bash
copy android\app\key.properties.example android\app\key.properties
```

### B. Edit key.properties
Buka `android/app/key.properties` dan isi dengan password Anda:
```properties
storePassword=your_actual_store_password
keyPassword=your_actual_key_password
keyAlias=dugeon
storeFile=dugeon-release-key.jks
```

### C. Update build.gradle.kts

Edit `android/app/build.gradle.kts`, cari bagian `signingConfigs` dan uncomment:

**SEBELUM** (line ~37-50):
```kotlin
signingConfigs {
    create("release") {
        // For Google Play Store, you'll need to create a keystore
        // Run: keytool -genkey -v -keystore dugeon-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias dugeon
        // Then uncomment and configure:
        // storeFile = file("dugeon-release-key.jks")
        // storePassword = "your_store_password"
        // keyAlias = "dugeon"
        // keyPassword = "your_key_password"
        
        // For now, using debug signing (CHANGE THIS BEFORE PLAY STORE!)
        storeFile = signingConfigs.getByName("debug").storeFile
        storePassword = "android"
        keyAlias = "androiddebugkey"
        keyPassword = "android"
    }
}
```

**SESUDAH** (replace dengan ini):
```kotlin
signingConfigs {
    create("release") {
        // Load keystore from key.properties
        val keystorePropertiesFile = rootProject.file("app/key.properties")
        if (keystorePropertiesFile.exists()) {
            val keystoreProperties = Properties()
            keystoreProperties.load(FileInputStream(keystorePropertiesFile))
            
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
        } else {
            println("WARNING: key.properties not found! Using debug keystore.")
            storeFile = signingConfigs.getByName("debug").storeFile
            storePassword = "android"
            keyAlias = "androiddebugkey"
            keyPassword = "android"
        }
    }
}
```

**ATAU** langsung hardcode (less secure, only for testing):
```kotlin
signingConfigs {
    create("release") {
        storeFile = file("dugeon-release-key.jks")
        storePassword = "your_actual_password"
        keyAlias = "dugeon"
        keyPassword = "your_actual_password"
    }
}
```

## 🏗️ STEP 3: Build App Bundle

### Clean Build (Recommended)
```bash
cd c:\Users\User\Desktop\ordal-game\dugeon

# Clean previous builds
flutter clean

# Get dependencies
flutter pub get

# Build AAB
flutter build appbundle --release
```

### Build Output
```
✓ Built build\app\outputs\bundle\release\app-release.aab (XX.X MB)
```

File location:
```
c:\Users\User\Desktop\ordal-game\dugeon\build\app\outputs\bundle\release\app-release.aab
```

## ✅ STEP 4: Verify Build

### Check File Size
```bash
dir build\app\outputs\bundle\release\app-release.aab
```

Expected size: **15-25 MB**

### Test Install (Optional)
```bash
# Install dari AAB ke device
bundletool build-apks --bundle=build/app/outputs/bundle/release/app-release.aab --output=test.apks --mode=universal

bundletool install-apks --apks=test.apks
```

## 📦 STEP 5: Prepare for Upload

### A. Rename AAB (Optional)
```bash
copy build\app\outputs\bundle\release\app-release.aab DugeonOrdal-v1.0.0-release.aab
```

### B. Verify Signing
```bash
# Check if AAB is signed
jarsigner -verify -verbose -certs build\app\outputs\bundle\release\app-release.aab
```

Should show:
```
jar verified.
```

## 🚀 STEP 6: Upload to Play Console

1. Login ke [Google Play Console](https://play.google.com/console)
2. Select your app (atau create new)
3. Go to **Release** > **Production**
4. Click **Create new release**
5. Click **Upload** dan pilih `app-release.aab`
6. Fill **Release notes**:
   ```
   Initial Release - Version 1.0.0
   
   Features:
   - Fast and smooth WebView experience
   - Optimized performance
   - Secure HTTPS connection
   - Offline support
   
   What's New:
   - First release to Play Store
   ```
7. Click **Review release**
8. Click **Start rollout to Production**

## 🔄 STEP 7: Update Version (For Future Updates)

Edit `android/app/build.gradle.kts`:

```kotlin
defaultConfig {
    applicationId = "com.ordal.dugeon.games"
    minSdk = 21
    targetSdk = 34
    versionCode = 2        // Increment by 1 for each update
    versionName = "1.0.1"  // Update version number
    multiDexEnabled = true
}
```

Build ulang:
```bash
flutter clean
flutter pub get
flutter build appbundle --release
```

## 🐛 Troubleshooting

### Error: "Failed to read key from keystore"
**Solusi:**
- Pastikan password di `key.properties` benar
- Pastikan file `.jks` ada di `android/app/`
- Run `keytool -list -v -keystore android/app/dugeon-release-key.jks` untuk verify

### Error: "Execution failed for task ':app:signReleaseBundle'"
**Solusi:**
- Delete `build` folder
- Run `flutter clean`
- Build ulang

### Error: "SDK location not found"
**Solusi:**
- Set ANDROID_HOME environment variable
- Create `local.properties` di `android/` folder:
  ```
  sdk.dir=C:\\Users\\User\\AppData\\Local\\Android\\Sdk
  ```

### Warning: "App not signed with key"
**Solusi:**
- Pastikan `signingConfigs` di build.gradle.kts sudah benar
- Pastikan menggunakan release signing, bukan debug

### Error: "Version code XX has already been used"
**Solusi:**
- Increment `versionCode` di build.gradle.kts
- Harus lebih tinggi dari versi sebelumnya

### AAB too large (>150 MB)
**Solusi:**
- Already optimized dengan ProGuard
- Remove unused assets dari `assets/` folder
- Compress images
- Split by ABI (already configured)

## 📋 Build Checklist

Sebelum upload ke Play Store:

- [ ] Keystore created dan backed up
- [ ] key.properties configured dengan password benar
- [ ] build.gradle.kts updated dengan signingConfigs
- [ ] versionCode dan versionName set correctly
- [ ] App tested di real device
- [ ] No critical bugs
- [ ] Privacy policy URL ready
- [ ] Store listing completed
- [ ] Screenshots prepared
- [ ] Feature graphic ready
- [ ] AAB built successfully
- [ ] AAB signed with release key
- [ ] AAB size < 150 MB

## 🔑 Important Files

**COMMIT TO GIT:**
- ✅ `android/app/key.properties.example`
- ✅ `android/app/build.gradle.kts`
- ✅ `lib/main.dart`

**NEVER COMMIT:**
- ❌ `android/app/dugeon-release-key.jks`
- ❌ `android/app/key.properties`
- ❌ `android/app/*.keystore`
- ❌ Passwords

**BACKUP SECURELY:**
- 💾 `android/app/dugeon-release-key.jks`
- 💾 Password dari keystore
- 💾 `key.properties` file

## 📊 Build Commands Reference

```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Build AAB (Play Store)
flutter build appbundle --release

# Build APK (testing only)
flutter build apk --release --split-per-abi

# Analyze bundle size
flutter build appbundle --analyze-size

# Run app in release mode
flutter run --release

# Check for issues
flutter analyze

# Update dependencies
flutter pub upgrade
```

## 📱 Expected File Sizes

| File | Size | Notes |
|------|------|-------|
| AAB (App Bundle) | 15-25 MB | Uploaded to Play Store |
| APK arm64-v8a | ~18 MB | For testing |
| APK armeabi-v7a | ~15 MB | For testing |

## 🎯 Next Steps After Upload

1. **Review Status**: Wait for Google review (1-7 days)
2. **Monitor**: Check crash reports dan ANRs
3. **Respond**: Reply to user reviews
4. **Update**: Release updates regularly

## 📧 Support Resources

- [Flutter Deployment Docs](https://docs.flutter.dev/deployment/android)
- [Play Console Help](https://support.google.com/googleplay/android-developer)
- [App Signing Guide](https://developer.android.com/studio/publish/app-signing)
- [AAB Format](https://developer.android.com/guide/app-bundle)

---

## ⚡ Quick Start (All Steps)

```bash
# 1. Create keystore (once)
keytool -genkey -v -keystore android/app/dugeon-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias dugeon

# 2. Create key.properties
copy android\app\key.properties.example android\app\key.properties
# Edit key.properties dengan password Anda

# 3. Build AAB
flutter clean
flutter pub get
flutter build appbundle --release

# 4. Upload
# File: build\app\outputs\bundle\release\app-release.aab
# Upload ke Google Play Console
```

Good luck! 🚀🎮
