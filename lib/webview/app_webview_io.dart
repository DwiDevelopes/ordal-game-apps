import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_windows/webview_windows.dart' as win;
import '../config/app_config.dart';

class AppWebView extends StatelessWidget {
  final String url;
  final VoidCallback onLoaded;
  const AppWebView({super.key, required this.url, required this.onLoaded});

  @override
  Widget build(BuildContext context) {
    switch (defaultTargetPlatform) {
      case TargetPlatform.windows:
        return _WindowsView(url: url, onLoaded: onLoaded);
      case TargetPlatform.android:
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return _MobileView(url: url, onLoaded: onLoaded);
      default:
        // Linux dll: webview_flutter tidak punya implementasi -> jangan dipanggil
        WidgetsBinding.instance.addPostFrameCallback((_) => onLoaded());
        return const Center(child: Text('Platform ini belum didukung'));
    }
  }
}

// ---------------- Android / iOS ----------------
class _MobileView extends StatefulWidget {
  final String url;
  final VoidCallback onLoaded;
  const _MobileView({required this.url, required this.onLoaded});
  @override
  State<_MobileView> createState() => _MobileViewState();
}

class _MobileViewState extends State<_MobileView> {
  late final WebViewController _c;
  @override
  void initState() {
    super.initState();
    _c = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(AppConfig.bgColor))
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) => widget.onLoaded(),
        onWebResourceError: (_) => widget.onLoaded(),
      ))
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) return;
          if (await _c.canGoBack()) {
            _c.goBack();
          } else {
            Navigator.of(context).maybePop();
          }
        },
        child: WebViewWidget(controller: _c),
      );
}

// ---------------- Windows (WebView2) ----------------
class _WindowsView extends StatefulWidget {
  final String url;
  final VoidCallback onLoaded;
  const _WindowsView({required this.url, required this.onLoaded});
  @override
  State<_WindowsView> createState() => _WindowsViewState();
}

class _WindowsViewState extends State<_WindowsView> {
  final _c = win.WebviewController();
  StreamSubscription? _sub;
  bool _ready = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      await _c.initialize();
      _sub = _c.loadingState.listen((s) {
        if (s == win.LoadingState.navigationCompleted) widget.onLoaded();
      });
      await _c.setBackgroundColor(const Color(AppConfig.bgColor));
      await _c.loadUrl(widget.url);
      if (mounted) setState(() => _ready = true);
    } catch (e) {
      widget.onLoaded();
      if (mounted) setState(() => _error = 'WebView2 Runtime belum terpasang / error: $e');
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) return Center(child: Text(_error!));
    if (!_ready) return const SizedBox.shrink();
    return win.Webview(_c);
  }
}
