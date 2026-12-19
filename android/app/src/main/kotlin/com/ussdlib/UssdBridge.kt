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

    // True while the session runs through TelephonyManager, with no system dialog
    var inApp = false
    var inAppSubscriptionId: Int? = null

    // Changes on every dial so late callbacks of an old session can be ignored
    var sessionToken = 0
        private set

    private val mainHandler = Handler(Looper.getMainLooper())

    fun begin() {
        sessionActive = true
        lastMessage = null
        inApp = false
        inAppSubscriptionId = null
        sessionToken++
    }

    fun end() {
        sessionActive = false
        lastMessage = null
        inApp = false
        inAppSubscriptionId = null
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
