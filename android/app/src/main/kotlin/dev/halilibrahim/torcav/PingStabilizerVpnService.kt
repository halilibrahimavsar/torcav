package dev.halilibrahim.torcav

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.media.AudioManager
import android.net.ConnectivityManager
import android.net.LinkProperties
import android.net.Network
import android.net.NetworkCapabilities
import android.net.NetworkRequest
import android.net.VpnService
import android.os.Build
import android.os.ParcelFileDescriptor
import android.os.PowerManager
import android.system.OsConstants
import android.util.Log
import androidx.core.app.NotificationCompat
import java.io.DataInputStream
import java.io.FileInputStream
import java.io.FileOutputStream
import java.net.DatagramPacket
import java.net.DatagramSocket
import java.net.InetAddress
import java.net.InetSocketAddress
import java.net.Socket
import java.util.concurrent.ArrayBlockingQueue
import java.util.concurrent.RejectedExecutionException
import java.util.concurrent.ScheduledExecutorService
import java.util.concurrent.ScheduledThreadPoolExecutor
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicReference

/**
 * On-device ping stabilizer tunnel.
 *
 * What it actually does — and the UI must not claim more:
 *   - Becomes the system resolver at a virtual address ([VIRTUAL_DNS]) and
 *     forwards every query, over UDP or TCP, to the user-selected public
 *     resolver, so a DNS swap is live without reconnects.
 *   - Emits latency/jitter/loss samples to Flutter (1 Hz while the user is
 *     looking or on a call, every 10 s otherwise) and feeds the native
 *     [StabilizerAlertEngine].
 *   - Runs as a foreground service (mandatory for VpnService).
 *
 * It does not reroute, prioritise or mark other apps' traffic: the only
 * route into the TUN is the /32 of [VIRTUAL_DNS]. Everything else —
 * including pings, DoH and DoT to public resolvers — uses the normal
 * interface untouched.
 */
class PingStabilizerVpnService : VpnService() {

    companion object {
        private const val TAG = "TorcavStabilizer"
        private const val CHANNEL_ID = "torcav_ping_stabilizer"
        private const val NOTIFICATION_ID = 4343

        const val ACTION_START = "dev.halilibrahim.torcav.STABILIZER_START"
        const val ACTION_STOP = "dev.halilibrahim.torcav.STABILIZER_STOP"

        /** Upstream resolver wait before the client gets SERVFAIL. */
        private const val DNS_UPSTREAM_TIMEOUT_MS = 2_000

        /** Read timeout of one DNS-over-TCP exchange with the upstream. */
        private const val DNS_TCP_TIMEOUT_MS = 3_000

        /** Concurrent in-flight DNS forwards; excess queries are dropped (clients retry). */
        private const val DNS_WORKERS = 8
        private const val DNS_QUEUE = 64

        /** Largest UDP payload; EDNS0 answers routinely exceed the old 2 KB buffer. */
        private const val MAX_UDP_PAYLOAD = 65_507

        /** The TUN's own address and the resolver address it gives the system. */
        const val TUN_ADDRESS = "10.222.0.2"
        const val VIRTUAL_DNS = "10.222.0.1"

        /** Probe cadence while the screen is on or a call is up, and otherwise. */
        private const val PROBE_INTERVAL_WATCHED_MS = 1_000L
        private const val PROBE_INTERVAL_IDLE_MS = 10_000L
        private const val BENCH_INTERVAL_IDLE_MS = 180_000L

        /** Unanswered probes in a row before the HUD says "no response". */
        private const val NO_RESPONSE_STREAK = 3

        /** Retransmit timer granularity of the DNS-over-TCP bridge. */
        private const val TCP_TICK_MS = 200L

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

        /**
         * Creates or renames the HUD channel. Creating an existing channel
         * updates its name, so this also fixes one first created with the
         * English fallback before Dart pushed localized strings.
         */
        fun ensureHudChannel(context: Context) {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
            val mgr = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            mgr.createNotificationChannel(
                NotificationChannel(
                    CHANNEL_ID,
                    StabilizerConfig.s("hudChannelName", "Ping stabilizer"),
                    NotificationManager.IMPORTANCE_LOW,
                ).apply {
                    description = StabilizerConfig.s(
                        "hudChannelDesc",
                        "Persistent notification while the on-device ping stabilizer tunnel is active.",
                    )
                },
            )
        }
    }

