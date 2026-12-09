package net.neuro9.lmmini

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider

class LMMiniWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        WidgetHelpers.safely("Stats") {
            update(context, appWidgetManager, appWidgetIds, widgetData)
        }
    }

    private fun update(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        // Token totals pass two billion for heavy users and are then saved
        // as a Long.
        val msgCount = WidgetHelpers.int(widgetData, "total_messages")
        val tokensIn = (WidgetHelpers.long(widgetData, "total_tokens_in") / 1000)
            .coerceAtMost(Int.MAX_VALUE.toLong()).toInt()
        val tokensOut = (WidgetHelpers.long(widgetData, "total_tokens_out") / 1000)
            .coerceAtMost(Int.MAX_VALUE.toLong()).toInt()
        val isPremium = WidgetHelpers.bool(widgetData, "is_premium")
        val prompt = WidgetHelpers.string(widgetData, "automated_prompt")
            ?: context.getString(R.string.widget_tap_to_chat)

        appWidgetIds.forEach { widgetId ->
            val views = RemoteViews(context.packageName, R.layout.widget_layout).apply {
                setTextViewText(R.id.widget_header, context.getString(R.string.widget_app_stats))
                setTextViewText(
                    R.id.widget_stat_messages,
                    context.getString(R.string.widget_messages, msgCount),
                )
                setTextViewText(
                    R.id.widget_stat_tokens_in,
                    context.getString(R.string.widget_tokens_in, tokensIn),
                )
                setTextViewText(
                    R.id.widget_stat_tokens_out,
                    context.getString(R.string.widget_tokens_out, tokensOut),
                )
                setTextViewText(R.id.widget_subtitle, prompt)
                setViewVisibility(
                    R.id.widget_premium_badge,
                    if (isPremium) View.VISIBLE else View.GONE,
                )

                val newChatUri = Uri.parse("lmmini://newchat")
                val baseCode = widgetId * 100
                setOnClickPendingIntent(
                    R.id.widget_container,
                    WidgetHelpers.launchIntent(context, newChatUri, baseCode),
                )
                setOnClickPendingIntent(
                    R.id.widget_new_chat,
                    WidgetHelpers.launchIntent(context, newChatUri, baseCode + 1),
                )
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
