package com.teamsuperpanda.pandoo.widget

import android.content.Context
import org.json.JSONObject

/**
 * The data contract the app writes and both home-screen widgets read.
 *
 * Dart renders the document (lib/core/widget_snapshot.dart) and hands it over
 * the `pandoo/widget` channel, so the widget never touches the Hive boxes and
 * both platforms show the same selection, order and links.
 */
data class WidgetSnapshot(
    val title: String,
    val openUri: String,
    val items: List<WidgetItem>,
) {
    data class WidgetItem(
        val id: String,
        val text: String,
        /** ISO-8601 UTC instant, or null when the item has no due date. */
        val due: String?,
        /** `pandoo://` link that completes the item. */
        val completeUri: String,
    )

    companion object {
        /** SharedPreferences file, private to the app. */
        const val preferences = "pandoo_widget"
        const val key = "snapshot"

        /** Null when the app has not written yet, or the document is broken. */
        fun read(context: Context): WidgetSnapshot? {
            val json = context
                .getSharedPreferences(preferences, Context.MODE_PRIVATE)
                .getString(key, null) ?: return null
            return runCatching {
                val root = JSONObject(json)
                val items = root.getJSONArray("items")
                WidgetSnapshot(
                    title = root.getString("title"),
                    openUri = root.getString("openUri"),
                    items = (0 until items.length()).map { index ->
                        val item = items.getJSONObject(index)
                        WidgetItem(
                            id = item.getString("id"),
                            text = item.getString("text"),
                            due = if (item.isNull("due")) null else item.getString("due"),
                            completeUri = item.getString("completeUri"),
                        )
                    },
                )
            }.getOrNull()
        }
    }
}
