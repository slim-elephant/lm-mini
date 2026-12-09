package net.neuro9.lmmini

import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.net.Uri
import android.os.Build
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import org.json.JSONArray
import org.json.JSONObject
import java.util.concurrent.TimeUnit

object WidgetHelpers {
    const val DEFAULT_PURPLE = 0xFF7E57C2.toInt()

    fun launchIntent(context: Context, uri: Uri, requestCode: Int): PendingIntent {
        val intent = Intent(context, MainActivity::class.java).apply {
            data = uri
            action = HomeWidgetLaunchIntent.HOME_WIDGET_LAUNCH_ACTION
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        var flags = PendingIntent.FLAG_UPDATE_CURRENT
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            flags = flags or PendingIntent.FLAG_IMMUTABLE
        }
        return PendingIntent.getActivity(context, requestCode, intent, flags)
    }

    // home_widget saves a Dart int as an Int or a Long depending on its size,
    // and an older version of the app may have saved a key as another type.
    // getInt / getBoolean / getString throw ClassCastException on a
    // mismatch, which crashes the app from the widget. These never throw.

    private fun raw(widgetData: SharedPreferences, key: String): Any? = try {
        widgetData.all[key]
    } catch (_: Exception) {
        null
    }

    fun long(widgetData: SharedPreferences, key: String, fallback: Long = 0L): Long =
        when (val value = raw(widgetData, key)) {
            is Long -> value
            is Int -> value.toLong()
            is Number -> value.toLong()
            is String -> value.trim().toLongOrNull() ?: fallback
            else -> fallback
        }

    fun int(widgetData: SharedPreferences, key: String, fallback: Int = 0): Int =
        long(widgetData, key, fallback.toLong())
            .coerceIn(Int.MIN_VALUE.toLong(), Int.MAX_VALUE.toLong())
            .toInt()

    fun bool(widgetData: SharedPreferences, key: String, fallback: Boolean = false): Boolean =
        when (val value = raw(widgetData, key)) {
            is Boolean -> value
            is Number -> value.toInt() != 0
            is String -> value.equals("true", ignoreCase = true) || value == "1"
            else -> fallback
        }

    fun string(widgetData: SharedPreferences, key: String): String? =
        when (val value = raw(widgetData, key)) {
            null -> null
            is String -> value
            else -> value.toString()
        }

    /** Runs a widget update; a failure is logged, never thrown into the app. */
    inline fun safely(widget: String, update: () -> Unit) {
        try {
            update()
        } catch (t: Throwable) {
            android.util.Log.e("LMMiniWidget", "$widget update failed", t)
        }
    }

    fun jsonArray(widgetData: SharedPreferences, key: String): JSONArray {
        val raw = string(widgetData, key) ?: return JSONArray()
        return try {
            JSONArray(raw)
        } catch (_: Exception) {
            JSONArray()
        }
    }

    fun colorFromHex(hex: String?): Int {
        if (hex.isNullOrBlank()) return DEFAULT_PURPLE
        var value = hex.trim().removePrefix("#")
        if (value.length == 6) value = "FF$value"
        if (value.length != 8) return DEFAULT_PURPLE
        return try {
            value.toLong(16).toInt()
        } catch (_: Exception) {
            DEFAULT_PURPLE
        }
    }

    fun relativeTime(context: Context, epochMs: Long): String {
        if (epochMs <= 0L) return ""
        val seconds = TimeUnit.MILLISECONDS.toSeconds(
            System.currentTimeMillis() - epochMs,
        ).coerceAtLeast(0)
        return when {
            seconds < 60 -> context.getString(R.string.widget_time_just_now)
            seconds < 3600 -> context.getString(
                R.string.widget_time_minutes,
                (seconds / 60).toInt(),
            )
            seconds < 86_400 -> context.getString(
                R.string.widget_time_hours,
                (seconds / 3600).toInt(),
            )
            else -> context.getString(
                R.string.widget_time_days,
                (seconds / 86_400).toInt(),
            )
        }
    }

    fun jsonString(obj: JSONObject, key: String): String? {
        if (!obj.has(key) || obj.isNull(key)) return null
        val value = obj.optString(key, "")
        return value.ifEmpty { null }
    }

    fun jsonInt(obj: JSONObject, key: String): Int = obj.optInt(key, 0)
}
