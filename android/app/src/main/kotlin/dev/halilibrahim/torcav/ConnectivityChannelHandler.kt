package dev.halilibrahim.torcav

import android.content.Context
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

/**
 * Streams default-network changes to Dart so open screens refresh when the
 * phone joins, leaves or switches networks instead of waiting for a pull
 * to refresh.
 *
 * Emits only when the transport, validation or captive-portal state
 * changes: `onCapabilitiesChanged` also fires on every signal-strength
 * wobble, which would turn this into a firehose.
 */
class ConnectivityChannelHandler(private val context: Context) : EventChannel.StreamHandler {

    companion object {
        const val CHANNEL = "torcav/connectivity"
        const val LOCAL_LINK_CHANNEL = "torcav/local_link"
    }

    private val mainHandler = Handler(Looper.getMainLooper())
    private val cm = context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager

    @Volatile private var sink: EventChannel.EventSink? = null
    @Volatile private var last: LinkSnapshot? = null
    private var callback: ConnectivityManager.NetworkCallback? = null

    fun register(messenger: BinaryMessenger) {
        EventChannel(messenger, CHANNEL).setStreamHandler(this)
        MethodChannel(messenger, LOCAL_LINK_CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "ipv4") {
                result.success(NetworkSignature.localIpv4(context))
            } else {
                result.notImplemented()
            }
        }
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        sink = events
        last = null
        publish(NetworkLink.current(context))

        val cb = object : ConnectivityManager.NetworkCallback() {
            override fun onCapabilitiesChanged(network: Network, caps: NetworkCapabilities) {
                publish(NetworkLink.of(caps))
            }

            override fun onLost(network: Network) {
                // A default-network callback reports a hand-over through the
                // new network's capabilities; onLost means nothing replaced
                // it. Asking the system here can still return the network
                // being torn down, which hid airplane mode.
                publish(NetworkLink.NONE)
            }
        }
        try {
            cm.registerDefaultNetworkCallback(cb)
            callback = cb
        } catch (_: Exception) {
            // Callback limit or missing permission: the first snapshot was
            // still delivered, refreshes then come from app resume.
        }
    }

    override fun onCancel(arguments: Any?) {
        release()
    }

    /** Also called when the engine goes away without a Dart-side cancel. */
    fun release() {
        sink = null
        callback?.let {
            try {
                cm.unregisterNetworkCallback(it)
            } catch (_: Exception) {
            }
        }
        callback = null
    }

    private fun publish(link: LinkSnapshot) {
        if (link == last) return
        last = link
        val payload = NetworkLink.toMap(link)
        mainHandler.post {
            try {
                sink?.success(payload)
            } catch (_: Exception) {
                // Listener went away mid-emit.
            }
        }
    }
}
