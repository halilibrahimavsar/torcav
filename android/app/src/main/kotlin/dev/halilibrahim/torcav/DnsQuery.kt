package dev.halilibrahim.torcav

import java.net.DatagramPacket
import java.net.DatagramSocket
import java.net.InetAddress
import java.net.InetSocketAddress

/**
 * The one DNS question every native probe asks (stabilizer benchmark, live
 * latency, alert engine, background DNS check).
 *
 * The name is on the privacy list in CLAUDE.md and the in-app privacy
 * policy ("resolved, never connected to"); the probes used to ask for
 * `example.com`, which was on neither. Change [CANARY] only together with
 * both lists.
 */
object DnsQuery {
    const val CANARY = "cloudflare.com"

    /**
     * Names the resolver benchmark alternates between. Both are canaries on
     * the privacy list; asking only `cloudflare.com` favoured Cloudflare's
     * own resolver, which answers it from authority.
     */
    val BENCH_NAMES = listOf(CANARY, "google.com")

    /** A standard recursive A query for [name] with transaction [id]. */
    fun aQuery(name: String = CANARY, id: Int = 0x1234): ByteArray {
        val out = ArrayList<Byte>(32)
        // Header: id, flags = RD, QDCOUNT = 1, AN/NS/AR = 0.
        out += (id shr 8 and 0xFF).toByte()
        out += (id and 0xFF).toByte()
        out += listOf(0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00)
            .map { it.toByte() }
        for (label in name.split('.')) {
            out += label.length.toByte()
            label.forEach { out += it.code.toByte() }
        }
        out += listOf(0x00, 0x00, 0x01, 0x00, 0x01).map { it.toByte() } // root, A, IN
        return out.toByteArray()
    }

    /**
     * Round-trip time (ms) of one query to resolver [ip], or -1 on timeout or
     * failure. [prepare] can `protect()` the socket so it bypasses a VPN.
     */
    fun probe(
        ip: String,
        timeoutMs: Int,
        id: Int = 0x1234,
        name: String = CANARY,
        prepare: (DatagramSocket) -> Unit = {},
    ): Double {
        val socket = DatagramSocket()
        return try {
            prepare(socket)
            socket.soTimeout = timeoutMs
            val payload = aQuery(name = name, id = id)
            val target = InetAddress.getByName(ip)
            val start = System.nanoTime()
            socket.send(DatagramPacket(payload, payload.size, InetSocketAddress(target, 53)))
            val resp = ByteArray(512)
            socket.receive(DatagramPacket(resp, resp.size))
            (System.nanoTime() - start) / 1_000_000.0
        } catch (_: Exception) {
            -1.0
        } finally {
            try {
                socket.close()
            } catch (_: Exception) {
            }
        }
    }
}
