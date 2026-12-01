package com.psyche.kelivo.voice

import android.media.AudioFormat
import android.speech.tts.SynthesisCallback
import android.speech.tts.SynthesisRequest
import android.speech.tts.TextToSpeech
import android.speech.tts.TextToSpeechService
import android.speech.tts.Voice
import android.util.Log
import com.k2fsa.sherpa.onnx.GenerationConfig
import com.k2fsa.sherpa.onnx.OfflineTts
import com.k2fsa.sherpa.onnx.OfflineTtsConfig
import com.k2fsa.sherpa.onnx.OfflineTtsModelConfig
import com.k2fsa.sherpa.onnx.OfflineTtsZipVoiceModelConfig
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.util.Locale
import java.util.concurrent.atomic.AtomicInteger
import kotlin.math.roundToInt

class NailongSpeechService : TextToSpeechService() {
    private val version = AtomicInteger()
    private val lifecycle = Any()
    private var synthesizing = false
    private var destroyed = false
    private var engine: OfflineTts? = null
    private val reference by lazy {
        val bytes = assets.open("$ASSETS/reference.pcm").use { it.readBytes() }
        val pcm = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN).asShortBuffer()
        FloatArray(pcm.remaining()) { pcm.get() / 32768f }
    }

    @Deprecated("Required by TextToSpeechService")
    override fun onGetLanguage(): Array<String> = arrayOf("zho", "CHN", "")

    override fun onIsLanguageAvailable(lang: String, country: String, variant: String): Int =
        if (voiceFor(lang) == null) TextToSpeech.LANG_NOT_SUPPORTED else TextToSpeech.LANG_AVAILABLE

    override fun onLoadLanguage(lang: String, country: String, variant: String): Int =
        onIsLanguageAvailable(lang, country, variant)

    override fun onGetVoices(): List<Voice> = VOICES

    override fun onGetDefaultVoiceNameFor(lang: String, country: String, variant: String): String? =
        voiceFor(lang)?.name

    override fun onIsValidVoiceName(voiceName: String): Int =
        if (VOICES.any { it.name == voiceName }) TextToSpeech.SUCCESS else TextToSpeech.ERROR

    override fun onLoadVoice(voiceName: String): Int = onIsValidVoiceName(voiceName)

    override fun onStop() {
        version.incrementAndGet()
    }

    override fun onSynthesizeText(request: SynthesisRequest, callback: SynthesisCallback) {
        val requestVersion = version.get()
        synchronized(lifecycle) {
            if (destroyed) {
                callback.error()
                callback.done()
                return
            }
            synthesizing = true
        }
        try {
            val tts = engine ?: createEngine().also { engine = it }
            if (version.get() != requestVersion) return
            if (callback.start(tts.sampleRate(), AudioFormat.ENCODING_PCM_16BIT, 1) != TextToSpeech.SUCCESS) return

            val output = ByteArray(callback.maxBufferSize / 2 * 2)
            fun send(samples: FloatArray): Boolean {
                var offset = 0
                while (offset < samples.size) {
                    if (version.get() != requestVersion) return false
                    val count = minOf(output.size / 2, samples.size - offset)
                    for (i in 0 until count) {
                        val sample = (samples[offset + i] * 32768).roundToInt().coerceIn(-32768, 32767)
                        output[i * 2] = sample.toByte()
                        output[i * 2 + 1] = (sample shr 8).toByte()
                    }
                    if (callback.audioAvailable(output, 0, count * 2) != TextToSpeech.SUCCESS) return false
                    offset += count
                }
                return true
            }
            if (output.isEmpty()) {
                callback.error()
                return
            }

            var streamed = false
            var accepted = true
            val audio = tts.generateWithConfigAndCallback(
                request.charSequenceText.toString(),
                GenerationConfig(
                    speed = (request.speechRate / 100f).coerceIn(0.5f, 2f),
                    referenceAudio = reference,
                    referenceSampleRate = 44100,
                    referenceText = "啊，我才不要这样，好害羞啊。",
                    numSteps = 4,
                ),
            ) { samples ->
                streamed = streamed || samples.isNotEmpty()
                accepted = accepted && send(samples)
                if (accepted) 1 else 0
            }
            if (version.get() != requestVersion) return
            if (!accepted || (!streamed && (audio.samples.isEmpty() || !send(audio.samples)))) {
                callback.error()
            }
        } catch (error: Exception) {
            Log.e(TAG, "Offline voice synthesis failed", error)
            if (version.get() == requestVersion) callback.error()
        } catch (error: LinkageError) {
            Log.e(TAG, "Offline voice engine unavailable", error)
            if (version.get() == requestVersion) callback.error()
        } finally {
            synchronized(lifecycle) {
                synthesizing = false
                if (destroyed) releaseEngine()
            }
            callback.done()
        }
    }

    override fun onDestroy() {
        synchronized(lifecycle) {
            destroyed = true
            onStop()
            if (!synthesizing) releaseEngine()
        }
        super.onDestroy()
    }

    private fun releaseEngine() {
        engine?.release()
        engine = null
    }

    private fun createEngine() = OfflineTts(
        assetManager = assets,
        config = OfflineTtsConfig(
            model = OfflineTtsModelConfig(
                zipvoice = OfflineTtsZipVoiceModelConfig(
                    tokens = "$ASSETS/tokens.txt",
                    encoder = "$ASSETS/encoder.int8.onnx",
                    decoder = "$ASSETS/decoder.int8.onnx",
                    vocoder = "$ASSETS/vocos_24khz.onnx",
                    lexicon = "$ASSETS/lexicon.txt,$ASSETS/lexicon-en-us.txt",
                ),
                numThreads = 2,
            ),
        ),
    )

    private fun voiceFor(lang: String): Voice? = when (lang) {
        "zh", "zho", "chi" -> VOICES[0]
        "en", "eng" -> VOICES[1]
        else -> null
    }

    private companion object {
        const val TAG = "NailongSpeechService"
        const val ASSETS = "nailong"
        val VOICES = listOf(
            Voice("nailong-zh", Locale.SIMPLIFIED_CHINESE, Voice.QUALITY_HIGH, Voice.LATENCY_HIGH, false, emptySet()),
            Voice("nailong-en", Locale.US, Voice.QUALITY_HIGH, Voice.LATENCY_HIGH, false, emptySet()),
        )
    }
}
