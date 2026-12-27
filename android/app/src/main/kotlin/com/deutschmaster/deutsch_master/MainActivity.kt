package com.deutschmaster.deutsch_master

import android.content.Intent
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var speech: SpeechBridge? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        // يمنع تصوير الشاشة وتسجيلها في الدروس والامتحانات (ScreenGuard في Dart).
        MethodChannel(messenger, "deutsch_master/screen_guard")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "enable" -> {
                        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        result.success(null)
                    }
                    "disable" -> {
                        window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
        // دعوة لمعركة: نافذة الإرسال متاع Android (shareText في Dart).
        MethodChannel(messenger, "deutsch_master/share")
            .setMethodCallHandler { call, result ->
                val text = call.arguments as? String
                if (call.method != "text" || text == null) {
                    result.notImplemented()
                } else {
                    val send = Intent(Intent.ACTION_SEND)
                        .setType("text/plain")
                        .putExtra(Intent.EXTRA_TEXT, text)
                    startActivity(Intent.createChooser(send, null))
                    result.success(null)
                }
            }
        // بدائل التعرّف على الكلام (NativeSpeech في Dart).
        val channel = MethodChannel(messenger, "deutsch_master/speech")
        val bridge = SpeechBridge(this, channel)
        speech = bridge
        channel.setMethodCallHandler(bridge::handle)
    }

    @Deprecated("Needed for the speech dialog result")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (speech?.onActivityResult(requestCode, resultCode, data) == true) return
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        speech?.dispose()
        speech = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
