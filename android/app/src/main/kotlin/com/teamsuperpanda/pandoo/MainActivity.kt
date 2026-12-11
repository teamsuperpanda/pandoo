package com.teamsuperpanda.pandoo

import android.content.Intent
import android.os.Bundle
import androidx.core.view.WindowCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import com.teamsuperpanda.pandoo.widget.WidgetBridge

/**
 * Reads text shared through ACTION_SEND or ACTION_PROCESS_TEXT and hands it to
 * Dart, which opens the quick-add preview. A cold start carries the text in the
 * launching intent; a warm one arrives through onNewIntent.
 */
class MainActivity : FlutterActivity() {
    private var sharedText: String? = null
    private var channel: MethodChannel? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        WindowCompat.setDecorFitsSystemWindows(window, false)
        super.onCreate(savedInstanceState)
        sharedText = textFrom(intent)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).apply {
            setMethodCallHandler { call, result ->
                if (call.method == "initialText") {
                    result.success(sharedText)
                    sharedText = null
                } else {
                    result.notImplemented()
                }
            }
        }
        // The home-screen widget's snapshot and its redraw request.
        WidgetBridge.register(this, flutterEngine.dartExecutor.binaryMessenger)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val text = textFrom(intent) ?: return
        channel?.invokeMethod("sharedText", text)
    }

    private fun textFrom(intent: Intent?): String? = when (intent?.action) {
        Intent.ACTION_SEND ->
            intent?.getStringExtra(Intent.EXTRA_TEXT)?.takeIf { it.isNotBlank() }
        Intent.ACTION_PROCESS_TEXT ->
            intent?.getCharSequenceExtra(Intent.EXTRA_PROCESS_TEXT)?.toString()?.takeIf { it.isNotBlank() }
        else -> null
    }

    private companion object {
        const val CHANNEL = "pandoo/quick_add_intent"
    }
}
