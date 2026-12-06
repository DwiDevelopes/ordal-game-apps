// Salin ke android/app/src/main/kotlin/<package>/MainActivity.kt
// Tambah di build.gradle: implementation("com.google.androidbrowserhelper:androidbrowserhelper:2.5.0")
// Lalu set AppConfig.useTwaOnAndroid = true
package com.example.dugeon_twa

import android.net.Uri
import com.google.androidbrowserhelper.trusted.TwaLauncher
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "twa_channel")
            .setMethodCallHandler { call, result ->
                if (call.method == "launch") {
                    try {
                        TwaLauncher(this).launch(Uri.parse(call.argument<String>("url")!!))
                        result.success(true)
                        finish()
                    } catch (e: Exception) { result.success(false) }
                } else result.notImplemented()
            }
    }
}
