package com.psyche.kelivo.translation

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.speech.tts.TextToSpeech
import com.google.android.gms.tasks.Tasks
import com.google.mlkit.nl.languageid.LanguageIdentification
import com.google.mlkit.nl.translate.TranslateLanguage
import com.google.mlkit.nl.translate.Translation
import com.google.mlkit.nl.translate.TranslatorOptions
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

internal object LocalTranslationChannel {
    private val languages = setOf(
        TranslateLanguage.CHINESE,
        TranslateLanguage.ENGLISH,
        TranslateLanguage.JAPANESE,
    )
    private val kana = Regex("[\\p{InHiragana}\\p{InKatakana}]")
    private val han = Regex("\\p{IsHan}")

    fun install(activity: Activity, messenger: BinaryMessenger): MethodChannel {
        val channel = MethodChannel(messenger, "app.ryan_translation")
        channel.setMethodCallHandler { call, reply ->
            when (call.method) {
                "translate" -> {
                    val text = call.argument<String>("text")?.trim().orEmpty()
                    val target = call.argument<String>("target")
                    if (text.isEmpty() || target == null || target !in languages) {
                        reply.error("invalid_arguments", null, null)
                    } else {
                        translate(text, target, reply)
                    }
                }
                "installVoiceData" -> {
                    try {
                        activity.startActivity(Intent(TextToSpeech.Engine.ACTION_INSTALL_TTS_DATA))
                        reply.success(null)
                    } catch (_: ActivityNotFoundException) {
                        reply.error("no_voice_installer", null, null)
                    }
                }
                "download" -> {
                    val clients = (languages - TranslateLanguage.ENGLISH).map {
                        client(it, TranslateLanguage.ENGLISH)
                    }
                    Tasks.whenAll(clients.map { it.downloadModelIfNeeded() })
                        .addOnCompleteListener { task ->
                            clients.forEach { it.close() }
                            if (task.isSuccessful) reply.success(null)
                            else reply.error("download_failed", null, null)
                        }
                }
                else -> reply.notImplemented()
            }
        }
        return channel
    }

    private fun client(source: String, target: String) = Translation.getClient(
        TranslatorOptions.Builder()
            .setSourceLanguage(source)
            .setTargetLanguage(target)
            .build(),
    )

    private fun translate(text: String, target: String, reply: MethodChannel.Result) {
        val identifier = LanguageIdentification.getClient()
        identifier.identifyLanguage(text).addOnCompleteListener { identification ->
            identifier.close()
            val identified = if (identification.isSuccessful) identification.result ?: "und" else "und"
            val source = when {
                identified in languages -> identified
                kana.containsMatchIn(text) -> TranslateLanguage.JAPANESE
                han.containsMatchIn(text) -> TranslateLanguage.CHINESE
                identified == "und" -> TranslateLanguage.ENGLISH
                else -> null
            }
            if (source == null) {
                reply.error("unsupported_source", null, null)
            } else if (source == target) {
                reply.success(text)
            } else {
                val translator = client(source, target)
                translator.downloadModelIfNeeded()
                    .continueWithTask { task ->
                        task.getResult(Exception::class.java)
                        translator.translate(text)
                    }
                    .addOnCompleteListener { result ->
                        translator.close()
                        if (result.isSuccessful) reply.success(result.result)
                        else reply.error("translation_failed", null, null)
                    }
            }
        }
    }
}
