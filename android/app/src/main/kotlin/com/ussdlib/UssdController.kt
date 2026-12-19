package com.ussdlib

import android.annotation.SuppressLint
import android.annotation.TargetApi
import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import android.telecom.PhoneAccountHandle
import android.telecom.TelecomManager
import android.telephony.SubscriptionManager
import android.telephony.TelephonyManager
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

// Handles Flutter method calls for dialing, replying and SIM discovery
class UssdController(private val activity: Activity) {

    private companion object {
        // The telephony API does not say whether the network wants an answer,
        // so the reply text is checked for a menu or a prompt
        val MENU_LINE = Regex("(?m)^\\s*\\d{1,2}\\s*[.):\\-]")
        val PROMPT_WORD = Regex(
            "(?i)\\b(enter|reply|select|choose|press|key in|ingiza|chagua|weka|jibu)\\b",
        )

        fun expectsReply(text: String): Boolean {
            val trimmed = text.trimEnd()
            return MENU_LINE.containsMatchIn(text) ||
                PROMPT_WORD.containsMatchIn(text) ||
                trimmed.endsWith(":") ||
                trimmed.endsWith("?")
        }
    }

    fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "dial" -> dial(call, result)
            "reply" -> reply(call, result)
            "cancel" -> {
                if (!UssdBridge.inApp) UssdBridge.service?.dismiss()
                UssdBridge.end()
                result.success(null)
            }
            "getSims" -> result.success(activeSims())
            "isAccessibilityEnabled" -> result.success(UssdBridge.service != null)
            "openAccessibilitySettings" -> {
                activity.startActivity(Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS))
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun dial(call: MethodCall, result: MethodChannel.Result) {
        val code = call.argument<String>("code")
        if (code.isNullOrBlank()) {
            result.error("invalid_code", "Missing USSD code", null)
            return
        }
        val subscriptionId = call.argument<Int>("subscriptionId")
        UssdBridge.begin()
        try {
            when {
                // Main path: the app talks to the network itself, no system dialog
                Build.VERSION.SDK_INT >= Build.VERSION_CODES.O ->
                    requestInApp(code, subscriptionId, firstRequest = true)
                UssdBridge.service != null -> dialWithIntent(code, subscriptionId)
                else -> {
                    UssdBridge.end()
                    result.error("unsupported", "USSD needs Android 8 or the accessibility service", null)
                    return
                }
            }
            result.success(null)
        } catch (error: SecurityException) {
            UssdBridge.end()
            result.error("permission_denied", error.message, null)
        }
    }

    private fun reply(call: MethodCall, result: MethodChannel.Result) {
        val text = call.argument<String>("text").orEmpty()
        if (!UssdBridge.inApp) {
            result.success(UssdBridge.service?.reply(text) == true)
            return
        }
        try {
            requestInApp(text, UssdBridge.inAppSubscriptionId, firstRequest = false)
            result.success(true)
        } catch (error: SecurityException) {
            result.success(false)
        }
    }

    // Sends the code, or a menu reply, straight to the network. The answer comes
    // back as text, so the system USSD dialog never opens.
    @TargetApi(Build.VERSION_CODES.O)
    private fun requestInApp(text: String, subscriptionId: Int?, firstRequest: Boolean) {
        val base = activity.getSystemService(TelephonyManager::class.java)
        val telephony = subscriptionId?.let { base.createForSubscriptionId(it) } ?: base
        val token = UssdBridge.sessionToken
        UssdBridge.inApp = true
        UssdBridge.inAppSubscriptionId = subscriptionId

        val callback = object : TelephonyManager.UssdResponseCallback() {
            override fun onReceiveUssdResponse(
                telephonyManager: TelephonyManager,
                request: String,
                response: CharSequence,
            ) {
                if (token != UssdBridge.sessionToken || !UssdBridge.sessionActive) return
                val message = response.toString()
                if (expectsReply(message)) UssdBridge.emitMessage(message, true)
                else UssdBridge.emitEnded(message)
            }

            override fun onReceiveUssdResponseFailed(
                telephonyManager: TelephonyManager,
                request: String,
                failureCode: Int,
            ) {
                if (token != UssdBridge.sessionToken || !UssdBridge.sessionActive) return
                if (firstRequest && UssdBridge.service != null) fallBackToDialog(text, subscriptionId)
                else UssdBridge.emitError(failureCode.toString())
            }
        }
        telephony.sendUssdRequest(text, callback, Handler(Looper.getMainLooper()))
    }

    // Last resort when the network refuses the direct request: the system
    // dialer shows its dialog and the accessibility service reads it
    private fun fallBackToDialog(code: String, subscriptionId: Int?) {
        UssdBridge.inApp = false
        try {
            dialWithIntent(code, subscriptionId)
        } catch (error: SecurityException) {
            UssdBridge.emitError("permission_denied")
        }
    }

    private fun dialWithIntent(code: String, subscriptionId: Int?) {
        val intent = Intent(Intent.ACTION_CALL, Uri.fromParts("tel", code, null))
        phoneAccountFor(subscriptionId)?.let {
            intent.putExtra(TelecomManager.EXTRA_PHONE_ACCOUNT_HANDLE, it)
        }
        activity.startActivity(intent)
    }

    @SuppressLint("MissingPermission")
    private fun phoneAccountFor(subscriptionId: Int?): PhoneAccountHandle? {
        if (subscriptionId == null) return null
        val telecom = activity.getSystemService(TelecomManager::class.java)
        val telephony = activity.getSystemService(TelephonyManager::class.java)
        return telecom.callCapablePhoneAccounts.firstOrNull {
            telephony.createForPhoneAccountHandle(it)?.subscriptionId == subscriptionId
        }
    }

    @SuppressLint("MissingPermission")
    private fun activeSims(): List<Map<String, Any?>> {
        val manager = activity.getSystemService(SubscriptionManager::class.java)
        return manager.activeSubscriptionInfoList.orEmpty().map {
            mapOf(
                "subscriptionId" to it.subscriptionId,
                "slotIndex" to it.simSlotIndex,
                "carrierName" to it.carrierName?.toString().orEmpty(),
            )
        }
    }
}
