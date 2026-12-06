# 🚀 Tips Optimization & Customization

Aplikasi sudah dioptimasi dengan baik, tapi berikut beberapa tips tambahan untuk customization dan optimization lebih lanjut.

## 🎨 Customization

### 1. Ganti URL Website
Edit `lib/main.dart` baris 101 dan 110:
```dart
..loadRequest(Uri.parse('https://your-new-url.com/'));
```

### 2. Ganti Nama Aplikasi
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
android:label="Your App Name"
```

Dan edit `lib/main.dart` baris 24:
```dart
title: 'Your App Name',
```

### 3. Ganti Package Name
Edit `android/app/build.gradle.kts`:
```kotlin
applicationId = "com.yourcompany.yourapp"
```

### 4. Ganti Warna Tema
Edit `lib/main.dart` baris 27-29:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.blue, // Ganti warna di sini
  brightness: Brightness.dark, // atau Brightness.light
),
```

### 5. Ganti Icon Loading
Edit `lib/main.dart` baris 158:
```dart
const SpinKitFadingCircle( // Coba: SpinKitWave, SpinKitRing, dll
  color: Colors.blue,
  size: 50.0,
),
```

Jenis SpinKit lainnya:
- `SpinKitWave`
- `SpinKitThreeBounce`
- `SpinKitRotatingCircle`
- `SpinKitDoubleBounce`
- `SpinKitPulse`
- Dan banyak lagi!

### 6. Ubah Launcher Icon

**Cara Manual:**
1. Buat icon 512x512 PNG
2. Gunakan Android Studio: `Tools > Resource Manager > + > Image Asset`
3. Upload icon dan generate semua size

**Cara Otomatis dengan Package:**
```yaml
# Tambahkan di pubspec.yaml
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
```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

## ⚡ Optimization Tambahan

### 1. Enable R8 (Jika Belum)
Edit `android/gradle.properties`, tambahkan:
```properties
android.enableR8=true
android.enableR8.fullMode=true
```

### 2. Optimize Import di Dart
Pastikan hanya import yang dibutuhkan:
```dart
import 'package:flutter/material.dart'; // ✓ Specific
// import 'package:flutter/widgets.dart'; // ✗ Terlalu umum jika tidak perlu
```

### 3. Lazy Load Images
Jika menambahkan gambar banyak, gunakan:
```dart
Image.network(
  'url',
  loadingBuilder: (context, child, loadingProgress) {
    if (loadingProgress == null) return child;
    return CircularProgressIndicator();
  },
)
```

### 4. Cache Network Images
Tambahkan package `cached_network_image`:
```yaml
dependencies:
  cached_network_image: ^3.3.0
```

```dart
CachedNetworkImage(
  imageUrl: 'url',
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
)
```

### 5. Reduce APK Size Lebih Lanjut

**Remove unused resources:**
```bash
flutter build apk --release --split-per-abi --target-platform android-arm64
```

**Analyze APK size:**
```bash
flutter build apk --analyze-size
```

### 6. Enable Splash Screen Native
Edit `android/app/src/main/res/drawable/launch_background.xml` untuk custom splash screen.

### 7. Add Pull-to-Refresh
Tambahkan di `lib/main.dart`:
```dart
RefreshIndicator(
  onRefresh: () async {
    _controller.reload();
  },
  child: WebViewWidget(controller: _controller),
)
```

### 8. Add Download Support
Jika website perlu download file, tambahkan:
```dart
..setNavigationDelegate(
  NavigationDelegate(
    onNavigationRequest: (NavigationRequest request) {
      if (request.url.endsWith('.pdf') || 
          request.url.endsWith('.zip')) {
        // Handle download
        return NavigationDecision.prevent;
      }
      return NavigationDecision.navigate;
    },
  ),
)
```

