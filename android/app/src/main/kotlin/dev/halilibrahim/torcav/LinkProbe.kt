package dev.halilibrahim.torcav

import android.content.Context
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.net.NetworkRequest
import android.net.TrafficStats
import android.net.wifi.WifiManager
import android.util.Log
import java.net.Inet4Address
import java.net.InetAddress
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicReference

/**
 * The two pings a session is judged by, and the check before it starts.
 *
 * "Modem" is an ICMP echo to the network's gateway; "internet" is one small
 * DNS question to a public resolver, the same probe the stabilizer uses, so
 * no new address is contacted. Call off the main thread.
 */
class LinkProbe(private val context: Context) {
    companion object {
        private const val TAG = "TorcavLinkProbe"
        private const val PING_TIMEOUT_MS = 500
        private const val CHECK_GAP_MS = 100L
        /** Free and held in turn, twice: one lucky half proves nothing. */
        private const val MODEM_ROUNDS = 2
        private const val MODEM_SAMPLES = 13
        private const val NET_SAMPLES = 20
        private const val CELLULAR_WAIT_MS = 4_000L
    }

    private val cm = context.getSystemService(ConnectivityManager::class.java)

    fun activeNetwork(): Network? = cm?.activeNetwork

    fun isWifi(network: Network?): Boolean = hasTransport(network, NetworkCapabilities.TRANSPORT_WIFI)

    fun isCellular(network: Network?): Boolean =
        hasTransport(network, NetworkCapabilities.TRANSPORT_CELLULAR)

    /** The modem, on a network that has one. */
    fun gatewayOf(network: Network?): InetAddress? {
        network ?: return null
        if (isCellular(network)) return null
        return cm?.getLinkProperties(network)?.routes
            ?.firstOrNull { it.isDefaultRoute && it.gateway is Inet4Address }
            ?.gateway
            ?.takeIf { !it.isAnyLocalAddress }
    }

    /** Round trip to [host] in ms, or null when it stays silent. */
    fun ping(host: InetAddress): Double? = try {
        val start = System.nanoTime()
        if (host.isReachable(PING_TIMEOUT_MS)) (System.nanoTime() - start) / 1e6 else null
    } catch (_: Exception) {
        null
    }

    /** Round trip to the internet in ms, or null when unanswered. */
    fun internet(resolver: String, over: Network? = null): Double? =
        DnsQuery.probe(resolver, timeoutMs = PING_TIMEOUT_MS) { socket ->
            over?.bindSocket(socket)
        }.takeIf { it >= 0 }

    /**
     * The first public resolver that answers here, else the network's own:
     * some networks block DNS to outside, which is not lag.
     */
    fun pickResolver(over: Network? = null): String? {
        val own = if (over == null) StabilizerNetworkState.systemDnsServers(context) else emptyList()
        val candidates = listOfNotNull(PingStabilizerVpnService.activeDnsIp()) +
            StabilizerConfig.candidates.map { it.first } + own
        return candidates.distinct().firstOrNull { ip ->
            internet(ip, over) != null || internet(ip, over) != null
        }
    }

    /**
     * Measures what a session would run on. Wi-Fi: the modem with the radio
     * free to doze, then with the low-latency lock held (Torcav is on screen
     * here, so it counts), then the internet. Mobile data is measured beside
     * it, if the phone has it on — about 25 tiny questions.
     */
    fun check(): Map<String, Any?> {
        val network = activeNetwork()
        val bytesBefore = phoneBytes()
        val startedNs = System.nanoTime()
        val mobile = AtomicReference<Map<String, Any?>?>(null)
        val onWifi = isWifi(network)
        val mobileThread = if (!isCellular(network)) {
            Thread { mobile.set(measureCellular()) }.apply { start() }
        } else {
            null
        }

        val gateway = gatewayOf(network)
        val dozing = mutableListOf<Double?>()
        val awake = mutableListOf<Double?>()
        if (onWifi && gateway != null) {
            repeat(MODEM_ROUNDS) {
                dozing += sample(MODEM_SAMPLES) { ping(gateway) }
                val lock = LowLatencyWifi(context)
                lock.acquire()
                try {
                    Thread.sleep(300)
                    awake += sample(MODEM_SAMPLES) { ping(gateway) }
                } finally {
                    lock.release()
                }
                Thread.sleep(300)
            }
        }
        val resolver = if (network == null) null else pickResolver()
        val net = if (resolver == null) emptyList() else sample(NET_SAMPLES) { internet(resolver) }
        mobileThread?.join(CELLULAR_WAIT_MS + 6_000)
        val seconds = (System.nanoTime() - startedNs) / 1e9
        val moved = phoneBytes() - bytesBefore

        return mapOf(
            "transport" to when {
                network == null -> "none"
                onWifi -> "wifi"
                isCellular(network) -> "mobile"
                else -> "other"
            },
            "modemDozing" to dozing,
            "modemAwake" to awake,
            "internet" to net,
            "mobile" to mobile.get()?.get("samples"),
            "band" to if (onWifi) frequencyMhz() else null,
            // The check itself moves a few kilobytes: whatever is left is
            // this phone's own apps, which pausing can stop.
            "phoneMbps" to if (moved > 0 && seconds > 0) moved * 8 / 1e6 / seconds else 0.0,
        )
    }

    /** Everything this phone sent and received since boot. */
    private fun phoneBytes(): Long =
        TrafficStats.getTotalRxBytes().coerceAtLeast(0) +
            TrafficStats.getTotalTxBytes().coerceAtLeast(0)

    private fun measureCellular(): Map<String, Any?>? {
        val manager = cm ?: return null
        val found = AtomicReference<Network?>(null)
        val ready = CountDownLatch(1)
        val callback = object : ConnectivityManager.NetworkCallback() {
            override fun onAvailable(network: Network) {
                found.set(network)
                ready.countDown()
            }
        }
        return try {
            manager.requestNetwork(
                NetworkRequest.Builder()
                    .addTransportType(NetworkCapabilities.TRANSPORT_CELLULAR)
                    .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                    .build(),
                callback,
            )
            if (!ready.await(CELLULAR_WAIT_MS, TimeUnit.MILLISECONDS)) return null
            val network = found.get() ?: return null
            val resolver = pickResolver(network) ?: return null
            mapOf("samples" to sample(NET_SAMPLES) { internet(resolver, network) })
        } catch (e: Exception) {
            Log.w(TAG, "Mobile data could not be measured", e)
            null
        } finally {
            try { manager.unregisterNetworkCallback(callback) } catch (_: Exception) {}
        }
    }

    private fun sample(count: Int, probe: () -> Double?): List<Double?> = List(count) {
        val started = System.nanoTime()
        val rtt = probe()
        val left = CHECK_GAP_MS - (System.nanoTime() - started) / 1_000_000
        if (left > 0) Thread.sleep(left)
        rtt
    }

    @Suppress("DEPRECATION")
    private fun frequencyMhz(): Int? = try {
        (context.applicationContext.getSystemService(Context.WIFI_SERVICE) as? WifiManager)
            ?.connectionInfo?.frequency?.takeIf { it > 0 }
    } catch (_: Exception) {
        null
    }

    private fun hasTransport(network: Network?, transport: Int): Boolean =
        network != null && cm?.getNetworkCapabilities(network)?.hasTransport(transport) == true
}
