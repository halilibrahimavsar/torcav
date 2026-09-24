package dev.halilibrahim.torcav

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.VpnService
import android.os.Build
import android.os.ParcelFileDescriptor
import android.util.Log
import androidx.core.app.NotificationCompat
import java.io.FileInputStream
import java.io.FileOutputStream
import java.net.DatagramPacket
import java.net.DatagramSocket
import java.net.InetAddress
import java.net.InetSocketAddress
import java.util.concurrent.ArrayBlockingQueue
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicReference

/**
 * On-device ping stabilizer tunnel.
 *
 * What it actually does — and the UI must not claim more:
 *   - Captures DNS sent to well-known public resolvers (and the system
 *     resolver, which the tunnel sets to the active one) and forwards it to
 *     the user-selected resolver, so a DNS swap is live without reconnects.
 *   - Emits 1 Hz latency/jitter/loss samples to Flutter and feeds the
 *     native [StabilizerAlertEngine].
 *   - Runs as a foreground service (mandatory for VpnService).
 *
 * It does not reroute, prioritise or mark other apps' traffic: only /32
 * routes to the resolver IPs enter the TUN, everything else uses the normal
 * interface untouched.
 */
class PingStabilizerVpnService : VpnService() {

    companion object {
        private const val TAG = "TorcavStabilizer"
        private const val CHANNEL_ID = "torcav_ping_stabilizer"
        private const val NOTIFICATION_ID = 4343

        const val ACTION_START = "dev.halilibrahim.torcav.STABILIZER_START"
        const val ACTION_STOP = "dev.halilibrahim.torcav.STABILIZER_STOP"

        /** Upstream resolver wait. Clients retry on their own after this. */
        private const val DNS_UPSTREAM_TIMEOUT_MS = 2_000

        /** Concurrent in-flight DNS forwards; excess queries are dropped (clients retry). */
        private const val DNS_WORKERS = 8
        private const val DNS_QUEUE = 64

        /** Largest UDP payload; EDNS0 answers routinely exceed the old 2 KB buffer. */
        private const val MAX_UDP_PAYLOAD = 65_507

        /**
         * Well-known public DNS resolvers we intercept. Only traffic to these
         * IPs is routed through the TUN; everything else uses the normal
         * physical interface.
         */
        private val PUBLIC_DNS_TARGETS = listOf(
            "1.1.1.1", "1.0.0.1",        // Cloudflare
            "8.8.8.8", "8.8.4.4",        // Google
            "9.9.9.9", "149.112.112.112", // Quad9
            "208.67.222.222", "208.67.220.220", // OpenDNS
            "94.140.14.14", "94.140.15.15", // AdGuard
        )

        private val activeDns = AtomicReference<InetAddress>(
            InetAddress.getByName("1.1.1.1"),
        )
        private val running = AtomicBoolean(false)

        fun activeDnsIp(): String? = activeDns.get().hostAddress

        fun start(context: Context) {
            val intent = Intent(context, PingStabilizerVpnService::class.java).apply {
                action = ACTION_START
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }

        fun stop(context: Context) {
            val intent = Intent(context, PingStabilizerVpnService::class.java).apply {
                action = ACTION_STOP
            }
            context.startService(intent)
        }

        /** Switches the forward target and persists it for STICKY restarts. */
        fun setActiveDns(context: Context, ip: String) {
            try {
                activeDns.set(InetAddress.getByName(ip))
                StabilizerConfig.rememberActiveDns(context, ip)
            } catch (e: Exception) {
                Log.w(TAG, "Bad DNS ip $ip", e)
            }
        }

        fun isRunning(): Boolean = running.get()
    }

    private var tunInterface: ParcelFileDescriptor? = null
    @Volatile private var workerThread: Thread? = null
    @Volatile private var statsThread: Thread? = null
    @Volatile private var dnsPool: ThreadPoolExecutor? = null

    /**
     * Rule engine living in this process so jitter/loss/DNS alerts and the
     * auto-DNS-switch keep working after the Flutter activity (and its Dart
     * isolate) is gone. See [StabilizerAlertEngine] for the rationale.
     */
    @Volatile private var alertEngine: StabilizerAlertEngine? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            tearDown()
            return START_NOT_STICKY
        }
        establish()
        return START_STICKY
    }

    /**
     * Builds the TUN interface.
     *
     * **Critical:** no catch-all `0.0.0.0/0` route. Only /32 routes to the
     * resolvers above enter the TUN; everything else uses the device's normal
     * route. Queries to other resolvers (e.g. the ISP's) bypass us.
     *
     * Torcav itself is excluded from the tunnel: its own diagnostics (DNS
     * security test, resolver benchmark, pings to 8.8.8.8) must measure the
     * real network, not our rewrite of it.
     */
    private fun buildTunnel(): ParcelFileDescriptor? {
        val builder = Builder()
            .addAddress("10.222.0.2", 24)
            .addDnsServer(activeDns.get().hostAddress ?: "1.1.1.1")
            .setMtu(1500)
            .setSession("Torcav Stabilizer")
            .setBlocking(true)

        try {
            builder.addDisallowedApplication(packageName)
        } catch (e: PackageManager.NameNotFoundException) {
            Log.w(TAG, "Could not exclude own package from tunnel", e)
        }

        for (dns in PUBLIC_DNS_TARGETS) {
            try {
                builder.addRoute(dns, 32)
            } catch (e: Exception) {
                Log.w(TAG, "Failed to add DNS route $dns", e)
            }
        }
        return builder.establish()
    }

    private fun establish() {
        if (running.get()) return
        // Restore thresholds, localized strings and the chosen resolver
        // first: after a START_STICKY restart there is no Dart side to
        // re-push them.
        StabilizerConfig.load(applicationContext)
        StabilizerConfig.activeDnsIp?.let { ip ->
            try { activeDns.set(InetAddress.getByName(ip)) } catch (_: Exception) {}
        }
        ensureNotificationChannel()
        startForeground(NOTIFICATION_ID, buildLiveNotification(-1.0, 0.0))

        val tun = buildTunnel()
        if (tun == null) {
            Log.e(TAG, "VpnService.Builder.establish() returned null")
            // `startForeground` has already run above. Complete the same
            // lifecycle as a normal stop so the UI gets an immediate stopped
            // event instead of remaining in "active" for the watchdog's
            // 35-second timeout.
            PingStabilizerStatsSink.emit(mapOf("stopped" to true))
            stopForegroundCompat()
            stopSelf()
            return
        }
        tunInterface = tun
        running.set(true)

        dnsPool = ThreadPoolExecutor(
            DNS_WORKERS, DNS_WORKERS, 30, TimeUnit.SECONDS,
            ArrayBlockingQueue(DNS_QUEUE),
            { r -> Thread(r, "TorcavStabilizer-dns").apply { isDaemon = true } },
            ThreadPoolExecutor.DiscardPolicy(),
        ).apply { allowCoreThreadTimeOut(true) }

        alertEngine = StabilizerAlertEngine(applicationContext) { protect(it) }
            .also { it.start() }

        workerThread = Thread({ runInterceptor(tun) }, "TorcavStabilizer-tun").apply {
            start()
        }
        statsThread = Thread({ runStatsLoop() }, "TorcavStabilizer-stats").apply {
            start()
        }
    }

    /**
     * Reads packets off the TUN. DNS queries are forwarded concurrently to
     * the active resolver (one slow answer never stalls the others). Any
     * other traffic to the intercepted resolver IPs cannot be forwarded, so
     * it is refused explicitly — a TCP reset or ICMP port-unreachable — which
     * makes DoT/DoH clients fall back to plain DNS at once instead of
     * hanging until their own timeout.
     */
    private fun runInterceptor(tun: ParcelFileDescriptor) {
        val input = FileInputStream(tun.fileDescriptor)
        val output = FileOutputStream(tun.fileDescriptor)
        val buffer = ByteArray(32767)

        fun writeBack(packet: ByteArray) {
            synchronized(output) { output.write(packet) }
        }

        try {
            while (running.get()) {
                val len = input.read(buffer)
                if (len <= 0) continue

                when (TunPackets.classify(buffer, len)) {
                    TunPackets.Kind.DNS_QUERY -> {
                        val query = buffer.copyOf(len)
                        dnsPool?.execute { forwardDns(query, len, ::writeBack) }
                    }
                    TunPackets.Kind.TCP ->
                        TunPackets.tcpReset(buffer, len)?.let(::writeBack)
                    TunPackets.Kind.UDP_OTHER ->
                        writeBack(TunPackets.icmpPortUnreachable(buffer, len))
                    TunPackets.Kind.OTHER -> Unit
                }
            }
        } catch (e: Exception) {
            if (running.get()) {
                Log.e(TAG, "Tun loop died", e)
                // A dead interceptor means DNS to the routed resolvers is
                // black-holed. Stopping is safer than pretending to run.
                tearDown()
            } else {
                Log.i(TAG, "Tun loop stopped (shutdown)")
            }
        }
    }

    private fun forwardDns(query: ByteArray, len: Int, writeBack: (ByteArray) -> Unit) {
        val payload = TunPackets.udpPayload(query, len) ?: return
        val socket = DatagramSocket()
        try {
            protect(socket)
            socket.soTimeout = DNS_UPSTREAM_TIMEOUT_MS
            socket.send(DatagramPacket(payload, payload.size, activeDns.get(), 53))
            val response = ByteArray(MAX_UDP_PAYLOAD)
            val reply = DatagramPacket(response, response.size)
            socket.receive(reply)
            // Each forward owns its socket, so the reply cannot belong to a
            // different query — no ID/port mix-ups after a timeout.
            TunPackets.udpReply(query, response.copyOf(reply.length))?.let {
                if (running.get()) writeBack(it)
            }
        } catch (_: Exception) {
            // Timeout/unreachable: drop; the client's resolver retries.
        } finally {
            socket.close()
        }
    }

    private fun runStatsLoop() {
        // Last *successful* probe RTT. Timeouts must not poison the jitter
        // computation (|-1 − 50| would read as a 51 ms "spike") nor be
        // charted as a -1 ms latency sample — they are packet loss and are
        // accounted for by the alert engine's rolling loss window.
        var lastGoodLatency = 0.0
        try {
            while (running.get()) {
                Thread.sleep(1000)
                val rtt = probeLatency()
                val lost = rtt < 0
                val latency = if (lost) lastGoodLatency else rtt
                val jitter =
                    if (!lost && lastGoodLatency > 0) {
                        kotlin.math.abs(rtt - lastGoodLatency)
                    } else {
                        0.0
                    }
                if (!lost) lastGoodLatency = rtt

                val lossPct = alertEngine?.onSample(jitter, lost) ?: 0.0

                PingStabilizerStatsSink.emit(
                    mapOf(
                        "tsMs" to System.currentTimeMillis(),
                        "latencyMs" to latency,
                        "jitterMs" to jitter,
                        "lossPct" to lossPct,
                        // Lets the Dart cubit mirror native auto-DNS switches
                        // into its UI state when the app comes back.
                        "activeDnsIp" to activeDns.get().hostAddress,
                    ),
                )
                // Push live HUD into the persistent notification so the user
                // can monitor ping from the shade without opening the app.
                refreshNotification(latency, jitter)
            }
        } catch (_: InterruptedException) {
            // Normal teardown.
        } catch (e: Exception) {
            Log.e(TAG, "Stats loop failed", e)
        }
    }

    /// Last rendered HUD title — skipping identical updates keeps the 1 Hz
    /// loop from spamming NotificationManager (rate-limited on Android 15).
    @Volatile private var lastHudTitle: String? = null

    private fun refreshNotification(latencyMs: Double, jitterMs: Double) {
        try {
            val notification = buildLiveNotification(latencyMs, jitterMs)
            val title = notification.extras.getString(Notification.EXTRA_TITLE)
            if (title != null && title == lastHudTitle) return
            lastHudTitle = title
            val mgr = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            mgr.notify(NOTIFICATION_ID, notification)
        } catch (e: Exception) {
            Log.w(TAG, "Notification refresh failed", e)
        }
    }

    private fun probeLatency(): Double {
        val socket = DatagramSocket().also { protect(it) }
        socket.soTimeout = 500
        return try {
            val target = activeDns.get()
            val payload = byteArrayOf(0x00, 0x00, 0x01, 0x00, 0x00, 0x01, 0x00,
                0x00, 0x00, 0x00, 0x00, 0x00, 0x07, 'e'.code.toByte(),
                'x'.code.toByte(), 'a'.code.toByte(), 'm'.code.toByte(),
                'p'.code.toByte(), 'l'.code.toByte(), 'e'.code.toByte(),
                0x03, 'c'.code.toByte(), 'o'.code.toByte(), 'm'.code.toByte(),
                0x00, 0x00, 0x01, 0x00, 0x01)
            val pkt = DatagramPacket(payload, payload.size, InetSocketAddress(target, 53))
            val start = System.nanoTime()
            socket.send(pkt)
            val response = ByteArray(512)
            val reply = DatagramPacket(response, response.size)
            socket.receive(reply)
            (System.nanoTime() - start) / 1_000_000.0
        } catch (_: Exception) {
            -1.0
        } finally {
            try { socket.close() } catch (_: Exception) {}
        }
    }

    private fun tearDown() {
        if (!running.getAndSet(false)) return
        // Notify Flutter so the Cubit transitions back to idle when the user
        // stops the tunnel from the notification action (or via VpnService.revoke).
        try {
            PingStabilizerStatsSink.emit(mapOf("stopped" to true))
        } catch (_: Exception) {}
        try { alertEngine?.stop() } catch (_: Exception) {}
        alertEngine = null
        try { dnsPool?.shutdownNow() } catch (_: Exception) {}
        dnsPool = null
        try { workerThread?.interrupt() } catch (_: Exception) {}
        try { statsThread?.interrupt() } catch (_: Exception) {}
        try { tunInterface?.close() } catch (_: Exception) {}
        tunInterface = null
        stopForegroundCompat()
        stopSelf()
    }

    private fun stopForegroundCompat() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            stopForeground(STOP_FOREGROUND_REMOVE)
        } else {
            @Suppress("DEPRECATION")
            stopForeground(true)
        }
    }

    override fun onRevoke() {
        tearDown()
        super.onRevoke()
    }

    override fun onDestroy() {
        tearDown()
        super.onDestroy()
    }

    private fun ensureNotificationChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val mgr = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (mgr.getNotificationChannel(CHANNEL_ID) != null) return
        mgr.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                StabilizerConfig.s("hudChannelName", "Ping Stabilizer"),
                NotificationManager.IMPORTANCE_LOW,
            ).apply {
                description = StabilizerConfig.s(
                    "hudChannelDesc",
                    "Persistent notification while the on-device ping stabilizer tunnel is active.",
                )
            },
        )
    }

    /**
     * Persistent foreground HUD. While the stabilizer is active this is the
     * single notification users see — they can read the live ping from the
     * shade and stop the tunnel without opening the app.
     *
     * [latencyMs] <= 0 means "no sample yet" and we render a placeholder.
     */
    private fun buildLiveNotification(latencyMs: Double, jitterMs: Double): Notification {
        val pendingFlags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        } else {
            PendingIntent.FLAG_UPDATE_CURRENT
        }

        val openIntent = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val openPending = PendingIntent.getActivity(this, 0, openIntent, pendingFlags)

        val stopIntent = Intent(this, PingStabilizerVpnService::class.java).apply {
            action = ACTION_STOP
        }
        val stopPending = PendingIntent.getService(this, 1, stopIntent, pendingFlags)

        val title: String
        val text: String
        if (latencyMs <= 0) {
            title = "Torcav"
            text = StabilizerConfig.s("hudMeasuring", "Measuring…")
        } else {
            val dnsLabel = activeDns.get().hostAddress ?: "—"
            // Integer jitter keeps the title stable between seconds so the
            // dedup in [refreshNotification] can actually skip updates.
            title = "Torcav · ${latencyMs.toInt()} ms (±${jitterMs.toInt()} ms)"
            text = StabilizerConfig
                .s("hudBody", "DNS {dns}")
                .replace("{dns}", dnsLabel)
        }

        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle(title)
            .setContentText(text)
            .setSmallIcon(R.drawable.ic_stat_torcav)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setShowWhen(false)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setCategory(NotificationCompat.CATEGORY_SERVICE)
            .setContentIntent(openPending)
            .addAction(
                R.drawable.ic_stat_torcav,
                StabilizerConfig.s("actionStop", "Stop"),
                stopPending,
            )
            .build()
    }
}
