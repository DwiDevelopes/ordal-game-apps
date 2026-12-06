// Pilih implementasi otomatis: web (iframe) atau io (Android/iOS/Windows)
export 'app_webview_io.dart' if (dart.library.js_interop) 'app_webview_web.dart';
