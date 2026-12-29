package com.deutschmaster.deutsch_master

import android.media.AudioAttributes
import android.media.MediaDataSource
import android.media.MediaPlayer
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/** يسمّع تسجيل الطالب (WAV) من الذاكرة. الجواب يرجع كي يوفى التسجيل. */
class VoicePlayback {
    private var player: MediaPlayer? = null
    private var pending: MethodChannel.Result? = null

    fun handle(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "play" -> play(call.arguments as? ByteArray, result)
            "stop" -> {
                finish(true)
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    fun release() = finish(false)

    private fun play(wav: ByteArray?, result: MethodChannel.Result) {
        finish(true)
        if (wav == null) return result.success(false)
        pending = result
        try {
            player = MediaPlayer().apply {
                setAudioAttributes(
                    AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_MEDIA)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                        .build(),
                )
                setDataSource(Bytes(wav))
                setOnCompletionListener { finish(true) }
                setOnErrorListener { _, _, _ ->
                    finish(false)
                    true
                }
                prepare()
                start()
            }
        } catch (_: Exception) {
            finish(false)
        }
    }

    private fun finish(ok: Boolean) {
        player?.release()
        player = null
        pending?.success(ok)
        pending = null
    }

    private class Bytes(private val data: ByteArray) : MediaDataSource() {
        override fun getSize() = data.size.toLong()

        override fun readAt(position: Long, buffer: ByteArray, offset: Int, size: Int): Int {
            if (position >= data.size) return -1
            val count = minOf(size, data.size - position.toInt())
            data.copyInto(buffer, offset, position.toInt(), position.toInt() + count)
            return count
        }

        override fun close() = Unit
    }
}
