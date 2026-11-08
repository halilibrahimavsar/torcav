package dev.halilibrahim.torcav

import android.content.Context
import android.net.ConnectivityManager
import android.net.NetworkCapabilities

/**
 * The default network's kind and health as the OS sees it.
 *
 * Needs only ACCESS_NETWORK_STATE: no SSID, BSSID or location is involved,
 * so it works from a background worker without location access — the
 * foundation of the location-free background checks.
 */
data class LinkSnapshot(
    /** "wifi", "cellular", "ethernet", "other" or "none". */
    val transport: String,
    /** The OS reached the internet through this network. */
    val validated: Boolean,
    /** The network wants a sign-in page before it lets traffic through. */
    val captivePortal: Boolean,
)

object NetworkLink {
    val NONE = LinkSnapshot(transport = "none", validated = false, captivePortal = false)

    fun current(context: Context): LinkSnapshot {
        val cm = context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        return try {
            val network = cm.activeNetwork ?: return NONE
            val caps = cm.getNetworkCapabilities(network) ?: return NONE
            of(caps)
        } catch (_: Exception) {
            NONE
        }
    }

    /**
     * True when any Wi-Fi network is up — not only the default one: a Wi-Fi
     * without internet may lose the default route to mobile data while the
     * phone stays associated.
     */
    @Suppress("DEPRECATION")
    fun hasWifiNetwork(context: Context): Boolean {
        val cm = context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        return try {
            cm.allNetworks.any { network ->
                cm.getNetworkCapabilities(network)
                    ?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true
            }
        } catch (_: Exception) {
            false
        }
    }

    fun of(caps: NetworkCapabilities): LinkSnapshot = LinkSnapshot(
        // A VPN (the stabilizer included) reports its underlying transports
        // next to TRANSPORT_VPN, so the physical link still shows through.
        transport = classify(
            wifi = caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI),
            ethernet = caps.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET),
            cellular = caps.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR),
        ),
        validated = caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED),
        captivePortal = caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_CAPTIVE_PORTAL),
    )

    /** Pure so it runs under plain JVM tests. Wi-Fi wins over the rest. */
    fun classify(wifi: Boolean, ethernet: Boolean, cellular: Boolean): String = when {
        wifi -> "wifi"
        ethernet -> "ethernet"
        cellular -> "cellular"
        else -> "other"
    }

    fun toMap(link: LinkSnapshot): Map<String, Any?> = mapOf(
        "transport" to link.transport,
        "validated" to link.validated,
        "captivePortal" to link.captivePortal,
    )
}
