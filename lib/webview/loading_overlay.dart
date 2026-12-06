import 'package:flutter/material.dart';
import '../config/app_config.dart';

class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({super.key});
  @override
  Widget build(BuildContext context) => Container(
        color: const Color(AppConfig.bgColor),
        alignment: Alignment.center,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Image.asset('assets/icon/icon.png', width: 128, height: 128),
          const SizedBox(height: 24),
          const SizedBox(width: 140, child: LinearProgressIndicator(minHeight: 3)),
        ]),
      );
}