### 9. Add JavaScript Channels
Untuk komunikasi antara web dan app:
```dart
..addJavaScriptChannel(
  'AppChannel',
  onMessageReceived: (JavaScriptMessage message) {
    print('Received: ${message.message}');
  },
)
```

Dari website, panggil:
```javascript
AppChannel.postMessage('Hello from web!');
```

### 10. Add Cookie Management
```dart
final cookieManager = WebViewCookieManager();

// Set cookie
await cookieManager.setCookie(
  const WebViewCookie(
    name: 'session',
    value: 'token123',
    domain: 'dugeonordalgames.pages.dev',
  ),
);

// Clear cookies
await cookieManager.clearCookies();
```

## 🔒 Security Tips

### 1. Whitelist Domains
Hanya izinkan domain tertentu:
```dart
..setNavigationDelegate(
  NavigationDelegate(
    onNavigationRequest: (NavigationRequest request) {
      if (!request.url.startsWith('https://dugeonordalgames.pages.dev')) {
        return NavigationDecision.prevent;
      }
      return NavigationDecision.navigate;
    },
  ),
)
```

### 2. Disable Zoom (Jika Diperlukan)
```dart
..enableZoom(false)
```

### 3. Set User Agent Custom
```dart
..setUserAgent('YourApp/1.0 (Android)')
```

## 📊 Performance Monitoring

### 1. Add Performance Overlay
Untuk debugging performa:
```dart
MaterialApp(
  showPerformanceOverlay: true, // Hanya untuk development
  // ...
)
```

### 2. Monitor Memory
```dart
import 'dart:developer' as developer;

developer.Timeline.startSync('WebView Load');
// ... load webview
developer.Timeline.finishSync();
```

### 3. Add Analytics
Tambahkan Firebase Analytics atau alternatif lainnya untuk tracking usage.

## 🎯 Best Practices

1. **Always test on real device** - Emulator tidak akurat untuk performa
2. **Use release mode for testing** - `flutter run --release`
3. **Monitor battery usage** - WebView bisa konsumsi banyak battery
4. **Handle lifecycle** - Pause/resume video saat app di background
5. **Clear cache periodic** - Jangan biarkan cache terlalu besar
6. **Handle network errors gracefully** - Tampilkan pesan yang jelas
7. **Use HTTPS only** - Jangan load HTTP content
8. **Test offline mode** - Apa yang terjadi tanpa internet?

## 🐛 Debugging

### Enable WebView Debugging
Tambahkan di `initState()`:
```dart
if (kDebugMode) {
  WebView.debugLoggingEnabled = true;
}
```

### View Console Logs
```dart
..setOnConsoleMessage((ConsoleMessage message) {
  print('JS Console: ${message.message}');
})
```

### Check WebView Version
```bash
adb shell dumpsys webview
```

## 📦 Build Variants

### Create Debug vs Release configs
```kotlin
// android/app/build.gradle.kts
buildTypes {
    debug {
        applicationIdSuffix = ".debug"
        versionNameSuffix = "-DEBUG"
    }
    release {
        // production config
    }
}
```

## 🌐 Internationalization

Jika perlu support multi-bahasa:
```yaml
dependencies:
  flutter_localizations:
    sdk: flutter
```

```dart
MaterialApp(
  localizationsDelegates: [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ],
  supportedLocales: [
    Locale('en', ''),
    Locale('id', ''),
  ],
  // ...
)
```

## 📱 Platform-Specific Code

### Add different behavior for Android/iOS
```dart
import 'dart:io';

if (Platform.isAndroid) {
  // Android specific code
} else if (Platform.isIOS) {
  // iOS specific code
}
```

## 🎉 Final Tips

- Keep dependencies minimal
- Update dependencies regularly: `flutter pub upgrade`
- Read Flutter changelog untuk optimizations baru
- Join Flutter community untuk best practices terbaru
- Gunakan `flutter doctor` regularly untuk check setup
- Always backup sebelum major changes

---

Selamat mengoptimasi aplikasi! 🚀✨
