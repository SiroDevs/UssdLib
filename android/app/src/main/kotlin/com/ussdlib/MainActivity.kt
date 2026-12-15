package com.ussdlib

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        val controller = UssdController(this)

        MethodChannel(messenger, "com.ussdlib/ussd").setMethodCallHandler(controller::onMethodCall)
        EventChannel(messenger, "com.ussdlib/ussd_events").setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    UssdBridge.sink = events
                }

                override fun onCancel(arguments: Any?) {
                    UssdBridge.sink = null
                }
            },
        )
    }
}
