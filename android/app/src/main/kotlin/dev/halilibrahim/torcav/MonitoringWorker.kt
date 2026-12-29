package dev.halilibrahim.torcav

import android.Manifest
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.net.wifi.ScanResult
import android.net.wifi.WifiManager
import android.os.Build
import android.os.PowerManager
import android.util.Log
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.ExistingWorkPolicy
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.Worker
import androidx.work.WorkerParameters
import org.json.JSONArray
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.InetAddress
import java.net.URL
import java.util.concurrent.CountDownLatch
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

/**
 * Periodic background check of the home connection, WorkManager edition.
 *
 * Two layers:
 *  1. **Location-free (always on).** Does the Wi-Fi reach the internet, does
 *     the modem's DNS answer, how strong is the signal ([ConnectivityRules]).
 *     None of this needs location access, so it works from the background
 *     on every Android version.
 *  2. **Access-point watch (opt-in).** Which access point the phone is on
 *     and how many networks are around ([MonitorRules]). Android 10+ hides
 *     scan results and the BSSID from background work unless the user
 *     granted location "all the time"; without it this layer is skipped —
 *     it used to run blind, silently finding nothing.
 *
 * Findings are queued in SharedPreferences for the app to import (the
 * Status screen reports them as "while the app was closed"); problem
 * transitions also post a notification with Dart-supplied localized text.
 */
