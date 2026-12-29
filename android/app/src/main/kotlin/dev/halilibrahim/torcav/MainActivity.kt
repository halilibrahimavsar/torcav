package dev.halilibrahim.torcav

import android.content.Intent
import android.net.wifi.WifiManager
import android.os.Build
import android.os.Bundle
import android.text.TextUtils
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val WIFI_EXTENDED_CHANNEL = "torcav/wifi_extended"
    private val MONITORING_CHANNEL = "torcav/background_monitor"
    private val SPEED_PROBE_CHANNEL = "torcav/speed_probe"

    private val LAUNCH_CHANNEL = "torcav/launch"
    private val SCREEN_CHANNEL = "torcav/screen"

    private var pingStabilizerHandler: PingStabilizerChannelHandler? = null
    private var connectivityHandler: ConnectivityChannelHandler? = null

    /**
     * In-app route from a launcher shortcut, held until Dart is ready to
     * navigate (splash finished). Dart validates it against an allowlist.
     */
    private var pendingRoute: String? = null
    private var launchChannel: MethodChannel? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        // Before super: configureFlutterEngine runs inside it. Skip on
        // recreation so restoring the task does not replay the shortcut.
        if (savedInstanceState == null) pendingRoute = routeFrom(intent)
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        val route = routeFrom(intent) ?: return
        // App already running (singleTop): navigate now.
        launchChannel?.invokeMethod("open", route) ?: run { pendingRoute = route }
    }

    private fun routeFrom(intent: Intent?): String? =
        intent?.getStringExtra("route")?.takeIf { it.startsWith("/") }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        pingStabilizerHandler = PingStabilizerChannelHandler(this, applicationContext).also {
            it.register(flutterEngine.dartExecutor.binaryMessenger)
        }

        PlaySessionChannelHandler(applicationContext)
            .register(flutterEngine.dartExecutor.binaryMessenger)

        CellularChannelHandler(applicationContext)
            .register(flutterEngine.dartExecutor.binaryMessenger)

        connectivityHandler = ConnectivityChannelHandler(applicationContext).also {
            it.register(flutterEngine.dartExecutor.binaryMessenger)
        }

        EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            InAppAlertBridge.EVENT_CHANNEL,
        ).setStreamHandler(InAppAlertBridge)

        launchChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            LAUNCH_CHANNEL,
        ).also {
            it.setMethodCallHandler { call, result ->
                when (call.method) {
                    "takePendingRoute" -> {
                        result.success(pendingRoute)
                        pendingRoute = null
                    }
                    else -> result.notImplemented()
                }
            }
        }

        // A walk through the home goes on without touches; a screen that went
        // dark would stop the steps and the signal readings with it.
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SCREEN_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "keepOn" -> {
                    if (call.arguments == true) {
                        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    } else {
                        window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            WIFI_EXTENDED_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getExtendedResults" -> {
                    try {
                        result.success(getExtendedWifiResults())
                    } catch (e: Exception) {
                        result.error("WIFI_EXTENDED_ERROR", e.message, null)
                    }
                }
                "getConnectedSignal" -> {
                    try {
                        result.success(getConnectedSignal())
                    } catch (e: Exception) {
                        result.error("WIFI_CONNECTED_ERROR", e.message, null)
                    }
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            MONITORING_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "start" -> {
                    val tickMs = (call.argument<Number>("tickMs") ?: 1_800_000L).toLong()
                    val strings =
                        call.argument<Map<String, String>>("strings") ?: emptyMap()
                    MonitoringWorker.schedule(applicationContext, tickMs, strings)
                    result.success(true)
                }
                "stop" -> {
                    MonitoringWorker.cancel(applicationContext)
                    result.success(true)
                }
                "status" -> {
                    result.success(MonitoringWorker.status(applicationContext))
                }
                // "Delete all my data": everything the services kept.
                "wipeData" -> {
                    MonitoringWorker.wipeData(applicationContext)
                    SpeedProbeWorker.wipeData(applicationContext)
                    PlaySessionService.wipeData(applicationContext)
                    result.success(null)
                }
                "peekEvents" -> {
                    result.success(MonitoringWorker.peekEvents(applicationContext))
                }
                "ackEvents" -> {
                    val upToMs = (call.argument<Number>("upToMs") ?: 0L).toLong()
                    MonitoringWorker.ackEvents(applicationContext, upToMs)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SPEED_PROBE_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "start" -> {
                    val intervalMs =
                        (call.argument<Number>("intervalMs") ?: 43_200_000L).toLong()
                    SpeedProbeWorker.schedule(applicationContext, intervalMs)
                    result.success(true)
                }
                "stop" -> {
                    SpeedProbeWorker.cancel(applicationContext)
                    result.success(true)
                }
                "peek" -> {
                    result.success(SpeedProbeWorker.peek(applicationContext))
                }
                "networkSignature" -> {
                    result.success(NetworkSignature.current(applicationContext))
                }
                "ack" -> {
                    val upToMs = (call.argument<Number>("upToMs") ?: 0L).toLong()
                    SpeedProbeWorker.ack(applicationContext, upToMs)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onResume() {
        super.onResume()
        InAppAlertBridge.isForeground = true
    }

    override fun onPause() {
        InAppAlertBridge.isForeground = false
        super.onPause()
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (pingStabilizerHandler?.onActivityResult(requestCode, resultCode) == true) {
            return
        }
        super.onActivityResult(requestCode, resultCode, data)
    }

    @Suppress("DEPRECATION")
    private fun getExtendedWifiResults(): List<Map<String, Any?>> {
        val wifiManager =
            applicationContext.getSystemService(WIFI_SERVICE) as WifiManager

        val scanResults = wifiManager.scanResults ?: return emptyList()

        return scanResults.map { sr ->
            val map = mutableMapOf<String, Any?>()
            map["bssid"] = sr.BSSID?.uppercase()
            map["capabilities"] = sr.capabilities
            map["timestampUs"] = sr.timestamp

            // channelWidth + centerFreq0: API 23+ (Android 6.0)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                map["channelWidth"] = sr.channelWidth
                // Center of the full 40/80/160 MHz block; ScanResult.frequency
                // is only the primary 20 MHz channel. 0 when not applicable.
                map["centerFreq0"] = sr.centerFreq0
            } else {
                map["channelWidth"] = null
                map["centerFreq0"] = null
            }

            // wifiStandard: API 30+ (Android 11)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                map["wifiStandard"] = sr.wifiStandard
            } else {
                map["wifiStandard"] = null
            }

            // apMldMacAddress: API 33+ (Android 13, Wi-Fi 7)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                map["apMldMac"] = sr.apMldMacAddress?.toString()
            } else {
                map["apMldMac"] = null
            }

            map
        }
    }

    /**
     * The current Wi-Fi link's signal. Without location access Android hides
     * the SSID and BSSID but still reports RSSI, frequency and link speed —
     * so those come back with `bssid` = null instead of nothing at all.
     * Callers that need the identity (heatmap, diagnostics) filter on it.
     */
    @Suppress("DEPRECATION")
    private fun getConnectedSignal(): Map<String, Any?>? {
        val wifiManager =
            applicationContext.getSystemService(WIFI_SERVICE) as WifiManager
        val info = wifiManager.connectionInfo ?: return null
        val rssi = info.rssi
        // -127 is WifiInfo.INVALID_RSSI: not associated with any network.
        if (rssi <= -127 || rssi >= 0) return null

        val bssid = info.bssid
            ?.takeUnless { it.isBlank() || it == "02:00:00:00:00:00" }
            ?.uppercase()
        // A redacted BSSID could also mean "not on Wi-Fi"; only trust the
        // signal when the OS reports a Wi-Fi network.
        if (bssid == null && !NetworkLink.hasWifiNetwork(applicationContext)) {
            return null
        }

        val normalizedSsid =
            info.ssid
                ?.trim()
                ?.removePrefix("\"")
                ?.removeSuffix("\"")
                ?.takeUnless { TextUtils.isEmpty(it) || it == "<unknown ssid>" }
                ?: ""

        return mapOf(
            "ssid" to normalizedSsid,
            "bssid" to bssid,
            "rssi" to rssi,
            "frequency" to info.frequency,
            "linkSpeedMbps" to info.linkSpeed,
            "timestampMs" to System.currentTimeMillis(),
        )
    }

    override fun cleanUpFlutterEngine(flutterEngine: io.flutter.embedding.engine.FlutterEngine) {
        launchChannel = null
        connectivityHandler?.release()
        connectivityHandler = null
        PingStabilizerStatsSink.reset()
        super.cleanUpFlutterEngine(flutterEngine)
    }

    override fun onDestroy() {
        PingStabilizerStatsSink.reset()
        super.onDestroy()
    }
}
