package dev.halilibrahim.torcav

import android.content.Context
import android.net.wifi.WifiManager
import android.os.Build
import android.util.Log

/**
 * Keeps the Wi-Fi radio from dozing between packets.
 *
 * Android honours the low-latency lock only while the holder has something
 * on screen and the screen is on; a foreground service is not enough. Until
 * Android 13 the older high-performance lock also works from behind; from
 * 14 the system turns that one into the low-latency lock too. That is why a
 * session shows the floating ping window ([PingHudActivity]).
 */
class LowLatencyWifi(context: Context) {
    companion object {
        private const val TAG = "TorcavLowLatency"

        /** Before Android 14 the lock holds without a visible window. */
        val worksFromBehind: Boolean
            get() = Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE
    }

    private val wifi =
        context.applicationContext.getSystemService(Context.WIFI_SERVICE) as? WifiManager
    private var locks: List<WifiManager.WifiLock> = emptyList()

    @Synchronized
    fun acquire() {
        if (locks.isNotEmpty() || wifi == null) return
        @Suppress("DEPRECATION")
        val modes = buildList {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                add(WifiManager.WIFI_MODE_FULL_LOW_LATENCY)
            }
            if (worksFromBehind) add(WifiManager.WIFI_MODE_FULL_HIGH_PERF)
        }
        locks = modes.mapNotNull { mode ->
            try {
                wifi.createWifiLock(mode, "torcav:session").apply {
                    setReferenceCounted(false)
                    acquire()
                }
            } catch (e: Exception) {
                Log.w(TAG, "Wi-Fi lock $mode refused", e)
                null
            }
        }
    }

    @Synchronized
    fun release() {
        locks.forEach { try { it.release() } catch (_: Exception) {} }
        locks = emptyList()
    }
}
