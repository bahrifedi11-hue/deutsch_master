package com.deutschmaster.deutsch_master

import android.app.Activity
import android.content.ComponentName
import android.content.Intent
import android.os.Bundle
import android.provider.Settings
import android.speech.RecognitionListener
import android.speech.RecognitionService
import android.speech.RecognizerIntent
import android.speech.SpeechRecognizer
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * بدائل التعرّف على الكلام لما speech_to_text ما يخدمش (القناة
 * deutsch_master/speech، NativeSpeech في Dart):
 * - info: الخدمة الافتراضية، خدمة تطبيق Google كان موجودة، ونافذة Google.
 * - startGoogle / stopGoogle: محرّك تطبيق Google مباشرة (ready / partial / final / end).
 * - dialog: نافذة Google العادية (ACTION_RECOGNIZE_SPEECH)، ترجّع النص.
 */
class SpeechBridge(
    private val activity: Activity,
    private val channel: MethodChannel,
) : RecognitionListener {
    companion object {
        const val GOOGLE_APP = "com.google.android.googlequicksearchbox"
        const val DIALOG_REQUEST = 4711

        /** السكتة اللي تسكّر الجلسة: الطالب يقرا ويوقف شوية بين الكلمات. */
        const val SILENCE_MILLIS = 5000L
    }

    private var recognizer: SpeechRecognizer? = null
    private var pendingDialog: MethodChannel.Result? = null

    fun handle(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "info" -> result.success(
                mapOf(
                    "defaultService" to Settings.Secure.getString(
                        activity.contentResolver, "voice_recognition_service",
                    ),
                    "googleService" to (googleComponent() != null),
                    "dialog" to dialogAvailable(),
                ),
            )
            "startGoogle" -> result.success(startGoogle(call.argument<String>("language") ?: "de-DE"))
            "stopGoogle" -> {
                recognizer?.stopListening()
                result.success(null)
            }
            "dialog" -> startDialog(call.argument<String>("language") ?: "de-DE", result)
            else -> result.notImplemented()
        }
    }

    private fun googleComponent(): ComponentName? =
        activity.packageManager
            .queryIntentServices(Intent(RecognitionService.SERVICE_INTERFACE), 0)
            .firstOrNull { it.serviceInfo?.packageName == GOOGLE_APP }
            ?.serviceInfo
            ?.let { ComponentName(it.packageName, it.name) }

    private fun dialogAvailable(): Boolean =
        Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH).resolveActivity(activity.packageManager) != null

    private fun speechIntent(language: String) =
        Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH).apply {
            putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM)
            putExtra(RecognizerIntent.EXTRA_LANGUAGE, language)
            putExtra(RecognizerIntent.EXTRA_LANGUAGE_PREFERENCE, language)
            putExtra(RecognizerIntent.EXTRA_MAX_RESULTS, 1)
            // يخلّي الطالب يوقف شوية وهو يقرا من غير ما تتسكّر الجلسة.
            putExtra(RecognizerIntent.EXTRA_SPEECH_INPUT_COMPLETE_SILENCE_LENGTH_MILLIS, SILENCE_MILLIS)
            putExtra(RecognizerIntent.EXTRA_SPEECH_INPUT_POSSIBLY_COMPLETE_SILENCE_LENGTH_MILLIS, SILENCE_MILLIS)
        }

    // ── محرّك تطبيق Google مباشرة ────────────────────────────────────────

    private fun startGoogle(language: String): Boolean {
        val component = googleComponent() ?: return false
        recognizer?.destroy()
        recognizer = SpeechRecognizer.createSpeechRecognizer(activity, component).also {
            it.setRecognitionListener(this)
            it.startListening(
                speechIntent(language).apply {
                    putExtra(RecognizerIntent.EXTRA_PARTIAL_RESULTS, true)
                    putExtra(RecognizerIntent.EXTRA_CALLING_PACKAGE, activity.packageName)
                },
            )
        }
        return true
    }

    private fun firstText(bundle: Bundle?): String? =
        bundle?.getStringArrayList(SpeechRecognizer.RESULTS_RECOGNITION)?.firstOrNull()

    override fun onPartialResults(partialResults: Bundle?) {
        firstText(partialResults)?.let { channel.invokeMethod("partial", it) }
    }

    override fun onResults(results: Bundle?) {
        firstText(results)?.let { channel.invokeMethod("final", it) }
        channel.invokeMethod("end", null)
    }

    override fun onError(error: Int) {
        channel.invokeMethod("end", error)
    }

    /** الميكروفون يسمع بالحق: الطالب ينجم يقرا («اقرأ الآن»). */
    override fun onReadyForSpeech(params: Bundle?) {
        channel.invokeMethod("ready", null)
    }
    override fun onBeginningOfSpeech() {}
    override fun onRmsChanged(rmsdB: Float) {}
    override fun onBufferReceived(buffer: ByteArray?) {}
    override fun onEndOfSpeech() {}
    override fun onEvent(eventType: Int, params: Bundle?) {}

    // ── نافذة Google العادية ───────────────────────────────────────────────

    private fun startDialog(language: String, result: MethodChannel.Result) {
        if (!dialogAvailable()) {
            result.error("unavailable", "No speech recognition activity", null)
            return
        }
        // المحرّك المباشر يسيّب الميكروفون قبل النافذة.
        recognizer?.cancel()
        recognizer?.destroy()
        recognizer = null
        pendingDialog?.success(null)
        pendingDialog = result
        activity.startActivityForResult(
            speechIntent(language).apply {
                putExtra(RecognizerIntent.EXTRA_PROMPT, "Deutsch")
            },
            DIALOG_REQUEST,
        )
    }

    /** يرجّع true كان النتيجة متاعنا. */
    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != DIALOG_REQUEST) return false
        val text = if (resultCode == Activity.RESULT_OK) {
            data?.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS)?.firstOrNull()
        } else {
            null
        }
        pendingDialog?.success(text)
        pendingDialog = null
        return true
    }

    fun dispose() {
        recognizer?.destroy()
        recognizer = null
    }
}
