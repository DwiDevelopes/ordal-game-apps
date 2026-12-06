# 📱 Google Play Store - Panduan Lengkap

Aplikasi sudah disiapkan untuk Google Play Store dengan konfigurasi TWA (Trusted Web Activity) style.

## 🔐 LANGKAH 1: Buat Keystore (Signing Key)

### Otomatis (Windows):
```powershell
# Double click atau run:
create_keystore.bat
```

### Manual (Semua OS):
```bash
keytool -genkey -v -keystore android/app/dugeon-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias dugeon
```

Isi informasi yang diminta:
- **Keystore password**: Buat password kuat (catat!)
- **Key password**: Bisa sama atau berbeda (catat!)
- **First and last name**: Nama lengkap atau nama perusahaan
- **Organizational unit**: Tim/divisi (misal: Development)
- **Organization**: Nama perusahaan
- **City**: Kota
- **State**: Provinsi
- **Country code**: ID (untuk Indonesia)

⚠️ **PENTING**: Simpan password di tempat aman! Jika hilang, tidak bisa update app di Play Store!

## 🔧 LANGKAH 2: Konfigurasi Key Properties

1. Copy file template:
```bash
copy android\app\key.properties.example android\app\key.properties
```

2. Edit `android/app/key.properties` dengan password Anda:
```properties
storePassword=your_actual_password
keyPassword=your_actual_key_password
keyAlias=dugeon
storeFile=dugeon-release-key.jks
```

3. **JANGAN commit key.properties ke Git!** (sudah ada di .gitignore)

## 🛠️ LANGKAH 3: Update Build Configuration

Edit `android/app/build.gradle.kts`:

```kotlin
// Uncomment dan sesuaikan bagian ini:
signingConfigs {
    create("release") {
        // Load keystore properties
        val keystorePropertiesFile = rootProject.file("app/key.properties")
        val keystoreProperties = Properties()
        if (keystorePropertiesFile.exists()) {
            keystoreProperties.load(FileInputStream(keystorePropertiesFile))
            
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
        }
    }
}
```

**ATAU** langsung hardcode di build.gradle.kts (tidak recommended untuk production):
```kotlin
signingConfigs {
    create("release") {
        storeFile = file("dugeon-release-key.jks")
        storePassword = "your_password"
        keyAlias = "dugeon"
        keyPassword = "your_password"
    }
}
```

## 📦 LANGKAH 4: Build AAB untuk Play Store

Google Play Store mengharuskan format **AAB (Android App Bundle)**, bukan APK.

```bash
# Build App Bundle
flutter build appbundle --release

# Output file:
# build/app/outputs/bundle/release/app-release.aab
```

### Verifikasi Build:
```bash
# Check size
ls -lh build/app/outputs/bundle/release/app-release.aab

# Analyze bundle
bundletool build-apks --bundle=build/app/outputs/bundle/release/app-release.aab --output=app.apks --mode=universal
```

## 📝 LANGKAH 5: Siapkan Store Listing

### A. App Information
- **App name**: Dungeon Ordal Games
- **Short description**: (Maks 80 karakter)
  ```
  Play Dungeon Ordal - Epic RPG adventure game in your browser!
  ```
- **Full description**: (Maks 4000 karakter)
  ```
  Dungeon Ordal Games - Immersive RPG Experience
  
  Dive into the epic world of Dungeon Ordal! Battle monsters, 
  collect treasures, and become the ultimate hero.
  
  Features:
  • Engaging gameplay
  • Beautiful graphics
  • Regular updates
  • Free to play
  
  Download now and start your adventure!
  ```

### B. Graphics Assets (Required)

Siapkan gambar dengan ukuran berikut:

1. **App Icon** (512 x 512 px)
   - Format: PNG 32-bit
   - Transparent background
   - Sudah ada: `assets/icon/icon.png` (resize ke 512x512)

2. **Feature Graphic** (1024 x 500 px)
   - Format: PNG or JPEG
   - Banner untuk store listing
   - Buat di Canva/Photoshop

3. **Screenshots** (Minimal 2, Maks 8)
   - Phone: 320-3840 px wide
   - Ambil screenshot dari aplikasi running
   - Tools: Android Studio > Running Devices > Screenshot

4. **Promo Video** (Optional)
   - YouTube link
   - Maks 2 menit

### C. Categorization
- **Category**: Games > Role Playing (atau sesuai game type)
- **Tags**: RPG, Adventure, Dungeon, Fantasy
- **Content rating**: Complete questionnaire
- **Target audience**: 12+ (atau sesuai konten)

## 🔒 LANGKAH 6: Privacy & Compliance

### A. Privacy Policy (REQUIRED!)
Buat privacy policy dan host online. Template:

```
Privacy Policy for Dungeon Ordal Games

Last updated: [Date]

This app ("Dungeon Ordal Games") does not collect, store, or share 
any personal information from users.

Data Storage:
- Local storage only for app preferences
- No data transmitted to external servers
- No third-party tracking

Web Content:
- This app displays web content from dugeonordalgames.pages.dev
- Please refer to the website's privacy policy for web-specific data handling

Contact:
[Your Email]
```

