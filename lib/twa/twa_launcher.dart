import 'dart:async';
import 'package:flutter/services.dart';

class TwaLauncher {
  static const _ch = MethodChannel('twa_channel');

  static Future<bool> launch(String url) async {
    try {
      final ok = await _ch
          .invokeMethod<bool>('launch', {'url': url})
          .timeout(const Duration(seconds: 3));
      return ok ?? false;
    } catch (_) {
      return false;
    }
  }
}