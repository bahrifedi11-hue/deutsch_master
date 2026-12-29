package com.deutschmaster.deutsch_master

import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioTrack
import kotlin.math.PI
import kotlin.math.exp
import kotlin.math.min
import kotlin.math.sin

/** نغمات قصيرة للمكافآت، محسوبة هنا (بلا ملفات صوت). تتبع صوت النظام. */
object RewardSound {
    private const val RATE = 22050
    private const val VOLUME = 0.22

    /** كل نوتة: التردّد، ومتى تبدا (بالثواني). */
    private val notes = mapOf(
        "reward" to listOf(880.0 to 0.0, 1318.5 to 0.09),
        "win" to listOf(659.3 to 0.0, 830.6 to 0.11, 987.8 to 0.22, 1318.5 to 0.33),
    )

    /** false: ما نعرفوش [name]. */
    fun play(name: String?): Boolean {
        val melody = notes[name] ?: return false
        Thread { runCatching { play(melody) } }.start()
        return true
    }

    private fun play(melody: List<Pair<Double, Double>>) {
        val seconds = melody.last().second + 0.45
        val samples = ShortArray((RATE * seconds).toInt()) { i ->
            val t = i.toDouble() / RATE
            var sum = 0.0
            for ((frequency, start) in melody) {
                val at = t - start
                if (at < 0) continue
                // بداية ونهاية ناعمين، بلا «تكّة».
                sum += sin(2 * PI * frequency * at) * min(1.0, at * 200) * exp(-at * 9)
            }
            (sum * VOLUME * Short.MAX_VALUE)
                .coerceIn(Short.MIN_VALUE.toDouble(), Short.MAX_VALUE.toDouble())
                .toInt().toShort()
        }
        val track = AudioTrack.Builder()
            .setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                    .build(),
            )
            .setAudioFormat(
                AudioFormat.Builder()
                    .setSampleRate(RATE)
                    .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                    .setChannelMask(AudioFormat.CHANNEL_OUT_MONO)
                    .build(),
            )
            .setTransferMode(AudioTrack.MODE_STATIC)
            .setBufferSizeInBytes(samples.size * 2)
            .build()
        try {
            track.write(samples, 0, samples.size)
            track.play()
            Thread.sleep((seconds * 1000).toLong() + 100)
        } finally {
            track.release()
        }
    }
}
