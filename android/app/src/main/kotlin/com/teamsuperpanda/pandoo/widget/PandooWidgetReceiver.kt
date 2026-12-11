package com.teamsuperpanda.pandoo.widget

import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.GlanceAppWidgetReceiver

/** Hosts [PandooWidget]; declared in AndroidManifest.xml. */
class PandooWidgetReceiver : GlanceAppWidgetReceiver() {
    override val glanceAppWidget: GlanceAppWidget = PandooWidget()
}
