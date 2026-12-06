import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'config/app_config.dart';
import 'twa/twa_launcher.dart';
import 'webview/app_webview.dart';
import 'webview/loading_overlay.dart';

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: AppConfig.appName,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(useMaterial3: true),
        home: const HomePage(),
      );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _tryTwa = AppConfig.useTwaOnAndroid &&
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.android;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    if (_tryTwa) _openTwa();
    // Pengaman: overlay pasti hilang
    Future.delayed(Duration(seconds: AppConfig.maxLoadingSeconds), _hide);
  }

  Future<void> _openTwa() async {
    final ok = await TwaLauncher.launch(AppConfig.url);
    if (!ok && mounted) setState(() => _tryTwa = false);
  }

  void _hide() {
    if (mounted && _loading) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(AppConfig.bgColor),
      body: _tryTwa
          ? const LoadingOverlay()
          : SafeArea(
              child: Stack(children: [
                Positioned.fill(
                  child: AppWebView(url: AppConfig.url, onLoaded: _hide),
                ),
                if (_loading) const Positioned.fill(child: LoadingOverlay()),
              ]),
            ),
    );
  }
}
