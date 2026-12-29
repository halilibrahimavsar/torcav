package dev.halilibrahim.torcav

import android.content.Context
import android.net.ConnectivityManager
import android.net.LinkProperties
import android.net.Network
import android.net.NetworkCapabilities
import android.os.Build
import java.net.Inet4Address
import java.net.InetAddress

/**
 * What the stabilizer needs to know about the device's networks before and
 * while it runs. Torcav is excluded from its own tunnel, so its default
 * network is the real one (Wi-Fi / mobile) even while the tunnel is up.
 */
object StabilizerNetworkState {

    /**
     * Hostname of Private DNS in strict mode ("dns.google"), or null when it
     * is off or automatic.
     *
     * Strict Private DNS and this split tunnel cannot work together: Android
     * validates the hostname on the VPN network, fails, and every app's
     * lookups die with "No address" while the tunnel looks healthy (see the
     * 2026-12 test report, K1). The user already chose an encrypted
     * resolver, so the stabilizer's DNS role is moot anyway.
     */
    fun strictPrivateDnsName(context: Context): String? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P) return null
        val cm = context.getSystemService(ConnectivityManager::class.java) ?: return null
        cm.activeNetwork?.let { n ->
            cm.getLinkProperties(n)?.let { lp -> privateDnsName(lp)?.let { return it } }
        }
        @Suppress("DEPRECATION")
        for (n in cm.allNetworks) {
            val lp = cm.getLinkProperties(n) ?: continue
            privateDnsName(lp)?.let { return it }
        }
        return null
    }

    /**
     * Whether Android is encrypting the current network's lookups (Private
     * DNS, strict or automatic); null when that cannot be told.
     */
    fun privateDnsActive(context: Context): Boolean? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P) return null
        val cm = context.getSystemService(ConnectivityManager::class.java) ?: return null
        val network = cm.activeNetwork ?: return null
        if (isVpn(cm, network)) return null
        return cm.getLinkProperties(network)?.isPrivateDnsActive
    }

    fun privateDnsName(lp: LinkProperties): String? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P) return null
        return lp.privateDnsServerName?.takeIf { it.isNotBlank() }
    }

    /**
     * Whether a VPN other than ours is up. Android runs one VPN at a time:
     * starting the stabilizer silently disconnects it — no system dialog
     * when Torcav was approved before (K2).
     */
    fun otherVpnActive(context: Context): Boolean {
        if (PingStabilizerVpnService.isRunning()) return false
        val cm = context.getSystemService(ConnectivityManager::class.java) ?: return false
        @Suppress("DEPRECATION")
        return (cm.allNetworks.toList() + cm.activeNetwork).any { isVpn(cm, it) && !isOurs(cm, it) }
    }

    /**
     * Our own tunnels are told by their address: a tunnel's network shows up
     * before, and lingers after, the service that owns it.
     */
    private fun isOurs(cm: ConnectivityManager, network: Network?): Boolean {
        val addresses = network?.let(cm::getLinkProperties)?.linkAddresses ?: return false
        return addresses.any { it.address in ownAddresses }
    }

    private val ownAddresses by lazy {
        listOf(PingStabilizerVpnService.TUN_ADDRESS, PlaySessionService.TUN_ADDRESS)
            .map(InetAddress::getByName)
    }

    /**
     * DNS servers of the network Torcav itself uses — the ISP's resolver
     * or the modem's, the reference the public resolvers are compared with.
     * IPv4 first, at most two.
     */
    fun systemDnsServers(context: Context): List<String> {
        val cm = context.getSystemService(ConnectivityManager::class.java) ?: return emptyList()
        val network = cm.activeNetwork ?: return emptyList()
        if (isVpn(cm, network)) return emptyList() // another VPN's resolver says nothing about the line
        val servers = cm.getLinkProperties(network)?.dnsServers ?: return emptyList()
        return servers
            .sortedBy { if (it is Inet4Address) 0 else 1 }
            .mapNotNull { it.hostAddress?.substringBefore('%') }
            .distinct()
            .take(2)
    }

    private fun isVpn(cm: ConnectivityManager, network: Network?): Boolean {
        network ?: return false
        return cm.getNetworkCapabilities(network)
            ?.hasTransport(NetworkCapabilities.TRANSPORT_VPN) == true
    }
}
