package dev.halilibrahim.torcav

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import android.util.Log
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import java.net.DatagramSocket
import java.util.Locale
import java.util.concurrent.ConcurrentHashMap

/**
 * Live configuration for the native stabilizer alert engine.
 *
 * The Dart side pushes updates through the `updateConfig` method-channel
 * call whenever the user changes a setting; values are persisted to
 * SharedPreferences so a START_STICKY service restart (process death while
 * the tunnel is up) comes back with the user's thresholds and localized
 * notification strings instead of factory defaults.
 */
object StabilizerConfig {
    private const val PREFS = "torcav_stabilizer"
    private const val KEY_JITTER = "jitterThresholdMs"
    private const val KEY_AUTO_DNS = "autoSwitchDns"
    private const val KEY_CANDIDATES = "candidates"
    private const val KEY_ACTIVE_DNS = "activeDnsIp"
    private const val KEY_RUNNING = "tunnelRunning"
    private const val STRING_PREFIX = "str_"

    @Volatile var jitterThresholdMs: Double = 30.0
        private set

    /**
     * On by default: people who do not know what a resolver is should get
     * the fastest one without having to find a switch. Dart pushes the
     * user's explicit choice on every start.
     */
    @Volatile var autoSwitchDns: Boolean = true
        private set

    /** ip → human label, in Dart-supplied priority order. */
    @Volatile var candidates: List<Pair<String, String>> = defaultCandidates()
        private set

    @Volatile private var strings: Map<String, String> = emptyMap()

    /**
     * Resolver the tunnel should forward to. Persisted separately from the
     * Dart-pushed config because the native auto-switch changes it too, and
     * a STICKY restart must not silently fall back to 1.1.1.1.
     */
    @Volatile var activeDnsIp: String? = null
        private set

    fun rememberActiveDns(context: Context, ip: String) {
        activeDnsIp = ip
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            .edit().putString(KEY_ACTIVE_DNS, ip).apply()
    }

    /**
     * Records whether the tunnel is meant to be up. Set on start, cleared on
     * every orderly stop — so a set flag with no tunnel running means the
     * process was killed (or the phone rebooted) without the user stopping
     * it, and the app can say so instead of silently showing "off".
     */
    fun markRunning(context: Context, running: Boolean) {
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            .edit().putBoolean(KEY_RUNNING, running).apply()
    }

    /** True once if the tunnel died without an orderly stop; clears the flag. */
    fun consumeUnexpectedStop(context: Context, runningNow: Boolean): Boolean {
        if (runningNow) return false
        val p = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val died = p.getBoolean(KEY_RUNNING, false)
        if (died) p.edit().putBoolean(KEY_RUNNING, false).apply()
        return died
    }

    private fun defaultCandidates() = listOf(
        "1.1.1.1" to "Cloudflare",
        "8.8.8.8" to "Google",
        "9.9.9.9" to "Quad9",
    )

    /** Localized string with English fallback so notifications never render blank. */
    fun s(key: String, fallback: String): String = strings[key] ?: fallback

    fun update(
        context: Context,
        jitterMs: Double?,
        autoDns: Boolean?,
        newCandidates: List<Pair<String, String>>?,
        newStrings: Map<String, String>?,
    ) {
        jitterMs?.let { jitterThresholdMs = it }
        autoDns?.let { autoSwitchDns = it }
        newCandidates?.takeIf { it.isNotEmpty() }?.let { candidates = it }
        newStrings?.takeIf { it.isNotEmpty() }?.let { strings = it }
        persist(context)
    }

    fun load(context: Context) {
        val p = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        jitterThresholdMs = Double.fromBits(
            p.getLong(KEY_JITTER, jitterThresholdMs.toRawBits()),
        )
        autoSwitchDns = p.getBoolean(KEY_AUTO_DNS, autoSwitchDns)
        activeDnsIp = p.getString(KEY_ACTIVE_DNS, activeDnsIp)
        p.getString(KEY_CANDIDATES, null)?.let { raw ->
            val parsed = raw.split('\n').mapNotNull { line ->
                val idx = line.indexOf('|')
                if (idx <= 0) null else line.substring(0, idx) to line.substring(idx + 1)
            }
            if (parsed.isNotEmpty()) candidates = parsed
        }
        strings = p.all
            .filterKeys { it.startsWith(STRING_PREFIX) }
            .mapNotNull { (k, v) ->
                (v as? String)?.let { k.removePrefix(STRING_PREFIX) to it }
            }
            .toMap()
    }

