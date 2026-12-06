package com.example.dugeon_twa   // <- samakan dengan applicationId kamu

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
                        val url = call.argument<String>("url")!!
                        TwaLauncher(this).launch(Uri.parse(url))
                        result.success(true)
                        finish() // tutup layar Flutter, sisakan TWA
                    } catch (e: Exception) {
                        result.success(false)
                    }
                } else result.notImplemented()
            }
    }
}
