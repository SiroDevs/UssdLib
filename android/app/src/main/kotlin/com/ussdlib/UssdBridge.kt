package com.ussdlib

import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.EventChannel

// Shares session state between the Flutter channels and the accessibility service
object UssdBridge {
    var sink: EventChannel.EventSink? = null
    var service: UssdAccessibilityService? = null
    var sessionActive = false
    var lastMessage: String? = null

    private val mainHandler = Handler(Looper.getMainLooper())

    fun begin() {
        sessionActive = true
        lastMessage = null
    }

    fun end() {
        sessionActive = false
        lastMessage = null
    }

    fun emitMessage(text: String, expectsInput: Boolean) {
        emit(mapOf("type" to "message", "text" to text, "expectsInput" to expectsInput))
    }

    fun emitEnded(text: String) {
        end()
        emit(mapOf("type" to "ended", "text" to text, "expectsInput" to false))
    }

    fun emitError(text: String) {
        end()
        emit(mapOf("type" to "error", "text" to text, "expectsInput" to false))
    }

    private fun emit(payload: Map<String, Any?>) {
        mainHandler.post { sink?.success(payload) }
    }
}
