package dev.halilibrahim.torcav

import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.EventChannel
import java.util.concurrent.CopyOnWriteArraySet

/** What a play session looks like right now. */
data class PlaySessionState(
    val focusPackage: String,
    val focusLabel: String,
    val startedAt: Long,
    /** Apps without internet for the duration; 0 when nothing is paused. */
    val pausedCount: Int = 0,
    /** Null until the first answer. */
    val latencyMs: Double? = null,
    val jitterMs: Double = 0.0,
    /** The spike being shown, for a few seconds after it happened. */
    val side: LagSide? = null,
    val offline: Boolean = false,
    val onWifi: Boolean = false,
    /** The Wi-Fi radio is being kept awake at this moment. */
    val lowLatency: Boolean = false,
) {
    fun toMap(): Map<String, Any?> = mapOf(
        "running" to true,
        "focusPackage" to focusPackage,
        "focusLabel" to focusLabel,
        "startedAt" to startedAt,
        "pausedCount" to pausedCount,
        "latencyMs" to latencyMs,
        "jitterMs" to jitterMs,
        "side" to side?.wireName,
        "offline" to offline,
        "onWifi" to onWifi,
        "lowLatency" to lowLatency,
    )
}

/** Shares the session state inside the process: service → HUD and Dart. */
object PlaySessionBus : EventChannel.StreamHandler {
    private val main = Handler(Looper.getMainLooper())
    private val listeners = CopyOnWriteArraySet<(PlaySessionState?) -> Unit>()
    private var sink: EventChannel.EventSink? = null

    /** Null when no session runs. */
    @Volatile var state: PlaySessionState? = null
        private set

    /** The floating window (or its full view) is on screen. */
    @Volatile var hudVisible: Boolean = false

    /** Localized texts, pushed by Dart with every start. */
    @Volatile private var strings: Map<String, String> = emptyMap()

    fun s(key: String, fallback: String): String = strings[key] ?: fallback

    fun useStrings(next: Map<String, String>) {
        strings = next
    }

    fun publish(next: PlaySessionState?) {
        state = next
        main.post {
            listeners.forEach { it(next) }
            sink?.success(next?.toMap() ?: mapOf("running" to false))
        }
    }

    fun listen(listener: (PlaySessionState?) -> Unit) {
        listeners += listener
        listener(state)
    }

    fun unlisten(listener: (PlaySessionState?) -> Unit) {
        listeners -= listener
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        sink = events
        events?.success(state?.toMap() ?: mapOf("running" to false))
    }

    override fun onCancel(arguments: Any?) {
        sink = null
    }
}
