package com.ussdlib

import android.annotation.SuppressLint
import android.app.Activity
import android.content.Intent
import android.net.Uri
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

    fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "dial" -> dial(call, result)
            "reply" -> result.success(UssdBridge.service?.reply(call.argument<String>("text").orEmpty()) == true)
            "cancel" -> {
                UssdBridge.service?.dismiss()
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
            if (UssdBridge.service != null) dialWithIntent(code, subscriptionId)
            else dialWithRequest(code, subscriptionId)
            result.success(null)
        } catch (error: SecurityException) {
            UssdBridge.end()
            result.error("permission_denied", error.message, null)
        }
    }

    // Interactive path: the system dialer shows the dialog, the service reads it
    private fun dialWithIntent(code: String, subscriptionId: Int?) {
        val intent = Intent(Intent.ACTION_CALL, Uri.fromParts("tel", code, null))
        phoneAccountFor(subscriptionId)?.let {
            intent.putExtra(TelecomManager.EXTRA_PHONE_ACCOUNT_HANDLE, it)
        }
        activity.startActivity(intent)
    }

    // Single-response path used when the accessibility service is off
    private fun dialWithRequest(code: String, subscriptionId: Int?) {
        val base = activity.getSystemService(TelephonyManager::class.java)
        val telephony = subscriptionId?.let { base.createForSubscriptionId(it) } ?: base
        val callback = object : TelephonyManager.UssdResponseCallback() {
            override fun onReceiveUssdResponse(
                telephonyManager: TelephonyManager,
                request: String,
                response: CharSequence,
            ) = UssdBridge.emitEnded(response.toString())

            override fun onReceiveUssdResponseFailed(
                telephonyManager: TelephonyManager,
                request: String,
                failureCode: Int,
            ) = UssdBridge.emitError(failureCode.toString())
        }
        telephony.sendUssdRequest(code, callback, Handler(Looper.getMainLooper()))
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
