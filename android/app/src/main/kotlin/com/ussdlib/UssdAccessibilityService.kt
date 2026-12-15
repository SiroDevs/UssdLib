package com.ussdlib

import android.accessibilityservice.AccessibilityService
import android.content.Intent
import android.os.Bundle
import android.view.accessibility.AccessibilityEvent
import android.view.accessibility.AccessibilityNodeInfo

// Reads the system USSD dialog and answers it on behalf of the Flutter UI
class UssdAccessibilityService : AccessibilityService() {

    companion object {
        private val dialogPackages = setOf(
            "com.android.phone",
            "com.android.server.telecom",
            "com.samsung.android.incallui",
        )
        private const val BUTTON_CLASS = "android.widget.Button"
        private const val EDIT_CLASS = "android.widget.EditText"
        private const val TEXT_CLASS = "android.widget.TextView"
    }

    override fun onServiceConnected() {
        super.onServiceConnected()
        UssdBridge.service = this
    }

    override fun onUnbind(intent: Intent?): Boolean {
        UssdBridge.service = null
        return super.onUnbind(intent)
    }

    override fun onInterrupt() = Unit

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (!UssdBridge.sessionActive || event == null) return
        if (event.packageName?.toString() !in dialogPackages) return

        val root = findDialogRoot() ?: return
        val message = collectMessage(root)
        if (message.isBlank() || message == UssdBridge.lastMessage) return

        val hasInput = findInput(root) != null
        val buttons = findButtons(root)
        when {
            hasInput -> {
                UssdBridge.lastMessage = message
                UssdBridge.emitMessage(message, true)
            }
            buttons.isNotEmpty() -> {
                UssdBridge.lastMessage = message
                UssdBridge.emitEnded(message)
                buttons.last().performAction(AccessibilityNodeInfo.ACTION_CLICK)
            }
        }
    }

    // Types the reply into the dialog and presses its positive button
    fun reply(text: String): Boolean {
        val root = findDialogRoot() ?: return false
        val input = findInput(root) ?: return false
        val arguments = Bundle().apply {
            putCharSequence(AccessibilityNodeInfo.ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE, text)
        }
        if (!input.performAction(AccessibilityNodeInfo.ACTION_SET_TEXT, arguments)) return false
        return findButtons(root).lastOrNull()
            ?.performAction(AccessibilityNodeInfo.ACTION_CLICK) ?: false
    }

    // Presses the negative button to end the session
    fun dismiss(): Boolean {
        val root = findDialogRoot() ?: return false
        return findButtons(root).firstOrNull()
            ?.performAction(AccessibilityNodeInfo.ACTION_CLICK) ?: false
    }

    private fun findDialogRoot(): AccessibilityNodeInfo? {
        val active = rootInActiveWindow
        if (active != null && active.packageName?.toString() in dialogPackages) return active
        return windows.firstNotNullOfOrNull { window ->
            window.root?.takeIf { it.packageName?.toString() in dialogPackages }
        }
    }

    private fun descendants(node: AccessibilityNodeInfo): List<AccessibilityNodeInfo> {
        val children = (0 until node.childCount).mapNotNull { node.getChild(it) }
        return listOf(node) + children.flatMap { descendants(it) }
    }

    private fun collectMessage(root: AccessibilityNodeInfo): String {
        return descendants(root)
            .filter { it.className?.toString() == TEXT_CLASS && !it.text.isNullOrBlank() }
            .joinToString("\n") { it.text.toString() }
    }

    private fun findInput(root: AccessibilityNodeInfo): AccessibilityNodeInfo? {
        return descendants(root).firstOrNull { it.className?.toString() == EDIT_CLASS }
    }

    private fun findButtons(root: AccessibilityNodeInfo): List<AccessibilityNodeInfo> {
        return descendants(root).filter { it.className?.toString() == BUTTON_CLASS }
    }
}