    /** Why the tunnel stopped; sent to Dart and, unless the user asked, notified. */
    private enum class StopReason(val wireName: String) {
        USER("user"),
        PRIVATE_DNS("privateDns"),
        REVOKED("revoked"),
        ERROR("error"),
    }

    private var tunInterface: ParcelFileDescriptor? = null
    @Volatile private var tunOutput: FileOutputStream? = null
    @Volatile private var workerThread: Thread? = null
    @Volatile private var statsThread: Thread? = null
    @Volatile private var dnsPool: ThreadPoolExecutor? = null

    /**
     * Rule engine living in this process so jitter/loss/DNS alerts and the
     * auto-DNS-switch keep working after the Flutter activity (and its Dart
     * isolate) is gone. See [StabilizerAlertEngine] for the rationale.
     */
    @Volatile private var alertEngine: StabilizerAlertEngine? = null

    /** Answers DNS over TCP inside the tunnel (truncated UDP answers retry there). */
    @Volatile private var tcpBridge: DnsTcpBridge? = null
    @Volatile private var tickScheduler: ScheduledExecutorService? = null
    private val tickPending = AtomicBoolean(false)

    // ── The real network underneath (Torcav is excluded from the tunnel) ──
    private val online = AtomicBoolean(true)
    @Volatile private var currentNetwork: Network? = null
    private val networkChanged = AtomicBoolean(false)
    @Volatile private var networkCallback: ConnectivityManager.NetworkCallback? = null

