package dev.halilibrahim.torcav

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.media.AudioManager
import android.net.Network
import android.net.VpnService
import android.os.Build
import android.os.ParcelFileDescriptor
import android.os.PowerManager
import android.system.Os
import android.system.OsConstants
import android.system.StructPollfd
import android.util.Log
import androidx.core.app.NotificationCompat
import java.net.InetAddress
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import org.json.JSONObject

/**
 * A play or call session: the part of the stabilizer that acts on lag.
 *
 * What it does — and the UI must not claim more:
 *   - Keeps the Wi-Fi radio awake ([LowLatencyWifi]).
 *   - If asked, cuts the internet of the phone's *other* apps, so a backup
 *     or an update cannot fill the line mid-game. This is a local VPN that
 *     only the paused apps enter, and everything they send is refused; the
 *     game, calls, messages and the system never touch it.
 *   - Pings the modem and the internet once a second and says which of the
 *     two a spike came from ([SessionMeter]).
 *   - Holds Torcav's own background measurements back ([isRunning]).
 *
 * It cannot shorten the distance to a game server, nor stop other devices
 * in the house from using the line.
 *
 * It is a [VpnService] so that it can pause apps; without that request no
 * VPN is set up and none has to be approved.
 */
class PlaySessionService : VpnService() {
    companion object {
        private const val TAG = "TorcavPlaySession"
        private const val CHANNEL_ID = "torcav_play_session"
        private const val NOTIFICATION_ID = 4344
        private const val PREFS = "torcav_play_session"
        private const val KEY_SUMMARY = "lastSummary"

        private const val ACTION_START = "dev.halilibrahim.torcav.PLAY_START"
        const val ACTION_STOP = "dev.halilibrahim.torcav.PLAY_STOP"
        private const val EXTRA_PACKAGE = "package"
        private const val EXTRA_LABEL = "label"
        private const val EXTRA_PAUSE = "pause"

        /** ULA address nothing else uses; the tunnel needs one to exist. */
        const val TUN_ADDRESS = "fd74:6f72:6361:7600::2"

        private const val TICK_MS = 1_000L
        private const val TICK_IDLE_MS = 10_000L

        /** How long a spike stays on the floating window. */
        private const val SIDE_SHOWN_MS = 6_000L

        /** Forgotten sessions end themselves: apps must not stay cut off. */
        private const val SCREEN_OFF_LIMIT_MS = 10 * 60_000L
        private const val SESSION_LIMIT_MS = 4 * 60 * 60_000L

        private val running = AtomicBoolean(false)

        fun isRunning(): Boolean = running.get()

        /** [pause]: packages to cut off; empty for none. */
        fun start(context: Context, focusPackage: String, focusLabel: String, pause: List<String>) {
            val intent = Intent(context, PlaySessionService::class.java).apply {
                action = ACTION_START
                putExtra(EXTRA_PACKAGE, focusPackage)
                putExtra(EXTRA_LABEL, focusLabel)
                putExtra(EXTRA_PAUSE, pause.toTypedArray())
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }

        fun stop(context: Context) {
            if (!running.get()) return
            context.startService(
                Intent(context, PlaySessionService::class.java).apply { action = ACTION_STOP },
            )
        }

        /** Forgets the last session ("delete all my data"). */
        fun wipeData(context: Context) {
            context.getSharedPreferences(PREFS, MODE_PRIVATE)
                .edit().remove(KEY_SUMMARY).commit()
        }

        /** The last finished session as JSON, or null. */
        fun lastSummary(context: Context): String? =
            context.getSharedPreferences(PREFS, MODE_PRIVATE).getString(KEY_SUMMARY, null)
    }

    private enum class End(val wireName: String) { USER("user"), IDLE("idle"), LIMIT("limit") }

    private lateinit var wifiLock: LowLatencyWifi
    private lateinit var probe: LinkProbe
    private var meter = SessionMeter()
    @Volatile private var loop: Thread? = null
    @Volatile private var tunnelOpen = false
    @Volatile private var resumeStabilizer = false
    private var lastTitle: String? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_START -> begin(intent)
            ACTION_STOP -> finish(End.USER)
            else -> if (!running.get()) stopSelf()
        }
        // Not sticky: after a kill the paused apps are back online, and a
        // session nobody is watching should not cut them off again.
        return START_NOT_STICKY
    }

    private fun begin(intent: Intent) {
        ensureChannel()
        val label = intent.getStringExtra(EXTRA_LABEL).orEmpty()
        val state = PlaySessionState(
            focusPackage = intent.getStringExtra(EXTRA_PACKAGE).orEmpty(),
            focusLabel = label,
            startedAt = System.currentTimeMillis(),
        )
        startForeground(NOTIFICATION_ID, notification(state))
        if (!running.compareAndSet(false, true)) return
        meter = SessionMeter()
        wifiLock = LowLatencyWifi(this).also { it.acquire() }
        probe = LinkProbe(this)
        PlaySessionBus.publish(state)
        val pause = intent.getStringArrayExtra(EXTRA_PAUSE)?.toList().orEmpty()
        loop = Thread({ run(state, pause) }, "TorcavPlay").apply { start() }
    }

    // ── Pausing the other apps ──────────────────────────────────────────

    /**
     * Cuts [packages] off and returns how many. The tunnel has an IPv6
     * address only: Android then refuses the apps' IPv4 by itself, at once,
     * and their IPv6 comes here to be refused by [refuseLoop].
     */
    private fun pauseApps(packages: List<String>): Int {
        if (packages.isEmpty()) return 0
        // Before prepare(): once Torcav is approved, prepare() alone cuts
        // whatever VPN is up, without a question.
        if (StabilizerNetworkState.otherVpnActive(this) || prepare(this) != null) return 0
        // One VPN at a time. The stabilizer's own tunnel steps aside for the
        // session; someone else's is left alone.
        if (PingStabilizerVpnService.isRunning()) {
            resumeStabilizer = true
            PingStabilizerVpnService.stop(this)
            val until = System.currentTimeMillis() + 2_000
            while (System.currentTimeMillis() < until && PingStabilizerVpnService.isRunning()) {
                Thread.sleep(50)
            }
        }

        val builder = Builder()
            .setSession(PlaySessionBus.s("vpnName", "Torcav"))
            .addAddress(TUN_ADDRESS, 128)
            .addRoute("::", 0)
            .setMtu(1500)
        // Metered: jobs waiting for free Wi-Fi (backups, updates) then stay
        // asleep instead of waking up and failing.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) builder.setMetered(true)
        var count = 0
        for (name in packages) {
            try {
                builder.addAllowedApplication(name)
                count++
            } catch (_: PackageManager.NameNotFoundException) {
                // Uninstalled since the list was made.
            }
        }
        // With no app named, a VPN applies to every app on the phone.
        if (count == 0) return 0
        val tun = try {
            builder.establish()
        } catch (e: Exception) {
            Log.e(TAG, "Could not pause apps", e)
            null
        } ?: return 0
        tunnelOpen = true
        Thread({ refuseLoop(tun) }, "TorcavPlay-refuse").start()
        return count
    }

    /**
     * Answers every packet of a paused app with "unreachable". Polls rather
     * than blocks: a read that never returns would keep the tunnel — and the
     * apps' silence — alive after the session.
     */
    private fun refuseLoop(tun: ParcelFileDescriptor) {
        val buffer = ByteArray(2048)
        val poll = StructPollfd().apply {
            fd = tun.fileDescriptor
            events = OsConstants.POLLIN.toShort()
        }
        try {
            while (tunnelOpen) {
                if (Os.poll(arrayOf(poll), 300) <= 0) continue
                val len = Os.read(tun.fileDescriptor, buffer, 0, buffer.size)
                if (len <= 0) continue
                TunPackets.icmp6Unreachable(buffer, len)?.let {
                    Os.write(tun.fileDescriptor, it, 0, it.size)
                }
            }
        } catch (e: Exception) {
            if (tunnelOpen) Log.w(TAG, "Refusing loop ended", e)
        } finally {
            try { tun.close() } catch (_: Exception) {}
        }
    }

    override fun onRevoke() {
        // Another VPN took over: the apps are back online, the rest of the
        // session goes on.
        tunnelOpen = false
        PlaySessionBus.state?.let { PlaySessionBus.publish(it.copy(pausedCount = 0)) }
    }

    // ── Measuring ───────────────────────────────────────────────────────

    private fun run(initial: PlaySessionState, pause: List<String>) {
        val pings = Executors.newSingleThreadExecutor()
        try {
            val paused = try { pauseApps(pause) } catch (e: Exception) {
                Log.e(TAG, "Pausing failed", e)
                0
            }
            PlaySessionBus.publish(initial.copy(pausedCount = paused))

            val jitter = JitterEstimator()
            var network: Network? = null
            var gateway: InetAddress? = null
            var resolver: String? = null
            var silent = 0
            var side: LagSide? = null
            var sideAt = 0L
            var latency: Double? = null
            var watchedAt = System.currentTimeMillis()

            while (running.get()) {
                val started = System.currentTimeMillis()
                val watched = someoneIsThere()
                if (watched) watchedAt = started
                if (started - watchedAt > SCREEN_OFF_LIMIT_MS) return finish(End.IDLE)
                if (started - initial.startedAt > SESSION_LIMIT_MS) return finish(End.LIMIT)

                val now = probe.activeNetwork()
                if (now != network || (now != null && resolver == null)) {
                    if (network != null && now != network) {
                        meter.onNetworkChanged()
                        jitter.reset()
                    }
                    network = now
                    gateway = probe.gatewayOf(now)
                    resolver = if (now == null) null else probe.pickResolver()
                    silent = 0
                }

                val target = resolver
                if (network != null && target != null) {
                    val modem = gateway?.let { g -> pings.submit<Double?> { probe.ping(g) } }
                    val net = probe.internet(target)
                    val gatewayMs = try { modem?.get(1, TimeUnit.SECONDS) } catch (_: Exception) { null }
                    if (!running.get()) return
                    val spike = meter.onSample(started, net, gatewayMs, hasGateway = !probe.isCellular(network))
                    if (net != null) {
                        silent = 0
                        latency = net
                        jitter.onRtt(net)
                    } else if (++silent >= 5) {
                        // This resolver went quiet; look for another before
                        // calling it an outage.
                        resolver = null
                    }
                    if (spike != null) {
                        side = spike
                        sideAt = started
                    } else if (started - sideAt > SIDE_SHOWN_MS) {
                        side = null
                    }
                }

                val state = (PlaySessionBus.state ?: return).copy(
                    latencyMs = latency,
                    jitterMs = jitter.jitterMs,
                    side = side,
                    offline = network == null || target == null,
                    onWifi = probe.isWifi(network),
                    lowLatency = probe.isWifi(network) && radioHeldAwake(),
                )
                PlaySessionBus.publish(state)
                refreshNotification(state)

                val left = (if (watched) TICK_MS else TICK_IDLE_MS) -
                    (System.currentTimeMillis() - started)
                if (left > 0) Thread.sleep(left)
            }
        } catch (_: InterruptedException) {
            // Session over.
        } catch (e: Exception) {
            Log.e(TAG, "Session loop failed", e)
            finish(End.USER)
        } finally {
            pings.shutdownNow()
        }
    }

    /** Mirrors Android's own condition for the lock ([LowLatencyWifi]). */
    private fun radioHeldAwake(): Boolean =
        LowLatencyWifi.worksFromBehind || (PlaySessionBus.hudVisible && screenOn())

    private fun screenOn(): Boolean =
        getSystemService(PowerManager::class.java)?.isInteractive != false

    /** Screen on, or a call that turned it off. */
    private fun someoneIsThere(): Boolean {
        if (screenOn()) return true
        val mode = getSystemService(AudioManager::class.java)?.mode
        return mode == AudioManager.MODE_IN_CALL || mode == AudioManager.MODE_IN_COMMUNICATION
    }

    // ── Ending ──────────────────────────────────────────────────────────

    private fun finish(end: End) {
        if (!running.compareAndSet(true, false)) {
            stopSelf()
            return
        }
        val state = PlaySessionBus.state
        tunnelOpen = false
        wifiLock.release()
        if (Thread.currentThread() != loop) loop?.interrupt()
        loop = null
        state?.let { saveSummary(it, end) }
        PlaySessionBus.publish(null)
        if (end != End.USER && state != null) {
            StabilizerNotifier.notify(
                applicationContext,
                id = NOTIFICATION_ID + 1,
                title = PlaySessionBus.s("endedTitle", "Session ended"),
                body = PlaySessionBus.s("endedBody", "It was left on, so Torcav ended it. All apps are back online."),
            )
        }
        if (resumeStabilizer) {
            resumeStabilizer = false
            // Give the pause tunnel a moment to close: one VPN at a time.
            android.os.Handler(mainLooper).postDelayed({
                // The session may have ended because another VPN came up.
                if (StabilizerNetworkState.otherVpnActive(applicationContext)) return@postDelayed
                try { PingStabilizerVpnService.start(applicationContext) } catch (e: Exception) {
                    Log.w(TAG, "Could not bring the stabilizer back", e)
                }
            }, 700)
        }
        stopForeground(STOP_FOREGROUND_REMOVE)
        stopSelf()
    }

    private fun saveSummary(state: PlaySessionState, end: End) {
        val json = JSONObject()
            .put("label", state.focusLabel)
            .put("startedAt", state.startedAt)
            .put("endedAt", System.currentTimeMillis())
            .put("end", end.wireName)
            .put("answered", meter.answered)
            .put("lost", meter.lost)
            .put("medianMs", meter.percentile(0.5))
            .put("p95Ms", meter.percentile(0.95))
            .put("worstMs", meter.worstMs)
            .put("pausedCount", state.pausedCount)
        for (side in LagSide.values()) json.put("${side.wireName}Spikes", meter.episodes[side] ?: 0)
        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
            .putString(KEY_SUMMARY, json.toString()).apply()
    }

    override fun onDestroy() {
        finish(End.USER)
        super.onDestroy()
    }

    // ── Notification ────────────────────────────────────────────────────

    private fun ensureChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        getSystemService(NotificationManager::class.java)?.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                PlaySessionBus.s("channelName", "Game and call session"),
                NotificationManager.IMPORTANCE_LOW,
            ).apply {
                description = PlaySessionBus.s("channelDesc", "Shown while a session runs.")
            },
        )
    }

    private fun refreshNotification(state: PlaySessionState) {
        val next = notification(state)
        val title = next.extras.getString(Notification.EXTRA_TITLE)
        if (title == lastTitle || !running.get()) return
        lastTitle = title
        try {
            getSystemService(NotificationManager::class.java)?.notify(NOTIFICATION_ID, next)
        } catch (e: Exception) {
            Log.w(TAG, "Notification refresh failed", e)
        }
    }

    private fun notification(state: PlaySessionState): Notification {
        val flags = PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        val open = PendingIntent.getActivity(this, 0, PingHudActivity.expanded(this), flags)
        val stop = PendingIntent.getService(
            this, 1, Intent(this, PlaySessionService::class.java).apply { action = ACTION_STOP }, flags,
        )
        val body =
            if (state.pausedCount > 0) {
                PlaySessionBus.s("paused", "{n} apps are offline until you finish")
                    .replace("{n}", state.pausedCount.toString())
            } else {
                PlaySessionBus.s("nothingPaused", "No app is paused")
            }
        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_stat_torcav)
            .setContentTitle("${state.focusLabel} · ${PlaySessionText.headline(state)}")
            .setContentText(body)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setShowWhen(false)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setCategory(NotificationCompat.CATEGORY_SERVICE)
            .setContentIntent(open)
            .addAction(R.drawable.ic_stat_torcav, PlaySessionBus.s("finish", "Finish"), stop)
            .build()
    }
}

/** The one line a session is summed up in, on the window and in the shade. */
object PlaySessionText {
    fun headline(state: PlaySessionState): String = when {
        state.offline -> PlaySessionBus.s("offline", "no internet")
        state.latencyMs == null -> PlaySessionBus.s("measuring", "measuring…")
        else -> "${Math.round(state.latencyMs)} ms"
    }

    /** Where the current trouble is, or null when there is none. */
    fun trouble(state: PlaySessionState): String? = when (state.side) {
        null -> null
        LagSide.WIFI -> PlaySessionBus.s("sideWifi", "Wi-Fi")
        LagSide.LINE -> PlaySessionBus.s("sideLine", "Line")
        LagSide.MOBILE -> PlaySessionBus.s("sideMobile", "Mobile signal")
        LagSide.UNKNOWN -> PlaySessionBus.s("sideUnknown", "Connection")
    }
}
