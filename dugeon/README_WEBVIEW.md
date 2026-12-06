# Dungeon Ordal Games - WebView App

Aplikasi webview ringan dan smooth untuk mengakses Dungeon Ordal Games.

## Fitur

✅ **Ringan & Cepat**
- Optimasi loading dengan caching
- Hardware acceleration enabled
- Minified dan shrink resources pada release build

✅ **Koneksi Internet**
- Full internet access
- Network state monitoring
- Error handling yang informatif

✅ **Akses File & Media**
- Read/Write external storage
- Camera & microphone support (opsional)
- Support untuk upload file dari webview

✅ **User Experience**
- Loading indicator dengan progress bar
- Smooth animations dengan SpinKit
- Back button navigation dalam webview
- Tombol home dan reload
- Responsive untuk portrait dan landscape

## Cara Build

### Debug Mode (Development)
```bash
flutter run
```

### Release Mode (Production)
```bash
# Build APK
flutter build apk --release

# Build App Bundle (untuk Play Store)
flutter build appbundle --release

# Build dengan split per ABI (ukuran lebih kecil)
flutter build apk --split-per-abi --release
```

## Lokasi File Output

- **APK**: `build/app/outputs/flutter-apk/app-release.apk`
- **Split APK**: `build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk`, dll
- **App Bundle**: `build/app/outputs/bundle/release/app-release.aab`

## Permissions

Aplikasi meminta permission berikut:
- `INTERNET` - Untuk mengakses web
- `ACCESS_NETWORK_STATE` - Untuk cek koneksi
- `READ_EXTERNAL_STORAGE` - Untuk baca file
- `WRITE_EXTERNAL_STORAGE` - Untuk simpan file (Android < 13)
- `CAMERA` - Opsional, untuk fitur kamera dalam web
- `RECORD_AUDIO` - Opsional, untuk fitur audio dalam web

## Optimasi

### Yang Sudah Diterapkan:
1. **ProGuard** - Code shrinking dan obfuscation
2. **Resource Shrinking** - Hapus resource yang tidak dipakai
3. **Hardware Acceleration** - Render lebih smooth
4. **Caching** - WebView cache enabled
5. **MultiDex** - Support untuk banyak dependencies
6. **Lazy Loading** - Load konten sesuai kebutuhan

### Tips Tambahan:
- Icon aplikasi di `assets/icon/icon.png` (bisa diganti sesuai kebutuhan)
- Untuk icon launcher Android, gunakan Android Studio: `Tools > Resource Manager > + > Image Asset`
- Ukuran APK sekitar 15-20 MB setelah optimasi

## Troubleshooting

### WebView tidak load
- Pastikan internet tersambung
- Cek URL di kode (`main.dart`) sudah benar
- Clear cache: `flutter clean` kemudian `flutter pub get`

### Build gagal
- Update Flutter: `flutter upgrade`
- Sync Gradle: Buka Android Studio > File > Sync Project with Gradle Files

### APK terlalu besar
- Gunakan `--split-per-abi` saat build
- Periksa asset yang tidak perlu di folder `assets/`

## Struktur Kode

```
lib/
└── main.dart          # Main application dengan WebView

android/
├── app/
│   ├── src/main/AndroidManifest.xml  # Permissions & config
│   ├── build.gradle.kts              # Build configuration
│   └── proguard-rules.pro            # ProGuard rules
```

## URL Website
https://dugeonordalgames.pages.dev/

## Development Notes

Aplikasi ini dibuat dengan fokus pada:
- **Performance**: Minimal overhead, maksimal speed
- **Simplicity**: Clean code, mudah maintenance
- **Optimization**: Size dan speed dioptimalkan untuk mobile

Enjoy gaming! 🎮
