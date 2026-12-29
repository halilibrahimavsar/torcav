package dev.halilibrahim.torcav

import android.content.Context
import android.net.ConnectivityManager
import android.net.LinkProperties
import android.net.NetworkCapabilities
import android.os.Build
import java.net.Inet4Address
import java.net.Inet6Address
import java.security.MessageDigest

/**
 * A fingerprint of the local network's addressing, readable without location
 * permission and in the background, where Android hides the Wi-Fi name.
 *
 * It tells "the network the app last saw as home" apart from most others
 * (gateway, DNS, DHCP server, search domain, IPv6 prefix). Two routers left
 * on the same factory addressing, without IPv6, look alike — it narrows, it
 * does not prove.
 */
object NetworkSignature {

    fun current(context: Context): String? {
        val manager = connectivity(context) ?: return null
        return localProperties(manager).firstNotNullOfOrNull { of(it) }
    }

    /**
     * The phone's IPv4 address on Wi-Fi or cable, or null when it is on
     * neither. A Wi-Fi without internet still counts: it is the local network
     * even while Android routes everything else over mobile data.
     */
    fun localIpv4(context: Context): String? {
        val manager = connectivity(context) ?: return null
        return localProperties(manager)
            .flatMap { properties -> properties.linkAddresses.map { it.address } }
            .filterIsInstance<Inet4Address>()
            .firstOrNull { !it.isLoopbackAddress }
            ?.hostAddress
    }

    private fun connectivity(context: Context): ConnectivityManager? =
        context.getSystemService(Context.CONNECTIVITY_SERVICE) as? ConnectivityManager

    // The Wi-Fi or cable underneath, even when a VPN is the default.
    private fun localProperties(manager: ConnectivityManager): List<LinkProperties> {
        @Suppress("DEPRECATION")
        val networks = manager.allNetworks
        return networks
            .filter { network ->
                val caps = manager.getNetworkCapabilities(network) ?: return@filter false
                (caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) ||
                    caps.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET)) &&
                    !caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)
            }
            .mapNotNull { manager.getLinkProperties(it) }
    }

    private fun of(properties: LinkProperties): String? {
        val gateways = properties.routes
            .filter { it.isDefaultRoute }
            .mapNotNull { it.gateway?.takeIf { g -> g is Inet4Address }?.hostAddress }
            .sorted()
        if (gateways.isEmpty()) return null

        val dns = properties.dnsServers.mapNotNull { it.hostAddress }.sorted()
        val dhcp = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            properties.dhcpServerAddress?.hostAddress
        } else {
            null
        }
        val prefixes = properties.linkAddresses
            .map { it.address }
            .filterIsInstance<Inet6Address>()
            .filter { !it.isLinkLocalAddress }
            .map { address -> address.address.take(8).joinToString("") { "%02x".format(it) } }
            .distinct()
            .sorted()

        val raw = listOf(
            gateways.joinToString(","),
            dns.joinToString(","),
            dhcp.orEmpty(),
            properties.domains.orEmpty(),
            prefixes.joinToString(","),
        ).joinToString("|")
        return MessageDigest.getInstance("SHA-256")
            .digest(raw.toByteArray(Charsets.UTF_8))
            .joinToString("") { "%02x".format(it) }
    }
}