class MonitoringWorker(
    appContext: Context,
    params: WorkerParameters,
) : Worker(appContext, params) {

    companion object {
        private const val TAG = "TorcavMonitor"
        private const val CHANNEL_ID = "torcav_background_monitor"

        private const val UNIQUE_PERIODIC = "torcav_monitor_periodic"
        private const val UNIQUE_PRIME = "torcav_monitor_prime"

        private const val PREFS = "torcav_monitor"
        private const val KEY_LAST_BSSID = "lastBssid" // legacy, cleared on cancel
        private const val KEY_KNOWN_APS = "knownAccessPoints"
        private const val KEY_LAST_COUNT = "lastCount"
        private const val KEY_PROBLEM = "connProblem"
        private const val KEY_PROBLEM_SINCE = "connProblemSince"
        private const val KEY_WEAK = "connWeak"
        private const val KEY_LAST_RUN = "lastRunAtMs"
        private const val KEY_EVENTS = "eventQueue"
        private const val STRING_PREFIX = "str_"

        /** WorkManager's floor for periodic work. */
        private const val MIN_INTERVAL_MS = 15L * 60_000L

        private const val SCAN_AWAIT_SECONDS = 12L

        /** A failed check is repeated after this before it counts. */
        private const val CONFIRM_DELAY_MS = 15_000L

        private const val CHECK_URL = "https://connectivitycheck.gstatic.com/generate_204"
        private const val CHECK_HOST = "connectivitycheck.gstatic.com"
        private const val PUBLIC_RESOLVER = "1.1.1.1"
        private const val NET_TIMEOUT_MS = 5_000

        /** Bound the queue so an unopened app doesn't grow prefs forever. */
        private const val MAX_EVENTS = 100

        private const val NOTIFY_UNFAMILIAR_AP = 4241
        private const val NOTIFY_ENV_SHIFT = 4242
        private const val NOTIFY_CONNECTIVITY = 4243

        private val eventLock = Any()

        /**
         * Schedules (or re-schedules with fresh interval/strings) the
         * periodic watch, plus an immediate one-shot run so the baseline
         * snapshot is captured now instead of one interval from now.
         */
        fun schedule(context: Context, tickMs: Long, strings: Map<String, String>) {
            val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
            strings.forEach { (k, v) -> prefs.putString("$STRING_PREFIX$k", v) }
            prefs.apply()

            val interval = tickMs.coerceAtLeast(MIN_INTERVAL_MS)
            WorkManager.getInstance(context).enqueueUniquePeriodicWork(
                UNIQUE_PERIODIC,
                ExistingPeriodicWorkPolicy.UPDATE,
                PeriodicWorkRequestBuilder<MonitoringWorker>(
                    interval,
                    TimeUnit.MILLISECONDS,
                ).build(),
            )
            WorkManager.getInstance(context).enqueueUniqueWork(
                UNIQUE_PRIME,
                ExistingWorkPolicy.REPLACE,
                OneTimeWorkRequestBuilder<MonitoringWorker>().build(),
            )
        }

        fun cancel(context: Context) {
            WorkManager.getInstance(context).cancelUniqueWork(UNIQUE_PERIODIC)
            WorkManager.getInstance(context).cancelUniqueWork(UNIQUE_PRIME)
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit()
                .remove(KEY_LAST_BSSID)
                .remove(KEY_KNOWN_APS)
                .remove(KEY_LAST_COUNT)
                .remove(KEY_PROBLEM)
                .remove(KEY_PROBLEM_SINCE)
                .remove(KEY_WEAK)
                .apply()
        }

        /**
         * "Delete all my data": what was seen goes, the schedule and its
         * notification wording stay.
         */
        fun wipeData(context: Context) = synchronized(eventLock) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit()
                .remove(KEY_EVENTS)
                .remove(KEY_LAST_BSSID)
                .remove(KEY_KNOWN_APS)
                .remove(KEY_LAST_COUNT)
                .remove(KEY_PROBLEM)
                .remove(KEY_PROBLEM_SINCE)
                .remove(KEY_WEAK)
                .remove(KEY_LAST_RUN)
                .commit()
        }

        /** What the settings screen shows about the watch. */
        fun status(context: Context): Map<String, Any?> {
            val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            return mapOf(
                "lastRunAtMs" to prefs.getLong(KEY_LAST_RUN, 0L).takeIf { it > 0 },
                "accessPointWatch" to hasBackgroundLocation(context),
                "accessPointWatchAvailable" to accessPointWatchAvailable(context),
                "batteryRestricted" to batteryRestricted(context),
            )
        }

        /**
         * Whether this build has the access-point layer at all: only when the
         * manifest declares background location, which Play grants to few
         * apps. Older Android would not need the entry, but the privacy texts
         * say location is not used while the app is closed, on every version.
         */
        private fun accessPointWatchAvailable(context: Context): Boolean {
            val declared = context.packageManager
                .getPackageInfo(context.packageName, PackageManager.GET_PERMISSIONS)
                .requestedPermissions
            return declared?.contains(
                Manifest.permission.ACCESS_BACKGROUND_LOCATION,
            ) == true
        }

        /** Android may delay or drop the checks to save battery. */
        private fun batteryRestricted(context: Context): Boolean {
            val power = context.getSystemService(PowerManager::class.java)
                ?: return false
            return !power.isIgnoringBatteryOptimizations(context.packageName)
        }

        /** Queued findings as a JSON array string; the queue is kept. */
        fun peekEvents(context: Context): String = synchronized(eventLock) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString(KEY_EVENTS, "[]") ?: "[]"
        }

        /** Drops findings logged at or before [upToMs]; the app stored them. */
        fun ackEvents(context: Context, upToMs: Long) = synchronized(eventLock) {
            val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            val kept = JSONArray()
            val all = readArray(prefs.getString(KEY_EVENTS, "[]"))
            for (i in 0 until all.length()) {
                val e = all.optJSONObject(i) ?: continue
                if (e.optLong("atMs", 0L) > upToMs) kept.put(e)
            }
            prefs.edit().putString(KEY_EVENTS, kept.toString()).commit()
        }

        /**
         * Background scan results and the BSSID need location "all the time"
         * on Android 10+; before that, foreground location was enough.
         */
        fun hasBackgroundLocation(context: Context): Boolean {
            if (!accessPointWatchAvailable(context)) return false
            val fine = ContextCompat.checkSelfPermission(
                context,
                Manifest.permission.ACCESS_FINE_LOCATION,
            ) == PackageManager.PERMISSION_GRANTED
            if (!fine) return false
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) return true
            return ContextCompat.checkSelfPermission(
                context,
                Manifest.permission.ACCESS_BACKGROUND_LOCATION,
            ) == PackageManager.PERMISSION_GRANTED
        }

        private fun readArray(raw: String?): JSONArray = try {
            JSONArray(raw ?: "[]")
        } catch (_: Exception) {
            JSONArray()
        }
    }

    private val prefs by lazy {
        applicationContext.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
    }

    override fun doWork(): Result {
        // A Wi-Fi scan takes the radio off the channel; not mid-game.
        if (PlaySessionService.isRunning()) return Result.success()
        try {
            checkConnection()
        } catch (e: Exception) {
            Log.e(TAG, "Connection check failed", e)
        }
        try {
            if (hasBackgroundLocation(applicationContext)) watchAccessPoints()
        } catch (e: Exception) {
            Log.e(TAG, "Access-point watch failed", e)
        }
        // Best-effort monitoring: a failed tick is not worth a retry storm;
        // the next periodic run gets a fresh chance.
        prefs.edit().putLong(KEY_LAST_RUN, System.currentTimeMillis()).apply()
        return Result.success()
    }

    // ── Layer 1: location-free connection check ─────────────────────────

    private fun checkConnection() {
        var problem = ConnectivityRules.classify(observe())
        if (problem != ConnectivityRules.Problem.NONE) {
            // One failed request is not an outage; look again shortly.
            Thread.sleep(CONFIRM_DELAY_MS)
            problem = ConnectivityRules.classify(observe())
        }

        val prev = ConnectivityRules.State(
            problem = runCatching {
                ConnectivityRules.Problem.valueOf(prefs.getString(KEY_PROBLEM, null) ?: "NONE")
            }.getOrDefault(ConnectivityRules.Problem.NONE),
            sinceMs = prefs.getLong(KEY_PROBLEM_SINCE, 0L),
            weakSignal = prefs.getBoolean(KEY_WEAK, false),
        )
        val decision = ConnectivityRules.step(
            prev,
            problem,
            rssi = wifiRssi(),
            nowMs = System.currentTimeMillis(),
        )
        prefs.edit()
            .putString(KEY_PROBLEM, decision.next.problem.name)
            .putLong(KEY_PROBLEM_SINCE, decision.next.sinceMs)
            .putBoolean(KEY_WEAK, decision.next.weakSignal)
            .apply()

        decision.events.forEach { e ->
            appendEvent(
                JSONObject().apply {
                    put("kind", e.kind)
                    put("atMs", e.atMs)
                    e.sinceMs?.let { put("sinceMs", it) }
                    e.rssi?.let { put("rssi", it) }
                },
            )
        }

        when (decision.notify) {
            ConnectivityRules.Problem.NO_INTERNET -> notify(
                NOTIFY_CONNECTIVITY,
                s("noInternetTitle", "Wi-Fi has no internet"),
                s(
                    "noInternetBody",
                    "Your phone is on Wi-Fi but cannot reach the internet. " +
                        "Restarting the modem usually helps; details are in Torcav.",
                ),
            )
            ConnectivityRules.Problem.DNS_FAILURE -> notify(
                NOTIFY_CONNECTIVITY,
                s("dnsFailureTitle", "Your modem's DNS is not answering"),
                s(
                    "dnsFailureBody",
                    "The internet is reachable, but site names cannot be looked up. " +
                        "Open Torcav for the steps to fix it.",
                ),
            )
            else -> {}
        }
    }

    private fun observe(): ConnectivityRules.Observation {
        val link = NetworkLink.current(applicationContext)
        val home = link.transport == "wifi" || link.transport == "ethernet"
        if (!home) {
            return ConnectivityRules.Observation(
                onHomeNetwork = false,
                internetOk = false,
                systemDnsOk = false,
                publicDnsOk = false,
                captivePortal = link.captivePortal,
            )
        }
        val internetOk = connectivityCheckPasses()
        val systemDnsOk = internetOk || systemResolves(CHECK_HOST)
        val publicDnsOk =
            !internetOk && !systemDnsOk &&
                DnsQuery.probe(PUBLIC_RESOLVER, timeoutMs = NET_TIMEOUT_MS) >= 0
        return ConnectivityRules.Observation(
            onHomeNetwork = true,
            internetOk = internetOk,
            systemDnsOk = systemDnsOk,
            publicDnsOk = publicDnsOk,
            captivePortal = link.captivePortal,
        )
    }

    /**
     * The same 204 check Android itself uses for "connected, no internet",
     * over HTTPS: cleartext is blocked for this app (targetSdk 28+).
     */
    private fun connectivityCheckPasses(): Boolean = try {
        val conn = URL(CHECK_URL).openConnection() as HttpURLConnection
        conn.instanceFollowRedirects = false
        conn.connectTimeout = NET_TIMEOUT_MS
        conn.readTimeout = NET_TIMEOUT_MS
        conn.useCaches = false
        try {
            conn.responseCode == 204
        } finally {
            conn.disconnect()
        }
    } catch (_: Exception) {
        false
    }

    /** `getAllByName` has no timeout of its own; bound it. */
    private fun systemResolves(host: String): Boolean {
        val executor = Executors.newSingleThreadExecutor()
        return try {
            executor.submit<Boolean> { InetAddress.getAllByName(host).isNotEmpty() }
                .get(NET_TIMEOUT_MS.toLong(), TimeUnit.MILLISECONDS)
        } catch (_: Exception) {
            false
        } finally {
            executor.shutdownNow()
        }
    }

    /** RSSI needs no location access (only the SSID/BSSID are hidden). */
    @Suppress("DEPRECATION")
    private fun wifiRssi(): Int? {
        if (!NetworkLink.hasWifiNetwork(applicationContext)) return null
        val wifi = applicationContext.getSystemService(Context.WIFI_SERVICE) as WifiManager
        val rssi = wifi.connectionInfo?.rssi ?: return null
        return rssi.takeIf { it > -127 && it < 0 }
    }

    private fun appendEvent(event: JSONObject) = synchronized(eventLock) {
        val all = readArray(prefs.getString(KEY_EVENTS, "[]"))
        all.put(event)
        val trimmed = if (all.length() > MAX_EVENTS) {
            JSONArray().also { out ->
                for (i in all.length() - MAX_EVENTS until all.length()) out.put(all.get(i))
            }
        } else {
            all
        }
        prefs.edit().putString(KEY_EVENTS, trimmed.toString()).commit()
    }

    // ── Layer 2: access-point watch (needs background location) ─────────

    private fun watchAccessPoints() {
        val wifi = applicationContext
            .getSystemService(Context.WIFI_SERVICE) as WifiManager

        val visible = freshScanResults(wifi)
        val (ssid, bssid) = readConnection(wifi)

        val previousCount = prefs.getInt(KEY_LAST_COUNT, -1)
        val decision = MonitorRules.evaluate(
            previousCount = previousCount,
            known = MonitorRules.decode(prefs.getString(KEY_KNOWN_APS, null)),
            ssid = ssid,
            bssid = bssid,
            visibleCount = visible.size,
        )

        // Persist the new snapshot up-front so a dismissed notification
        // isn't re-fired for the same state on the next tick.
        prefs.edit().apply {
            putString(KEY_KNOWN_APS, MonitorRules.encode(decision.known))
            decision.countToStore?.let { putInt(KEY_LAST_COUNT, it) }
            remove(KEY_LAST_BSSID)
        }.apply()

        val now = System.currentTimeMillis()
        if (decision.unfamiliarAccessPoint) {
            appendEvent(
                JSONObject().apply {
                    put("kind", "unfamiliarAp")
                    put("atMs", now)
                    ssid?.let { put("ssid", it) }
                },
            )
            notify(
                id = NOTIFY_UNFAMILIAR_AP,
                title = s("bssidChangedTitle", "Unfamiliar access point"),
                body = s(
                    "bssidChangedBody",
                    "Your device joined an access point it has not seen on this " +
                        "network before. If you did not add a router or mesh node, " +
                        "check it in Torcav.",
                ),
            )
        }

        // A swing of >50% in visible-network count is unusual at home and
        // worth a glance — a new mesh node, a neighbour's router, or a
        // rogue AP.
        if (decision.environmentShift) {
            appendEvent(
                JSONObject().apply {
                    put("kind", "envShift")
                    put("atMs", now)
                    put("from", previousCount)
                    put("to", visible.size)
                },
            )
            notify(
                id = NOTIFY_ENV_SHIFT,
                title = s("envChangedTitle", "Wi-Fi environment changed"),
                body = s(
                    "envChangedBody",
                    "Nearby networks moved from {from} to {to}. Open Torcav to review.",
                )
                    .replace("{from}", previousCount.toString())
                    .replace("{to}", visible.size.toString()),
            )
        }
    }

    /**
     * Kicks a scan and waits (bounded) for SCAN_RESULTS_AVAILABLE before
     * reading, so we don't evaluate the *previous* tick's snapshot. On
     * throttled/denied scans we fall back to the cached results — stale
     * data beats no data for a drift check.
     */
    private fun freshScanResults(wifi: WifiManager): List<ScanResult> {
        val latch = CountDownLatch(1)
        val receiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context?, intent: Intent?) {
                latch.countDown()
            }
        }
        ContextCompat.registerReceiver(
            applicationContext,
            receiver,
            IntentFilter(WifiManager.SCAN_RESULTS_AVAILABLE_ACTION),
            ContextCompat.RECEIVER_NOT_EXPORTED,
        )
        try {
            @Suppress("DEPRECATION")
            val accepted = try {
                wifi.startScan()
            } catch (_: Exception) {
                false
            }
            if (accepted) latch.await(SCAN_AWAIT_SECONDS, TimeUnit.SECONDS)
        } catch (_: InterruptedException) {
            // Worker being stopped — return whatever the cache has.
        } finally {
            try {
                applicationContext.unregisterReceiver(receiver)
            } catch (_: Exception) {}
        }
        return try {
            wifi.scanResults ?: emptyList()
        } catch (_: SecurityException) {
            emptyList()
        }
    }

    /** (ssid, bssid) of the current Wi-Fi link, or nulls when unknown/redacted. */
    @Suppress("DEPRECATION")
    private fun readConnection(wifi: WifiManager): Pair<String?, String?> {
        val info = wifi.connectionInfo ?: return null to null
        val bssid = info.bssid
            ?.takeUnless { it.isBlank() || it == "02:00:00:00:00:00" }
            ?.uppercase()
        val ssid = info.ssid
            ?.removeSurrounding("\"")
            ?.takeUnless { it.isBlank() || it == "<unknown ssid>" }
        return ssid to bssid
    }

    // ── Notification plumbing ───────────────────────────────────────────

    private fun s(key: String, fallback: String): String =
        prefs.getString("$STRING_PREFIX$key", null) ?: fallback

    private fun notify(id: Int, title: String, body: String) {
        // App visible → in-app snackbar; otherwise system notification.
        InAppAlertBridge.deliver(
            mapOf(
                "source" to "monitor",
                "severity" to "warning",
                "title" to title,
                "body" to body,
            ),
        ) { postNotification(id, title, body) }
    }

    private fun postNotification(id: Int, title: String, body: String) {
        if (!NotificationManagerCompat.from(applicationContext).areNotificationsEnabled()) {
            return
        }
        ensureChannel()

        val openAppIntent = Intent(applicationContext, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val pending = PendingIntent.getActivity(
            applicationContext,
            id,
            openAppIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val notification = NotificationCompat.Builder(applicationContext, CHANNEL_ID)
            .setContentTitle(title)
            .setContentText(body)
            .setStyle(NotificationCompat.BigTextStyle().bigText(body))
            .setSmallIcon(R.drawable.ic_stat_torcav)
            .setAutoCancel(true)
            .setPriority(NotificationCompat.PRIORITY_DEFAULT)
            .setCategory(NotificationCompat.CATEGORY_STATUS)
            .setContentIntent(pending)
            .build()
        try {
            NotificationManagerCompat.from(applicationContext).notify(id, notification)
        } catch (e: SecurityException) {
            Log.w(TAG, "Notification blocked", e)
        }
    }

    private fun ensureChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val mgr = applicationContext
            .getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        // Recreating is idempotent and refreshes the localized name after a
        // language change.
        mgr.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                s("channelName", "Network watch alerts"),
                NotificationManager.IMPORTANCE_DEFAULT,
            ).apply {
                description = s(
                    "channelDesc",
                    "Alerts from the periodic background connection check.",
                )
            },
        )
    }
}
