# Dungeon Ordal Games – Flutter WebView

## Struktur
```
dugeon_twa/
├─ pubspec.yaml
├─ assets/icon/icon.png, icon_foreground.png
├─ lib/
│  ├─ main.dart
│  ├─ app.dart
│  ├─ config/app_config.dart        <- EDIT URL DI SINI
│  ├─ webview/
│  │  ├─ app_webview.dart           (conditional export)
│  │  ├─ app_webview_io.dart        (Android/iOS/Windows)
│  │  ├─ app_webview_web.dart       (Web iframe)
│  │  └─ loading_overlay.dart
│  └─ twa/twa_launcher.dart
└─ android_twa_optional/MainActivity.kt
```

## Setup (sekali saja, di folder ini)
```
flutter create . --org com.example --project-name dugeon_twa --platforms=android,ios,web,windows
flutter pub get
dart run flutter_launcher_icons
```
(`flutter create .` tidak menimpa lib/ dan pubspec.yaml yang sudah ada.)

## AndroidManifest.xml (android/app/src/main/AndroidManifest.xml)
Tambahkan sebelum `<application>`:
```
<uses-permission android:name="android.permission.INTERNET"/>
```
minSdk minimal 21 (android/app/build.gradle).

## Jalankan
```
flutter run -d windows
flutter run -d chrome
flutter run -d <id-hp>
```
Windows butuh WebView2 Runtime (sudah ada di Windows 11).
Build Play Store: `flutter build appbundle --release`
