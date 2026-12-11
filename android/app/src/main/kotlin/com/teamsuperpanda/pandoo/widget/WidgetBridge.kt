package com.teamsuperpanda.pandoo.widget

import android.content.Context
import androidx.glance.appwidget.updateAll
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch

/**
 * The `pandoo/widget` channel: the app hands over the snapshot document
 * (lib/services/widget/widget_snapshot_sink.dart) and the widget is asked to
 * redraw. The app is the only writer, so a write is also the refresh trigger.
 */
object WidgetBridge {
    const val CHANNEL = "pandoo/widget"

    fun register(context: Context, messenger: BinaryMessenger) {
        val appContext = context.applicationContext
        MethodChannel(messenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "save" -> {
                    val json = call.arguments as? String
                    if (json == null) {
                        result.error("bad_args", "save expects the snapshot JSON", null)
                        return@setMethodCallHandler
                    }
                    appContext
                        .getSharedPreferences(WidgetSnapshot.preferences, Context.MODE_PRIVATE)
                        .edit()
                        .putString(WidgetSnapshot.key, json)
                        .apply()
                    result.success(null)
                    CoroutineScope(Dispatchers.IO).launch {
                        PandooWidget().updateAll(appContext)
                    }
                }
                else -> result.notImplemented()
            }
        }
    }
}
