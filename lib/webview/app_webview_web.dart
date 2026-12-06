import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Web: webview_flutter_web (iframe). Tidak ada callback load & JS mode.
class AppWebView extends StatefulWidget {
  final String url;
  final VoidCallback onLoaded;
  const AppWebView({super.key, required this.url, required this.onLoaded});
  @override
  State<AppWebView> createState() => _AppWebViewState();
}

class _AppWebViewState extends State<AppWebView> {
  late final WebViewController _c;
  @override
  void initState() {
    super.initState();
    _c = WebViewController()..loadRequest(Uri.parse(widget.url));
    Future.delayed(const Duration(milliseconds: 800), widget.onLoaded);
  }

  @override
  Widget build(BuildContext context) => WebViewWidget(controller: _c);
}
