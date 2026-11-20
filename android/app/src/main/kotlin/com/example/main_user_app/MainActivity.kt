package com.example.main_user_app

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.os.Build
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity(), AudioManager.OnAudioFocusChangeListener {

    private val CHANNEL = "com.udur.shots/audio_focus"
    private var methodChannel: MethodChannel? = null
    private var audioManager: AudioManager? = null
    private var focusRequest: AudioFocusRequest? = null
    private var hasFocus = false

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        audioManager = getSystemService(Context.AUDIO_SERVICE) as AudioManager

        methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        methodChannel?.setMethodCallHandler { call: MethodCall, result: MethodChannel.Result ->
            when (call.method) {
                "requestAudioFocus" -> {
                    val granted = requestFocus()
                    result.success(granted)
                }
                "abandonAudioFocus" -> {
                    val abandoned = abandonFocus()
                    result.success(abandoned)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun requestFocus(): Boolean {
        if (audioManager == null) return false

        val res = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val playbackAttributes = AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_MEDIA)
                .setContentType(AudioAttributes.CONTENT_TYPE_MOVIE)
                .build()

            val req = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN)
                .setAudioAttributes(playbackAttributes)
                .setAcceptsDelayedFocusGain(false)
                .setOnAudioFocusChangeListener(this)
                .build()
            focusRequest = req
            audioManager!!.requestAudioFocus(req)
        } else {
            @Suppress("DEPRECATION")
            audioManager!!.requestAudioFocus(
                this,
                AudioManager.STREAM_MUSIC,
                AudioManager.AUDIOFOCUS_GAIN
            )
        }

        hasFocus = (res == AudioManager.AUDIOFOCUS_REQUEST_GRANTED)
        return hasFocus
    }

    private fun abandonFocus(): Boolean {
        if (audioManager == null) return false
        val res = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            focusRequest?.let { audioManager!!.abandonAudioFocusRequest(it) } ?: AudioManager.AUDIOFOCUS_REQUEST_GRANTED
        } else {
            @Suppress("DEPRECATION")
            audioManager!!.abandonAudioFocus(this)
        }
        hasFocus = false
        focusRequest = null
        return res == AudioManager.AUDIOFOCUS_REQUEST_GRANTED
    }

    override fun onAudioFocusChange(focusChange: Int) {
        when (focusChange) {
            AudioManager.AUDIOFOCUS_GAIN -> {
                hasFocus = true
                runOnUiThread {
                    methodChannel?.invokeMethod("onAudioFocusChange", "gain")
                }
            }
            AudioManager.AUDIOFOCUS_LOSS -> {
                hasFocus = false
                runOnUiThread {
                    methodChannel?.invokeMethod("onAudioFocusChange", "loss")
                }
            }
            AudioManager.AUDIOFOCUS_LOSS_TRANSIENT -> {
                hasFocus = false
                runOnUiThread {
                    methodChannel?.invokeMethod("onAudioFocusChange", "lossTransient")
                }
            }
            AudioManager.AUDIOFOCUS_LOSS_TRANSIENT_CAN_DUCK -> {
                runOnUiThread {
                    methodChannel?.invokeMethod("onAudioFocusChange", "duck")
                }
            }
        }
    }
}