    private fun persist(context: Context) {
        val p = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
        p.putLong(KEY_JITTER, jitterThresholdMs.toRawBits())
        p.putBoolean(KEY_AUTO_DNS, autoSwitchDns)
        p.putString(
            KEY_CANDIDATES,
            candidates.joinToString("\n") { (ip, label) -> "$ip|$label" },
        )
        strings.forEach { (k, v) -> p.putString("$STRING_PREFIX$k", v) }
        p.apply()
    }
}


/**
 * Posts and withdraws the stabilizer's alert notifications. Shared by the
 * alert engine and the VPN service (which reports why it stopped when no
 * engine is left to do it).
 */
object StabilizerNotifier {
    private const val TAG = "TorcavStabilizerNotify"
    const val CHANNEL_ID = "torcav_stabilizer_alerts"

    /**
     * Creates or renames the alert channel. `createNotificationChannel` on
     * an existing id updates its name and description, so calling this
     * again after Dart pushes localized strings fixes a channel first
     * created with the English fallbacks.
     */
    fun ensureChannel(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val mgr = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        mgr.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                StabilizerConfig.s("alertChannelName", "Ping stabilizer alerts"),
                NotificationManager.IMPORTANCE_DEFAULT,
            ).apply {
                description = StabilizerConfig.s(
                    "alertChannelDesc",
                    "Latency, jitter, packet-loss and DNS notices from the ping stabilizer.",
                )
            },
        )
    }

    fun notify(
        context: Context,
        id: Int,
        title: String,
        body: String,
        lowPriority: Boolean = false,
    ) {
        // App visible → in-app snackbar; otherwise system notification.
        InAppAlertBridge.deliver(
            mapOf(
                "source" to "stabilizer",
                "severity" to if (lowPriority) "info" else "warning",
                "title" to title,
                "body" to body,
            ),
        ) { post(context, id, title, body, lowPriority) }
    }

    /** Withdraws an alert whose condition is over. */
    fun cancel(context: Context, id: Int) {
        try {
            NotificationManagerCompat.from(context).cancel(id)
        } catch (e: Exception) {
            Log.w(TAG, "Cancel failed", e)
        }
    }

    private fun post(
        context: Context,
        id: Int,
        title: String,
        body: String,
        lowPriority: Boolean,
    ) {
        if (!NotificationManagerCompat.from(context).areNotificationsEnabled()) return
        ensureChannel(context)

        val pendingFlags = PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        val openIntent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val openPending = PendingIntent.getActivity(context, id, openIntent, pendingFlags)

        val builder = NotificationCompat.Builder(context, CHANNEL_ID)
            .setContentTitle(title)
            .setContentText(body)
            .setStyle(NotificationCompat.BigTextStyle().bigText(body))
            .setSmallIcon(R.drawable.ic_stat_torcav)
            .setAutoCancel(true)
            .setPriority(
                if (lowPriority) NotificationCompat.PRIORITY_LOW
                else NotificationCompat.PRIORITY_DEFAULT,
            )
            .setCategory(NotificationCompat.CATEGORY_STATUS)
            .setContentIntent(openPending)

        try {
            NotificationManagerCompat.from(context).notify(id, builder.build())
        } catch (e: SecurityException) {
            Log.w(TAG, "Notification blocked", e)
        }
    }
}

/**
 * Native recommendation engine for the Ping Stabilizer.
 *
 * This used to live in the Flutter `PingStabilizerCubit`, which meant every
 * alert and the auto-DNS-switch feature silently died the moment Android
 * reclaimed the activity process. The VPN foreground service is the one
 * component guaranteed to be alive while stabilization runs, so the rules
 * are evaluated here.
 *
 * Responsibilities:
 *  - feeding each probe outcome through [StabilizerAlertRules] (jitter,
 *    repeated loss, latency rise) and posting / withdrawing the matching
 *    notifications;
 *  - periodic DNS candidate benchmarking through a [protector]-protected
 *    socket, so each candidate is measured on the real network;
 *  - switching the active DNS (auto mode, the default) or suggesting it.
 */