Host di:
- GitHub Pages (gratis)
- Google Sites (gratis)
- Your own website

### B. App Content Questionnaire
Complete di Play Console:
- Violence level
- Sexual content
- Language
- Controlled substances
- Gambling
- etc.

### C. Data Safety Section
Deklarasikan data yang dikumpulkan:
```
✓ No data collected
OR
✓ Location (if using GPS)
✓ Files and media (if file access)
✓ Camera (if camera permission used)
```

## 🚀 LANGKAH 7: Upload ke Play Console

### A. Create App
1. Login ke [Google Play Console](https://play.google.com/console)
2. Click "Create app"
3. Fill app details:
   - App name: Dungeon Ordal Games
   - Language: English (atau Bahasa Indonesia)
   - Type: App
   - Free/Paid: Free

### B. Store Listing
1. Go to "Store presence" > "Main store listing"
2. Upload graphics assets
3. Fill all required fields
4. Save

### C. App Content
1. Complete Privacy policy
2. Complete Content rating questionnaire
3. Complete Target audience
4. Complete Data safety
5. Complete News apps (if applicable)

### D. Create Release
1. Go to "Release" > "Production"
2. Click "Create new release"
3. Upload `app-release.aab`
4. Fill release notes:
   ```
   Initial release - v1.0.0
   
   - Smooth gameplay experience
   - Optimized performance
   - Bug fixes and improvements
   ```
5. Set rollout percentage (100% atau staged)
6. Review and roll out

## ✅ LANGKAH 8: Pre-launch Checklist

Sebelum submit, pastikan:

- [ ] AAB signed dengan release key
- [ ] All store listing fields filled
- [ ] Privacy policy URL added
- [ ] Screenshots uploaded (min 2)
- [ ] Feature graphic uploaded
- [ ] App icon uploaded (512x512)
- [ ] Content rating completed
- [ ] Data safety completed
- [ ] Target audience set
- [ ] App tested on multiple devices
- [ ] No critical bugs
- [ ] Version code = 1
- [ ] Version name = 1.0.0

## 🧪 LANGKAH 9: Testing

### Internal Testing (Recommended)
1. Create internal testing track
2. Add testers (email addresses)
3. Upload AAB
4. Testers receive link
5. Collect feedback
6. Fix issues
7. Move to production

### Closed Testing (Optional)
- Wider testing group
- Google Play manages invites

### Open Testing (Optional)
- Public beta
- Anyone can join

## 📊 LANGKAH 10: Post-Release

### Monitor:
- Crash reports
- ANRs (App Not Responding)
- User reviews
- Install stats

### Respond to:
- User reviews (reply within 7 days)
- Crash reports
- Policy violations (if any)

### Update:
```bash
# Increment version
# Edit android/app/build.gradle.kts:
versionCode = 2
versionName = "1.0.1"

# Build new AAB
flutter build appbundle --release

# Upload to Play Console > Create new release
```

## 🔑 Keystore Backup

**SANGAT PENTING!**

1. Backup keystore file:
   ```
   android/app/dugeon-release-key.jks
   ```

2. Backup key.properties:
   ```
   android/app/key.properties
   ```

3. Simpan di:
   - External hard drive
   - Cloud storage (encrypted)
   - Password manager (untuk passwords)
   
⚠️ **Jika kehilangan keystore, Anda tidak bisa update app di Play Store!**

## 🛠️ Troubleshooting

### Error: "App not signed"
- Pastikan signingConfigs dikonfigurasi dengan benar
- Cek key.properties file exists dan berisi password yang benar

### Error: "Duplicate entries"
- Run `flutter clean`
- Delete `build` folder
- Build ulang

### Error: "Version code too low"
- Increment versionCode di build.gradle.kts

### Error: "Bundle size too large"
- Split by ABI (sudah dikonfigurasi)
- Remove unused assets
- Optimize images

### Review Rejected
- Read rejection reason carefully
- Fix issues
- Update store listing
- Resubmit

## 📧 Support

Jika ada masalah:
1. Check [Play Console Help](https://support.google.com/googleplay/android-developer)
2. Check [Flutter documentation](https://docs.flutter.dev/deployment/android)
3. Stack Overflow
4. Flutter Discord/Reddit

## 🎯 Quick Command Reference

```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Build AAB (Play Store)
flutter build appbundle --release

# Build APK (testing)
flutter build apk --release --split-per-abi

# Check app size
flutter build appbundle --analyze-size

# Run on device
flutter run --release
```

## 📱 Minimum Requirements

- Google Play Console account ($25 one-time fee)
- Developer account verified
- Payment profile set up
- Valid privacy policy URL
- App complies with Play Store policies

---

Good luck with your Play Store submission! 🚀🎮
