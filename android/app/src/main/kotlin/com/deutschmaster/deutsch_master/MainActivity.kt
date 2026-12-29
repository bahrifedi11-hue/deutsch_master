package com.deutschmaster.deutsch_master

import android.content.Intent
import android.os.Build
import android.os.SystemClock
import android.provider.Settings
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.time.DateTimeException

class MainActivity : FlutterActivity() {
    private var speech: SpeechBridge? = null
    private val playback = VoicePlayback()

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
        // أصوات المكافآت (playSfx في Dart).
        MethodChannel(messenger, "deutsch_master/sfx")
            .setMethodCallHandler { call, result ->
                if (call.method == "play" && RewardSound.play(call.arguments as? String)) {
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
        // تسجيل الطالب في Sprechen (NativeVoicePlayer في Dart).
        MethodChannel(messenger, "deutsch_master/playback")
            .setMethodCallHandler(playback::handle)
        // وقت ما يتبدّلش مع ساعة الهاتف (DeviceClock في Dart).
        MethodChannel(messenger, "deutsch_master/clock")
            .setMethodCallHandler { call, result ->
                if (call.method != "now") {
                    result.notImplemented()
                } else {
                    result.success(
                        mapOf(
                            "network" to networkTime(),
                            "elapsed" to SystemClock.elapsedRealtime(),
                            "boot" to Settings.Global.getInt(
                                contentResolver,
                                Settings.Global.BOOT_COUNT,
                                0,
                            ),
                        ),
                    )
                }
            }
        // بدائل التعرّف على الكلام (NativeSpeech في Dart).
        val channel = MethodChannel(messenger, "deutsch_master/speech")
        val bridge = SpeechBridge(this, channel)
        speech = bridge
        channel.setMethodCallHandler(bridge::handle)
    }

    /** وقت الشبكة عند النظام، ولا null (قبل Android 13، ولا ما عندوش). */
    private fun networkTime(): Long? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return null
        return try {
            SystemClock.currentNetworkTimeClock().millis()
        } catch (_: DateTimeException) {
            null
        }
    }

    @Deprecated("Needed for the speech dialog result")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (speech?.onActivityResult(requestCode, resultCode, data) == true) return
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        playback.release()
        speech?.dispose()
        speech = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