class StabilizerAlertEngine(
    private val context: Context,
    private val protector: (DatagramSocket) -> Boolean,
    /** Pause between benchmark passes; longer while nobody is looking. */
    private val benchIntervalMs: () -> Long = { BENCH_INTERVAL_MS },
) {
    companion object {
        private const val TAG = "TorcavAlertEngine"

        const val ID_JITTER = 4401
        const val ID_DNS_SUGGEST = 4402
        const val ID_LOSS = 4403
        const val ID_DNS_SWITCHED = 4404
        const val ID_LATENCY = 4405
        const val ID_STOPPED = 4406

        /** Default pause between full candidate benchmark passes. */
        const val BENCH_INTERVAL_MS = 45_000L
        private const val BENCH_TIMEOUT_MS = 800
        private const val BENCH_MIN_PROBES = 3
        private const val BENCH_EWMA_ALPHA = 0.3

        /** A switch/suggestion needs both 1.5× ratio and ≥15 ms absolute win. */
        private const val DNS_RATIO = 1.5
        private const val DNS_MIN_DELTA_MS = 15.0

        /** Floor between two notifications of the same type. */
        private const val REFIRE_COOLDOWN_MS = 10 * 60_000L

        /** Floor between two automatic DNS switches (anti-flap). */
        private const val SWITCH_COOLDOWN_MS = 5 * 60_000L
    }

    /**
     * Jitter/loss/latency decisions. Pure and unit-tested; the engine is the
     * adapter that turns its output into notifications.
     */
    private val rules = StabilizerAlertRules { StabilizerConfig.jitterThresholdMs }

    // ── DNS benchmark state ─────────────────────────────────────────────
    private val candidateEwmaMs = ConcurrentHashMap<String, Double>()
    private val candidateProbeCount = ConcurrentHashMap<String, Int>()
    @Volatile private var benchThread: Thread? = null
    @Volatile private var lastSwitchAtMs = 0L

    private val lastFiredAtMs = HashMap<Int, Long>()

    fun start() {
        StabilizerNotifier.ensureChannel(context)
        benchThread = Thread({ runBenchLoop() }, "TorcavStabilizer-bench").apply {
            isDaemon = true
            start()
        }
    }

    fun stop() {
        try { benchThread?.interrupt() } catch (_: Exception) {}
        benchThread = null
        // Whatever was wrong with the link is no longer being watched.
        for (id in listOf(ID_JITTER, ID_LOSS, ID_LATENCY)) StabilizerNotifier.cancel(context, id)
    }

    /** Feed one probe outcome; returns the rules' verdict for the sample. */
    @Synchronized
    fun onSample(
        latencyMs: Double,
        jitterMs: Double,
        lost: Boolean,
        online: Boolean,
    ): StabilizerAlertRules.Outcome {
        val outcome = rules.onSample(
            jitterMs = jitterMs,
            lost = lost,
            nowMs = System.currentTimeMillis(),
            latencyMs = latencyMs,
            online = online,
        )
        for (alert in outcome.alerts) deliver(alert)
        return outcome
    }

    /** The device moved to another network. */
    @Synchronized
    fun onNetworkChanged() {
        for (alert in rules.onNetworkChanged()) deliver(alert)
        // Resolver timings belong to the old path too.
        candidateEwmaMs.clear()
        candidateProbeCount.clear()
    }

    private fun deliver(alert: StabilizerAlert) {
        when (alert) {
            is StabilizerAlert.JitterSpike ->
                StabilizerNotifier.notify(
                    context,
                    id = ID_JITTER,
                    title = StabilizerConfig.s("jitterTitle", "Jitter spike detected"),
                    body = StabilizerConfig
                        .s(
                            "jitterBody",
                            "Jitter is {jitter} ms (threshold {threshold} ms).",
                        )
                        .replace("{jitter}", fmt(alert.jitterMs))
                        .replace("{threshold}", fmt(alert.thresholdMs)),
                )

            is StabilizerAlert.PacketLoss ->
                StabilizerNotifier.notify(
                    context,
                    id = ID_LOSS,
                    title = StabilizerConfig.s("lossTitle", "Repeated packet loss"),
                    body = StabilizerConfig
                        .s("lossBody", "{loss}% of probes in the last minute went unanswered.")
                        .replace("{loss}", fmt(alert.lossPct)),
                )

            is StabilizerAlert.LatencyRise ->
                StabilizerNotifier.notify(
                    context,
                    id = ID_LATENCY,
                    title = StabilizerConfig.s("latencyTitle", "Latency went up"),
                    body = StabilizerConfig
                        .s(
                            "latencyBody",
                            "Latency is {latency} ms; on this network it is normally {baseline} ms.",
                        )
                        .replace("{latency}", alert.latencyMs.toInt().toString())
                        .replace("{baseline}", alert.baselineMs.toInt().toString()),
                )

            is StabilizerAlert.Cleared ->
                StabilizerNotifier.cancel(
                    context,
                    when (alert.kind) {
                        StabilizerAlert.Kind.JITTER -> ID_JITTER
                        StabilizerAlert.Kind.LOSS -> ID_LOSS
                        StabilizerAlert.Kind.LATENCY -> ID_LATENCY
                    },
                )
        }
    }

    // ── DNS benchmarking ────────────────────────────────────────────────

    private fun runBenchLoop() {
        var pass = 0
        try {
            while (!Thread.currentThread().isInterrupted) {
                // Alternate the question: a resolver run by the company that
                // owns the name answers it from authority and looks faster
                // than it is for everything else.
                val name = DnsQuery.BENCH_NAMES[pass % DnsQuery.BENCH_NAMES.size]
                for ((ip, _) in StabilizerConfig.candidates) {
                    val rtt = probeDns(ip, name)
                    if (rtt >= 0) {
                        val prev = candidateEwmaMs[ip]
                        candidateEwmaMs[ip] =
                            if (prev == null) rtt
                            else BENCH_EWMA_ALPHA * rtt + (1 - BENCH_EWMA_ALPHA) * prev
                        candidateProbeCount.merge(ip, 1, Int::plus)
                    }
                }
                pass++
                evaluateDns()
                Thread.sleep(benchIntervalMs())
            }
        } catch (_: InterruptedException) {
            // Normal teardown.
        } catch (e: Exception) {
            Log.e(TAG, "Bench loop failed", e)
        }
    }

    private fun evaluateDns() {
        val activeIp = PingStabilizerVpnService.activeDnsIp() ?: return
        val labels = StabilizerConfig.candidates.toMap()

        val activeRtt = trustedRtt(activeIp) ?: return
        var bestIp = activeIp
        var bestRtt = activeRtt
        for ((ip, _) in StabilizerConfig.candidates) {
            val rtt = trustedRtt(ip) ?: continue
            if (rtt < bestRtt) {
                bestIp = ip
                bestRtt = rtt
            }
        }
        if (bestIp == activeIp) return
        val fastEnough =
            bestRtt * DNS_RATIO < activeRtt && activeRtt - bestRtt >= DNS_MIN_DELTA_MS
        if (!fastEnough) return

        val bestLabel = labels[bestIp] ?: bestIp
        if (StabilizerConfig.autoSwitchDns) {
            val now = System.currentTimeMillis()
            if (now - lastSwitchAtMs < SWITCH_COOLDOWN_MS) return
            lastSwitchAtMs = now
            PingStabilizerVpnService.setActiveDns(context, bestIp)
            Log.i(TAG, "Auto-switched DNS to $bestIp (${fmt(bestRtt)} ms vs ${fmt(activeRtt)} ms)")
            StabilizerNotifier.notify(
                context,
                id = ID_DNS_SWITCHED,
                title = StabilizerConfig.s("dnsSwitchedTitle", "DNS switched"),
                body = StabilizerConfig
                    .s("dnsSwitchedBody", "Now using {dns} — it responded {delta} ms faster.")
                    .replace("{dns}", bestLabel)
                    .replace("{delta}", fmt(activeRtt - bestRtt)),
                lowPriority = true,
            )
        } else {
            // Re-suggesting on every pass would be spam — one shared
            // cooldown gates the suggestion regardless of target. (Careful:
            // cooldownOk() records the fire time when it returns true, so it
            // must be consulted exactly once per evaluation.)
            if (!cooldownOk(ID_DNS_SUGGEST)) return
            StabilizerNotifier.notify(
                context,
                id = ID_DNS_SUGGEST,
                title = StabilizerConfig.s("dnsTitle", "Faster DNS available"),
                body = StabilizerConfig
                    .s("dnsBody", "A faster DNS ({dns}) is available.")
                    .replace("{dns}", bestLabel),
            )
        }
    }

    private fun trustedRtt(ip: String): Double? {
        if ((candidateProbeCount[ip] ?: 0) < BENCH_MIN_PROBES) return null
        return candidateEwmaMs[ip]
    }

    /**
     * DNS RTT probe through a protected socket (bypasses the TUN so each
     * candidate is measured directly). Returns -1 on timeout/failure.
     */
    private fun probeDns(ip: String, name: String): Double =
        DnsQuery.probe(ip, timeoutMs = BENCH_TIMEOUT_MS, id = 0x247C, name = name) { protector(it) }

    private fun cooldownOk(id: Int): Boolean {
        val now = System.currentTimeMillis()
        val last = lastFiredAtMs[id] ?: 0L
        if (now - last < REFIRE_COOLDOWN_MS) return false
        lastFiredAtMs[id] = now
        return true
    }

    private fun fmt(v: Double): String = String.format(Locale.US, "%.1f", v)
}
