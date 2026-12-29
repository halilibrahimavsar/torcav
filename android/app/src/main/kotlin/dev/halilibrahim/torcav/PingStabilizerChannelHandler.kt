package dev.halilibrahim.torcav

import android.app.Activity
import android.content.Context
import android.net.VpnService
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * MethodChannel + EventChannel handler for the Ping Stabilizer feature.
 *
 * Wires:
 *   - `torcav/ping_stabilizer` (method): prepare, isPrepared, preflight,
 *     consumeUnexpectedStop, start, stop, setDns, updateConfig,
 *     benchmarkDns, systemDns
 *   - `torcav/ping_stabilizer/stats` (event): 1 Hz JitterSample stream
 */
class PingStabilizerChannelHandler(
    private val activity: Activity,
    private val context: Context,
) : MethodChannel.MethodCallHandler {

    companion object {
        const val METHOD_CHANNEL = "torcav/ping_stabilizer"
        const val EVENT_CHANNEL = "torcav/ping_stabilizer/stats"
        const val REQ_VPN = 0xCA7E
        private const val BENCH_ROUNDS = 3
    }

    @Volatile private var pendingPermission: MethodChannel.Result? = null

    fun register(messenger: io.flutter.plugin.common.BinaryMessenger) {
        MethodChannel(messenger, METHOD_CHANNEL).setMethodCallHandler(this)
        EventChannel(messenger, EVENT_CHANNEL).setStreamHandler(PingStabilizerStatsSink)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "isRunning" -> {
                // Lets a freshly started Dart isolate re-attach to a tunnel
                // that outlived the previous one (app swiped from recents
                // while the foreground service kept running).
                result.success(PingStabilizerVpnService.isRunning())
            }
            "isPrepared" -> {
                val intent = VpnService.prepare(context)
                result.success(intent == null)
            }
            "preflight" -> {
                // What to tell the user before the tunnel goes up (K1, K2).
                result.success(
                    mapOf(
                        "privateDnsName" to StabilizerNetworkState.strictPrivateDnsName(context),
                        "otherVpnActive" to StabilizerNetworkState.otherVpnActive(context),
                    ),
                )
            }
            "consumeUnexpectedStop" -> {
                result.success(
                    StabilizerConfig.consumeUnexpectedStop(
                        context,
                        runningNow = PingStabilizerVpnService.isRunning(),
                    ),
                )
            }
            "privateDnsActive" -> {
                result.success(StabilizerNetworkState.privateDnsActive(context))
            }
            "systemDns" -> {
                result.success(StabilizerNetworkState.systemDnsServers(context))
            }
            "prepare" -> {
                val intent = VpnService.prepare(context)
                if (intent == null) {
                    result.success(true)
                } else {
                    pendingPermission?.success(false)
                    pendingPermission = result
                    activity.startActivityForResult(intent, REQ_VPN)
                }
            }
            "start" -> {
                // One tunnel at a time: ours would let the apps a session
                // has paused back online. The session brings this one back.
                if (PlaySessionService.isRunning()) {
                    result.success(false)
                } else {
                    PingStabilizerVpnService.start(context)
                    result.success(true)
                }
            }
            "stop" -> {
                PingStabilizerVpnService.stop(context)
                result.success(null)
            }
            "setDns" -> {
                val ip = call.argument<String>("ip")
                if (ip == null) {
                    result.error("BAD_ARG", "ip required", null)
                } else {
                    PingStabilizerVpnService.setActiveDns(context, ip)
                    result.success(null)
                }
            }
            "updateConfig" -> {
                // Threshold / auto-switch / candidate list / localized
                // notification strings for the native alert engine. Persisted
                // so a STICKY service restart keeps the user's settings even
                // when the Dart side never comes back.
                val rawCandidates = call.argument<List<Map<String, Any?>>>("candidates")
                val candidates = rawCandidates?.mapNotNull { m ->
                    val ip = m["ip"] as? String ?: return@mapNotNull null
                    val label = m["label"] as? String ?: ip
                    ip to label
                }
                @Suppress("UNCHECKED_CAST")
                val strings = call.argument<Map<String, String>>("strings")
                StabilizerConfig.update(
                    context,
                    jitterMs = call.argument<Number>("jitterThresholdMs")?.toDouble(),
                    autoDns = call.argument<Boolean>("autoSwitchDns"),
                    newCandidates = candidates,
                    newStrings = strings,
                )
                // Channels created before the localized strings arrived keep
                // English names in system settings unless renamed here.
                StabilizerNotifier.ensureChannel(context)
                PingStabilizerVpnService.ensureHudChannel(context)
                result.success(null)
            }
            "benchmarkDns" -> {
                val raw = call.argument<List<Map<String, Any?>>>("candidates") ?: emptyList()
                Thread {
                    val benched = raw.map { m ->
                        val ip = m["ip"] as? String ?: ""
                        val label = m["label"] as? String ?: ""
                        val rtt = if (ip.isNotEmpty()) benchmark(ip) else null
                        mapOf<String, Any?>(
                            "ip" to ip,
                            "label" to label,
                            "rttMs" to rtt,
                        )
                    }
                    Handler(Looper.getMainLooper()).post {
                        result.success(benched)
                    }
                }.start()
            }
            else -> result.notImplemented()
        }
    }

    fun onActivityResult(requestCode: Int, resultCode: Int): Boolean {
        if (requestCode != REQ_VPN) return false
        val granted = resultCode == Activity.RESULT_OK
        pendingPermission?.success(granted)
        pendingPermission = null
        return true
    }

    /**
     * Median DNS RTT of one resolver over [BENCH_ROUNDS] queries, alternating
     * the canary names; null when it never answered. One probe per resolver
     * used to decide the ranking, so a single lost or slow packet reordered
     * it.
     *
     * Runs in the app process, which the tunnel excludes via
     * `addDisallowedApplication`, so each candidate is measured directly
     * even while the stabilizer is up.
     */
    private fun benchmark(ip: String): Double? {
        val rtts = mutableListOf<Double>()
        var failures = 0
        for (round in 0 until BENCH_ROUNDS) {
            val name = DnsQuery.BENCH_NAMES[round % DnsQuery.BENCH_NAMES.size]
            val rtt = DnsQuery.probe(ip, timeoutMs = 800, name = name)
            if (rtt >= 0) rtts += rtt else failures++
            // Two misses in a row: unreachable from here, don't wait out more.
            if (rtts.isEmpty() && failures >= 2) break
        }
        if (rtts.isEmpty()) return null
        rtts.sort()
        return rtts[rtts.size / 2]
    }
}
