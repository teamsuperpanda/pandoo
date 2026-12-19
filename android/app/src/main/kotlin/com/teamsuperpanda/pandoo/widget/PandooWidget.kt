package com.teamsuperpanda.pandoo.widget

import android.content.Context
import android.content.Intent
import android.net.Uri
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.appwidget.action.actionStartActivity
import androidx.glance.action.clickable
import androidx.glance.appwidget.CheckBox
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.provideContent
import androidx.glance.appwidget.appWidgetBackground
import androidx.glance.background
import androidx.glance.layout.Column
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.padding
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import androidx.compose.ui.graphics.Color
import androidx.glance.color.ColorProvider
import com.teamsuperpanda.pandoo.MainActivity
import com.teamsuperpanda.pandoo.R
import java.time.Instant
import java.time.ZoneId
import java.time.format.DateTimeFormatter
import java.time.format.FormatStyle

/**
 * Android home-screen widget. Renders whatever snapshot the app last wrote and
 * sends every tap back through the `pandoo://` handler, so the app stays the
 * only writer of list data.
 *
 * Not compiled in this change: there is no JDK or Android SDK in the authoring
 * container. See ARCHITECTURE.md, "Home-screen widgets".
 */
class PandooWidget : GlanceAppWidget() {
    override suspend fun provideGlance(context: Context, id: GlanceId) {
        // Read once per update, not per recomposition: the snapshot only
        // changes when the app writes it.
        val snapshot = WidgetSnapshot.read(context)
        provideContent { WidgetContent(context, snapshot) }
    }
}

@Composable
private fun WidgetContent(context: Context, snapshot: WidgetSnapshot?) {
    Column(
        modifier = GlanceModifier
            .fillMaxSize()
            .appWidgetBackground()
            .background(COLOR_BACKGROUND)
            .padding(12.dp),
    ) {
        if (snapshot == null) {
            Text(
                text = context.getString(R.string.widget_empty_title),
                style = TITLE_STYLE,
            )
            Text(
                text = context.getString(R.string.widget_empty_body),
                style = BODY_STYLE,
            )
            return@Column
        }

        Text(
            text = snapshot.title,
            style = TITLE_STYLE,
            modifier = GlanceModifier.clickable(actionStartActivity(openIntent(context, snapshot.openUri))),
        )
        if (snapshot.items.isEmpty()) {
            Text(
                text = context.getString(R.string.widget_empty_body),
                style = BODY_STYLE,
            )
            return@Column
        }
        for (item in snapshot.items) {
            CheckBox(
                checked = false,
                text = labelFor(item),
                style = BODY_STYLE,
                onCheckedChange = actionStartActivity(
                    openIntent(context, item.completeUri),
                ),
            )
        }
    }
}

private fun labelFor(item: WidgetSnapshot.WidgetItem): String {
    val due = item.due?.let(::formatDue) ?: return item.text
    return "${item.text} - $due"
}

/** A localized short date, e.g. "11 Dec". Desugared java.time works on minSdk. */
private fun formatDue(iso: String): String? = runCatching {
    Instant.parse(iso)
        .atZone(ZoneId.systemDefault())
        .format(DateTimeFormatter.ofLocalizedDate(FormatStyle.MEDIUM))
}.getOrNull()

/**
 * Sends a `pandoo://` link into the single Dart handler. Android cannot write
 * Hive from the widget process, so a check-off opens the app, which completes
 * the item and opens its list.
 */
private fun openIntent(context: Context, uri: String): Intent =
    Intent(Intent.ACTION_VIEW, Uri.parse(uri), context, MainActivity::class.java)

// The app's light and dark surfaces; Glance switches on the system setting.
private val COLOR_BACKGROUND = ColorProvider(
    day = Color(0xFFFFFFFF),
    night = Color(0xFF1E1E1E),
)

private val TITLE_STYLE = TextStyle(
    color = ColorProvider(day = Color(0xFF1F1F1F), night = Color(0xFFE6E6E6)),
    fontWeight = FontWeight.Medium,
    fontSize = 16.sp,
)

private val BODY_STYLE = TextStyle(
    color = ColorProvider(day = Color(0xFF1F1F1F), night = Color(0xFFE6E6E6)),
    fontSize = 14.sp,
)
