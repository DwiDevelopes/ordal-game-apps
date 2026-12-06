# Instruksi Build Aplikasi WebView - Dungeon Ordal Games

## ✅ Aplikasi Sudah Siap!

Aplikasi webview telah dibuat dengan fitur:
- ✨ Ringan dan smooth performance
- 🌐 Full internet access
- 📁 File access permissions
- 🎨 Custom loading animation
- 🔄 Reload dan Home button
- ⬅️ Back navigation support
- 📱 Responsive untuk semua orientasi

## 🛠️ Setup Android SDK (Jika Belum Ada)

### Opsi 1: Install Android Studio (Recommended)
1. Download Android Studio dari: https://developer.android.com/studio
2. Install dan buka Android Studio
3. Buka: `Tools > SDK Manager`
4. Install:
   - Android SDK Platform 34 (atau versi terbaru)
   - Android SDK Build-Tools
   - Android SDK Platform-Tools
   - Android SDK Command-line Tools
5. Set environment variable `ANDROID_HOME`:
   ```powershell
   # Tambahkan ke System Environment Variables
   ANDROID_HOME = C:\Users\User\AppData\Local\Android\Sdk
   
   # Tambahkan ke PATH:
   %ANDROID_HOME%\platform-tools
   %ANDROID_HOME%\tools
   %ANDROID_HOME%\cmdline-tools\latest\bin
   ```

### Opsi 2: Install Command Line Tools Only
1. Download dari: https://developer.android.com/studio#command-tools
2. Extract ke: `C:\Android\cmdline-tools\latest\`
3. Set ANDROID_HOME environment variable
4. Run: `sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"`

### Verifikasi Installation
```powershell
flutter doctor -v
```

## 📱 Build APK

Setelah Android SDK terinstall:

### 1. Build APK Release (Split per ABI - Recommended, ukuran lebih kecil)
```powershell
cd "c:\Users\User\Desktop\ordal-game\dugeon"
flutter build apk --release --split-per-abi
```

Output files:
- `build\app\outputs\flutter-apk\app-armeabi-v7a-release.apk` (~15 MB)
- `build\app\outputs\flutter-apk\app-arm64-v8a-release.apk` (~18 MB)
- `build\app\outputs\flutter-apk\app-x86_64-release.apk` (~20 MB)

### 2. Build APK Fat (Single APK untuk semua device)
```powershell
flutter build apk --release
```

Output: `build\app\outputs\flutter-apk\app-release.apk` (~40 MB)

### 3. Build App Bundle (Untuk Google Play Store)
```powershell
flutter build appbundle --release
```

Output: `build\app\outputs\bundle\release\app-release.aab`

## 🧪 Testing di Emulator/Device

### Run di Debug Mode (Development)
```powershell
# Connect device atau start emulator
flutter devices

# Run app
flutter run
```

### Run di Release Mode (Test Performance)
```powershell
flutter run --release
```

## 📦 Optimasi yang Sudah Diterapkan

### Performance
- ✅ Hardware acceleration enabled
- ✅ WebView caching enabled
- ✅ Smooth loading animations
- ✅ Lazy loading content
- ✅ Efficient memory management

### Size Optimization
- ✅ ProGuard enabled (code shrinking)
- ✅ Resource shrinking
- ✅ Split APK per ABI
- ✅ Minified release builds
- ✅ Compressed resources

### Security & Permissions
- ✅ Internet permission
- ✅ File access (read/write)
- ✅ Camera permission (optional)
- ✅ Microphone permission (optional)
- ✅ Network state monitoring

## 🎨 Customize Icon

### Ganti Icon Aplikasi
1. Simpan icon PNG (512x512) di: `assets/icon/icon.png`
2. Untuk icon launcher Android:
   - Buka Android Studio
   - Klik kanan: `android/app/src/main/res`
   - Pilih: `New > Image Asset`
   - Upload icon dan generate

### Atau gunakan flutter_launcher_icons package:
```yaml
# Tambah di pubspec.yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/icon.png"
  adaptive_icon_background: "#000000"
  adaptive_icon_foreground: "assets/icon/icon.png"
```

Kemudian run:
```powershell
flutter pub get
flutter pub run flutter_launcher_icons
```

## 🔧 Troubleshooting

### Error: Gradle build failed
```powershell
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter build apk --release
```

### Error: SDK not found
- Pastikan ANDROID_HOME sudah di-set
- Restart PowerShell/CMD setelah set environment variable
- Cek dengan: `echo $env:ANDROID_HOME`

### APK tidak bisa install
- Enable "Install from Unknown Sources" di Android settings
- Pastikan APK architecture match dengan device
  - ARM64 untuk device modern (2017+)
  - ARMv7 untuk device lama
  - x86_64 untuk emulator

### WebView tidak load
- Pastikan internet tersambung
- Cek URL masih aktif: https://dugeonordalgames.pages.dev/
- Lihat error di logcat: `flutter logs`

## 📊 Expected APK Sizes

| Build Type | Size | Recommended For |
|------------|------|-----------------|
| arm64-v8a  | ~18 MB | Device modern (Recommended) |
| armeabi-v7a | ~15 MB | Device lama |
| x86_64 | ~20 MB | Emulator |
| Fat APK | ~40 MB | All devices (testing) |

## 🚀 Deploy ke Production

### Google Play Store
1. Build app bundle: `flutter build appbundle --release`
2. Sign dengan proper keystore (bukan debug key)
3. Upload .aab file ke Play Console

### Direct Distribution (APK)
1. Build split APK: `flutter build apk --split-per-abi --release`
2. Host APK files di website/server
3. Users download sesuai device type

## 📝 Notes

- Icon aplikasi: `assets/icon/icon.png`
- Loading screen: Smooth animation dengan SpinKit
- Color scheme: Deep purple (bisa diganti di `lib/main.dart`)
- Target URL: https://dugeonordalgames.pages.dev/
- Min SDK: Android 5.0 (API 21)
- Target SDK: Latest

## ✨ Fitur Aplikasi

1. **WebView Native**
   - Full JavaScript support
   - Hardware accelerated rendering
   - Smooth scrolling
   - Zoom enabled

2. **Navigation**
   - Back button to previous page
   - Home button to main page
   - Reload button to refresh
   - Android back button support

3. **Loading Experience**
   - Custom loading screen
   - Progress indicator
   - App icon display
   - Smooth transitions

4. **Permissions**
   - Internet (required)
   - Storage access
   - Camera/Mic (optional for web features)

Selamat menggunakan aplikasi! 🎮✨
