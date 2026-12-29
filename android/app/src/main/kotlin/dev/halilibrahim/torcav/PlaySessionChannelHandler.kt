package dev.halilibrahim.torcav

import android.content.Context
import android.content.Intent
import android.content.pm.ApplicationInfo
import android.graphics.Bitmap
import android.graphics.Canvas
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import android.provider.Telephony
import android.telecom.TelecomManager
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.util.concurrent.Executors

/**
 * `torcav/play_session` (method) and `torcav/play_session/state` (event).
 *
 * The app list never leaves the phone: it fills the picker and decides what
 * is paused.
 */
class PlaySessionChannelHandler(private val context: Context) : MethodChannel.MethodCallHandler {
    companion object {
        const val METHOD_CHANNEL = "torcav/play_session"
        const val EVENT_CHANNEL = "torcav/play_session/state"
        private const val ICON_PX = 96
        private const val DOWNLOADS = "com.android.providers.downloads"
    }

    private val worker = Executors.newFixedThreadPool(2)
    private val main = Handler(Looper.getMainLooper())

    fun register(messenger: BinaryMessenger) {
        MethodChannel(messenger, METHOD_CHANNEL).setMethodCallHandler(this)
        EventChannel(messenger, EVENT_CHANNEL).setStreamHandler(PlaySessionBus)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "listApps" -> background(result) { listApps() }
            "appIcon" -> background(result) { icon(call.argument<String>("package").orEmpty()) }
            "check" -> background(result) { LinkProbe(context).check() }
            "preflight" -> result.success(
                mapOf(
                    // No prepare() here: it would cut another app's VPN.
                    "otherVpnActive" to StabilizerNetworkState.otherVpnActive(context),
                    "canFloat" to PingHudActivity.canFloat(context),
                    "needsWindow" to !LowLatencyWifi.worksFromBehind,
                ),
            )
            "start" -> start(call, result)
            "stop" -> {
                PlaySessionService.stop(context)
                result.success(null)
            }
            "lastSummary" -> result.success(PlaySessionService.lastSummary(context))
            "openInternetPanel" -> {
                val action =
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) Settings.Panel.ACTION_INTERNET_CONNECTIVITY
                    else Settings.ACTION_WIFI_SETTINGS
                try {
                    context.startActivity(Intent(action).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
                    result.success(true)
                } catch (_: Exception) {
                    result.success(false)
                }
            }
            else -> result.notImplemented()
        }
    }

    private fun start(call: MethodCall, result: MethodChannel.Result) {
        val focus = call.argument<String>("package")
        if (focus.isNullOrEmpty()) return result.error("BAD_ARG", "package required", null)
        val label = call.argument<String>("label") ?: focus
        val keepOpen = call.argument<List<String>>("keepOpen").orEmpty().toSet() + focus
        PlaySessionBus.useStrings(call.argument<Map<String, String>>("strings").orEmpty())
        val pause = if (call.argument<Boolean>("pauseOthers") == true) pausable(keepOpen) else emptyList()
        PlaySessionService.start(context, focus, label, pause)
        if (PingHudActivity.canFloat(context)) {
            // The window opens on the session's state, so let it exist first.
            main.postDelayed({ context.startActivity(PingHudActivity.floating(context)) }, 250)
        } else {
            context.packageManager.getLaunchIntentForPackage(focus)?.let {
                context.startActivity(it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
            }
        }
        result.success(true)
    }

    private fun launchable(): List<ApplicationInfo> {
        val pm = context.packageManager
        return pm.queryIntentActivities(
            Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER), 0,
        ).mapNotNull { it.activityInfo?.applicationInfo }.distinctBy { it.packageName }
    }

    /** The phone's own call and message apps, whatever the maker calls them. */
    private fun phoneAndMessages(): List<String> = listOfNotNull(
        try { Telephony.Sms.getDefaultSmsPackage(context) } catch (_: Exception) { null },
        context.getSystemService(TelecomManager::class.java)?.defaultDialerPackage,
    )

    private fun pausable(chosen: Set<String>): List<String> {
        val keepOpen = chosen + phoneAndMessages()
        val pm = context.packageManager
        fun info(name: String) = try { pm.getApplicationInfo(name, 0) } catch (_: Exception) { null }
        val installed = (launchable() + listOfNotNull(info(DOWNLOADS)))
            .map { PausePlan.App(it.packageName, it.uid) }
        return PausePlan.toPause(
            installed = installed,
            keepOpen = keepOpen,
            self = context.packageName,
            keepUids = (PausePlan.PLUMBING + keepOpen).mapNotNull { info(it)?.uid }.toSet(),
        )
    }

    private fun listApps(): List<Map<String, Any?>> {
        val pm = context.packageManager
        val own = phoneAndMessages()
        return launchable()
            .filter { it.packageName != context.packageName }
            .map {
                mapOf(
                    "package" to it.packageName,
                    "label" to pm.getApplicationLabel(it).toString(),
                    "kind" to when {
                        isGame(it) -> "game"
                        it.packageName in PausePlan.TALK || it.packageName in own -> "talk"
                        else -> "other"
                    },
                )
            }
    }

    @Suppress("DEPRECATION")
    private fun isGame(app: ApplicationInfo): Boolean =
        (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O && app.category == ApplicationInfo.CATEGORY_GAME) ||
            app.flags and ApplicationInfo.FLAG_IS_GAME != 0

    private fun icon(name: String): ByteArray? = try {
        val drawable = context.packageManager.getApplicationIcon(name)
        val bitmap = Bitmap.createBitmap(ICON_PX, ICON_PX, Bitmap.Config.ARGB_8888)
        drawable.setBounds(0, 0, ICON_PX, ICON_PX)
        drawable.draw(Canvas(bitmap))
        ByteArrayOutputStream().also { bitmap.compress(Bitmap.CompressFormat.PNG, 100, it) }.toByteArray()
    } catch (_: Exception) {
        null
    }

    private fun background(result: MethodChannel.Result, work: () -> Any?) {
        worker.execute {
            val value = try { work() } catch (_: Exception) { null }
            main.post { result.success(value) }
        }
    }
}