    /** Non-VPN networks with internet, by id. "Online" = at least one. */
    private val physicalNetworks = java.util.concurrent.ConcurrentHashMap.newKeySet<Network>()
    @Volatile private var physicalCallback: ConnectivityManager.NetworkCallback? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            tearDown(StopReason.USER)
            return START_NOT_STICKY
        }
        establish()
        return START_STICKY
    }

    /**
     * Builds the TUN interface.
     *
     * **Critical:** no catch-all `0.0.0.0/0` route. The system resolver is
     * pointed at [VIRTUAL_DNS] and that /32 is the only route in; everything
     * else uses the device's normal route. (It used to route the public
     * resolvers' own addresses, which broke pings, DoH and DoT to them.)
     *
     * Torcav itself is excluded from the tunnel: its own diagnostics (DNS
     * security test, resolver benchmark, pings to 8.8.8.8) must measure the
     * real network, not our rewrite of it.
     */
    private fun buildTunnel(): ParcelFileDescriptor? {
        val builder = Builder()
            .addAddress(TUN_ADDRESS, 24)
            .addDnsServer(VIRTUAL_DNS)
            .addRoute(VIRTUAL_DNS, 32)
            .setMtu(1500)
            .setSession("Torcav Stabilizer")
            .setBlocking(true)
            // A VPN that adds nothing IPv6 BLOCKS all IPv6 traffic by
            // default. With only IPv4 resolver routes here, that cut every
            // app's IPv6 while the stabilizer ran: on IPv6 networks (most
            // Turkish mobile and many fibre lines) a WhatsApp call or game
            // session riding IPv6 dropped while IPv4 browsing still worked.
            // Let IPv6 fall through to the real network untouched.
            .allowFamily(OsConstants.AF_INET6)

        // VPNs count as metered by default (targetSdk 29+). This tunnel
        // carries a handful of DNS packets, so the network's meteredness
        // must follow the real link — otherwise Wi-Fi turned "metered"
        // while it ran (apps throttled video calls, Data Saver blocked
        // background data, unmetered-only jobs stopped).
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            builder.setMetered(false)
        }

        try {
            builder.addDisallowedApplication(packageName)
        } catch (e: PackageManager.NameNotFoundException) {
            Log.w(TAG, "Could not exclude own package from tunnel", e)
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
        ensureHudChannel(this)
        startForeground(NOTIFICATION_ID, buildLiveNotification(HudState.Measuring))

        // Strict Private DNS + this tunnel = no name resolves for any app
        // (K1). The app refuses before starting; this catches STICKY
        // restarts and any path that skipped the check.
        if (StabilizerNetworkState.strictPrivateDnsName(this) != null) {
            Log.w(TAG, "Strict Private DNS is on — not starting the tunnel")
            abortStart(StopReason.PRIVATE_DNS)
            return
        }

        val tun = buildTunnel()
        if (tun == null) {
            Log.e(TAG, "VpnService.Builder.establish() returned null")
            abortStart(StopReason.ERROR)
            return
        }
        tunInterface = tun
        tunOutput = FileOutputStream(tun.fileDescriptor)
        running.set(true)
        StabilizerConfig.markRunning(applicationContext, true)
        watchNetwork()

        dnsPool = ThreadPoolExecutor(
            DNS_WORKERS, DNS_WORKERS, 30, TimeUnit.SECONDS,
            ArrayBlockingQueue(DNS_QUEUE),
            { r -> Thread(r, "TorcavStabilizer-dns").apply { isDaemon = true } },
            ThreadPoolExecutor.DiscardPolicy(),
        ).apply { allowCoreThreadTimeOut(true) }

        alertEngine = StabilizerAlertEngine(
            applicationContext,
            protector = { protect(it) },
            benchIntervalMs = {
                if (userIsWatching()) StabilizerAlertEngine.BENCH_INTERVAL_MS
                else BENCH_INTERVAL_IDLE_MS
            },
        ).also { it.start() }

        tickScheduler = ScheduledThreadPoolExecutor(1) { r ->
            Thread(r, "TorcavStabilizer-tcp").apply { isDaemon = true }
        }
        tcpBridge = DnsTcpBridge(
            output = ::writeBack,
            resolve = { query, done ->
                val pool = dnsPool
                if (pool == null || pool.queue.remainingCapacity() == 0) {
                    done(null)
                } else {
                    pool.execute {
                        done(resolveOverTcp(query))
                        scheduleBridgeTick()
                    }
                }
            },
        )

        workerThread = Thread({ runInterceptor(tun) }, "TorcavStabilizer-tun").apply {
            start()
        }
        statsThread = Thread({ runStatsLoop() }, "TorcavStabilizer-stats").apply {
            start()
        }
    }

    /** Ends a start attempt that never brought the tunnel up. */
    private fun abortStart(reason: StopReason) {
        // `startForeground` has already run. Complete the same lifecycle as a
        // normal stop so the UI gets an immediate stopped event instead of
        // remaining in "active" for the watchdog's 35-second timeout.
        StabilizerConfig.markRunning(applicationContext, false)
        PingStabilizerStatsSink.emit(mapOf("stopped" to true, "reason" to reason.wireName))
        notifyStopped(reason)
        stopForegroundCompat()
        stopSelf()
    }

    private fun writeBack(packet: ByteArray) {
        val out = tunOutput ?: return
        synchronized(out) { out.write(packet) }
    }

    /**
     * Reads packets off the TUN. Only traffic to [VIRTUAL_DNS] arrives.
     * DNS queries are forwarded concurrently to the active resolver (one
     * slow answer never stalls the others); DNS over TCP goes through
     * [tcpBridge]. Anything else sent to the virtual address is refused
     * explicitly — a TCP reset or ICMP port-unreachable — so DoT probes and
     * stray clients fail at once instead of hanging until their timeout.
     */
    private fun runInterceptor(tun: ParcelFileDescriptor) {
        val input = FileInputStream(tun.fileDescriptor)
        val buffer = ByteArray(32767)

        try {
            while (running.get()) {
                val len = input.read(buffer)
                if (len <= 0) continue

                when (TunPackets.classify(buffer, len)) {
                    TunPackets.Kind.DNS_QUERY -> {
                        val query = buffer.copyOf(len)
                        dnsPool?.execute { forwardDns(query, len) }
                    }
                    TunPackets.Kind.DNS_TCP -> {
                        val bridge = tcpBridge
                        if (bridge == null) {
                            TunPackets.tcpReset(buffer, len)?.let(::writeBack)
                        } else {
                            bridge.onSegment(buffer, len)
                            if (bridge.connectionCount() > 0) scheduleBridgeTick()
                        }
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
                // A dead interceptor means every app's DNS is black-holed.
                // Stopping is safer than pretending to run.
                tearDown(StopReason.ERROR)
            } else {
                Log.i(TAG, "Tun loop stopped (shutdown)")
            }
        }
    }

    private fun forwardDns(query: ByteArray, len: Int) {
        val payload = TunPackets.udpPayload(query, len) ?: return
        val answer = resolveOverUdp(payload) ?: return
        TunPackets.udpReply(query, answer)?.let {
            if (running.get()) writeBack(it)
        }
    }

    /**
     * One UDP exchange with the active resolver. Each forward owns its
     * socket, so a reply cannot belong to a different query.
     *
     * Any failure answers SERVFAIL instead of staying silent: a dropped
     * query costs the client's resolver ~10 s of retries (seen with names
     * Turkish ISPs block — they refuse plain DNS to public resolvers, K6).
     * The socket is connected so that such an ICMP refusal surfaces at once
     * as an exception rather than as a 2 s timeout.
     */
    private fun resolveOverUdp(payload: ByteArray): ByteArray? {
        val socket = DatagramSocket()
        return try {
            protect(socket)
            socket.soTimeout = DNS_UPSTREAM_TIMEOUT_MS
            socket.connect(activeDns.get(), 53)
            socket.send(DatagramPacket(payload, payload.size))
            val response = ByteArray(MAX_UDP_PAYLOAD)
            val reply = DatagramPacket(response, response.size)
            socket.receive(reply)
            // A truncated answer passes through as is: the client retries
            // over TCP, which [tcpBridge] carries.
            response.copyOf(reply.length)
        } catch (_: Exception) {
            DnsMessages.servfail(payload)
        } finally {
            socket.close()
        }
    }

    /** One DNS-over-TCP exchange with the active resolver, for [tcpBridge]. */
    private fun resolveOverTcp(query: ByteArray): ByteArray? {
        val socket = Socket()
        return try {
            // A fresh java.net.Socket has no file descriptor until it is
            // bound, and protect(Socket) needs one: without bind() it throws
            // and every TCP lookup (large answers, TC retries) fails.
            socket.bind(null)
            if (!protect(socket)) return DnsMessages.servfail(query)
            socket.connect(InetSocketAddress(activeDns.get(), 53), DNS_UPSTREAM_TIMEOUT_MS)
            socket.soTimeout = DNS_TCP_TIMEOUT_MS
            val framed = ByteArray(2 + query.size)
            framed[0] = (query.size ushr 8).toByte()
            framed[1] = query.size.toByte()
            System.arraycopy(query, 0, framed, 2, query.size)
            socket.getOutputStream().apply {
                write(framed)
                flush()
            }
            val input = DataInputStream(socket.getInputStream())
            val answer = ByteArray(input.readUnsignedShort())
            input.readFully(answer)
            answer
        } catch (_: Exception) {
            DnsMessages.servfail(query)
        } finally {
            try { socket.close() } catch (_: Exception) {}
        }
    }

    private fun scheduleBridgeTick() {
        val scheduler = tickScheduler ?: return
        if (!tickPending.compareAndSet(false, true)) return
        try {
            scheduler.schedule({
                tickPending.set(false)
                val more = try { tcpBridge?.tick() ?: false } catch (_: Exception) { false }
                if (more && running.get()) scheduleBridgeTick()
            }, TCP_TICK_MS, TimeUnit.MILLISECONDS)
        } catch (_: RejectedExecutionException) {
            tickPending.set(false)
        }
    }

    /**
     * Follows the real (non-VPN) networks underneath the tunnel:
     *  - no network → samples are marked offline, and no loss alert fires;
     *  - a different network → alert windows and the baseline start over;
     *  - strict Private DNS switched on → the tunnel stops (K1).
     */
    private fun watchNetwork() {
        val cm = getSystemService(ConnectivityManager::class.java) ?: return
        currentNetwork = cm.activeNetwork
        // "Online" and "the network changed" come from the physical
        // networks, not from the default-network callback: with the tunnel
        // up, that callback did not report the loss when the phone went
        // offline (airplane mode, emulator), so the HUD said "no response"
        // instead of "no connection" and the rules were never reset.
        val physical = object : ConnectivityManager.NetworkCallback() {
            override fun onAvailable(network: Network) {
                val wasOffline = physicalNetworks.isEmpty()
                physicalNetworks.add(network)
                online.set(true)
                // Back from offline: a new path, so a new baseline.
                if (wasOffline) networkChanged.set(true)
            }

            override fun onLost(network: Network) {
                physicalNetworks.remove(network)
                online.set(physicalNetworks.isNotEmpty())
                // The link we were on went away (Wi-Fi → mobile, or the
                // mobile network lingering after Wi-Fi joined).
                networkChanged.set(true)
            }
        }
        try {
            val request = NetworkRequest.Builder()
                .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                .addCapability(NetworkCapabilities.NET_CAPABILITY_NOT_VPN)
                .build()
            // Initial guess before the callbacks arrive; they take over.
            online.set(cm.activeNetwork != null)
            cm.registerNetworkCallback(request, physical)
            physicalCallback = physical
        } catch (e: Exception) {
            Log.w(TAG, "Could not watch physical networks", e)
        }
        val callback = object : ConnectivityManager.NetworkCallback() {
            override fun onAvailable(network: Network) {
                val previous = currentNetwork
                if (previous != null && previous != network) networkChanged.set(true)
                currentNetwork = network
            }

            override fun onLost(network: Network) {
                if (network == currentNetwork) currentNetwork = null
            }

            override fun onLinkPropertiesChanged(network: Network, lp: LinkProperties) {
                if (running.get() && StabilizerNetworkState.privateDnsName(lp) != null) {
                    Log.w(TAG, "Strict Private DNS switched on — stopping the tunnel")
                    tearDown(StopReason.PRIVATE_DNS)
                }
            }
        }
        try {
            cm.registerDefaultNetworkCallback(callback)
            networkCallback = callback
        } catch (e: Exception) {
            Log.w(TAG, "Could not watch the default network", e)
        }
    }

    /** Screen on, or a phone/VoIP call in progress: someone wants live numbers. */
    private fun userIsWatching(): Boolean {
        val power = getSystemService(PowerManager::class.java)
        if (power?.isInteractive != false) return true
        val mode = getSystemService(AudioManager::class.java)?.mode
        return mode == AudioManager.MODE_IN_CALL || mode == AudioManager.MODE_IN_COMMUNICATION
    }

    private fun runStatsLoop() {
        // Last *answered* probe RTT. Timeouts must not poison the jitter
        // estimate nor be charted as a latency — they are packet loss.
        var lastGoodLatency = 0.0
        var lostStreak = 0
        val jitter = JitterEstimator()
        var sinceProbeMs = Long.MAX_VALUE / 2
        try {
            while (running.get()) {
                Thread.sleep(PROBE_INTERVAL_WATCHED_MS)
                sinceProbeMs += PROBE_INTERVAL_WATCHED_MS
                val interval =
                    if (userIsWatching()) PROBE_INTERVAL_WATCHED_MS else PROBE_INTERVAL_IDLE_MS
                if (sinceProbeMs < interval) continue
                sinceProbeMs = 0

                if (networkChanged.getAndSet(false)) {
                    alertEngine?.onNetworkChanged()
                    jitter.reset()
                    lastGoodLatency = 0.0
                }
                val isOnline = online.get()
                val rtt = if (isOnline) probeLatency() else -1.0
                val lost = rtt < 0
                if (lost) {
                    lostStreak++
                } else {
                    lostStreak = 0
                    lastGoodLatency = rtt
                    jitter.onRtt(rtt)
                }
                val latency = if (lost) lastGoodLatency else rtt

                val outcome = alertEngine?.onSample(
                    latencyMs = latency,
                    jitterMs = jitter.jitterMs,
                    lost = lost,
                    online = isOnline,
                )

                PingStabilizerStatsSink.emit(
                    mapOf(
                        "tsMs" to System.currentTimeMillis(),
                        "latencyMs" to latency,
                        "jitterMs" to jitter.jitterMs,
                        "lossPct" to (outcome?.lossPct ?: 0.0),
                        "lost" to lost,
                        "offline" to !isOnline,
                        "baselineMs" to outcome?.baselineMs,
                        // Episodes in progress — the in-app cards follow the
                        // same verdict as the notifications.
                        "alerts" to (outcome?.active?.map { it.wireName } ?: emptyList<String>()),
                        // Lets the Dart cubit mirror native auto-DNS switches
                        // into its UI state when the app comes back.
                        "activeDnsIp" to activeDns.get().hostAddress,
                    ),
                )
                // Push live HUD into the persistent notification so the user
                // can monitor ping from the shade without opening the app.
                refreshNotification(
                    when {
                        !isOnline -> HudState.Offline
                        lostStreak >= NO_RESPONSE_STREAK -> HudState.NoResponse
                        lastGoodLatency <= 0 -> HudState.Measuring
                        else -> HudState.Live(latency, jitter.jitterMs)
                    },
                )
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

    private fun refreshNotification(state: HudState) {
        try {
            val notification = buildLiveNotification(state)
            val title = notification.extras.getString(Notification.EXTRA_TITLE)
            if (title != null && title == lastHudTitle) return
            lastHudTitle = title
            val mgr = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            mgr.notify(NOTIFICATION_ID, notification)
        } catch (e: Exception) {
            Log.w(TAG, "Notification refresh failed", e)
        }
    }

    private fun probeLatency(): Double =
        DnsQuery.probe(
            activeDns.get().hostAddress ?: "1.1.1.1",
            timeoutMs = 500,
            id = 0x0000,
        ) { protect(it) }

    private fun tearDown(reason: StopReason) {
        if (!running.getAndSet(false)) return
        StabilizerConfig.markRunning(applicationContext, false)
        // Notify Flutter so the Cubit transitions back to idle when the user
        // stops the tunnel from the notification action (or via VpnService.revoke).
        try {
            PingStabilizerStatsSink.emit(mapOf("stopped" to true, "reason" to reason.wireName))
        } catch (_: Exception) {}
        networkCallback?.let { cb ->
            try {
                getSystemService(ConnectivityManager::class.java)?.unregisterNetworkCallback(cb)
            } catch (_: Exception) {}
        }
        networkCallback = null
        physicalCallback?.let { cb ->
            try {
                getSystemService(ConnectivityManager::class.java)?.unregisterNetworkCallback(cb)
            } catch (_: Exception) {}
        }
        physicalCallback = null
        physicalNetworks.clear()
        try { alertEngine?.stop() } catch (_: Exception) {}
        alertEngine = null
        try { tickScheduler?.shutdownNow() } catch (_: Exception) {}
        tickScheduler = null
        tcpBridge = null
        try { dnsPool?.shutdownNow() } catch (_: Exception) {}
        dnsPool = null
        try { workerThread?.interrupt() } catch (_: Exception) {}
        try { statsThread?.interrupt() } catch (_: Exception) {}
        try { tunInterface?.close() } catch (_: Exception) {}
        tunInterface = null
        tunOutput = null
        stopForegroundCompat()
        notifyStopped(reason)
        stopSelf()
    }

    /**
     * Says why the stabilizer stopped when the user did not stop it, so it
     * does not just vanish from the shade. Only reasons the user can act on.
     */
    private fun notifyStopped(reason: StopReason) {
        val body = when (reason) {
            StopReason.PRIVATE_DNS -> StabilizerConfig.s(
                "stoppedPrivateDnsBody",
                "Private DNS is on. Android cannot run it together with the stabilizer.",
            )
            StopReason.REVOKED -> StabilizerConfig.s(
                "stoppedRevokedBody",
                "Another VPN was turned on, or the VPN was disconnected in settings.",
            )
            StopReason.USER, StopReason.ERROR -> return
        }
        StabilizerNotifier.notify(
            applicationContext,
            id = StabilizerAlertEngine.ID_STOPPED,
            title = StabilizerConfig.s("stoppedTitle", "Ping stabilizer stopped"),
            body = body,
        )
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
        // Another VPN took over, or the user disconnected us in settings.
        tearDown(StopReason.REVOKED)
        super.onRevoke()
    }

    override fun onDestroy() {
        tearDown(StopReason.USER)
        super.onDestroy()
    }

    /** What the persistent HUD shows. */
    private sealed interface HudState {
        object Measuring : HudState
        object Offline : HudState
        object NoResponse : HudState
        data class Live(val latencyMs: Double, val jitterMs: Double) : HudState
    }

    /**
     * Persistent foreground HUD. While the stabilizer is active this is the
     * single notification users see — they can read the live ping from the
     * shade and stop the tunnel without opening the app.
     *
     * During an outage it says so instead of repeating the last good value
     * (it used to show "10 ms" through 70 s of airplane mode).
     */
    private fun buildLiveNotification(state: HudState): Notification {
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

        val dnsBody = StabilizerConfig
            .s("hudBody", "DNS {dns}")
            .replace("{dns}", activeDns.get().hostAddress ?: "—")
        val title: String
        val text: String
        when (state) {
            HudState.Measuring -> {
                title = "Torcav"
                text = StabilizerConfig.s("hudMeasuring", "Measuring…")
            }
            HudState.Offline -> {
                title = "Torcav · " + StabilizerConfig.s("hudOffline", "no connection")
                text = dnsBody
            }
            HudState.NoResponse -> {
                title = "Torcav · " + StabilizerConfig.s("hudNoResponse", "no response")
                text = dnsBody
            }
            is HudState.Live -> {
                // Integer jitter keeps the title stable between seconds so the
                // dedup in [refreshNotification] can actually skip updates.
                title = "Torcav · ${state.latencyMs.toInt()} ms (±${state.jitterMs.toInt()} ms)"
                text = dnsBody
            }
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
