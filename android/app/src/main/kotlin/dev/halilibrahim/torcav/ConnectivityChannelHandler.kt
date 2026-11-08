package dev.halilibrahim.torcav

import android.content.Context
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel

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
    }

    private val mainHandler = Handler(Looper.getMainLooper())
    private val cm = context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager

    @Volatile private var sink: EventChannel.EventSink? = null
    @Volatile private var last: LinkSnapshot? = null
    private var callback: ConnectivityManager.NetworkCallback? = null

    fun register(messenger: BinaryMessenger) {
        EventChannel(messenger, CHANNEL).setStreamHandler(this)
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
                // Another network may already have taken over; ask instead
                // of assuming "none".
                publish(NetworkLink.current(context))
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
