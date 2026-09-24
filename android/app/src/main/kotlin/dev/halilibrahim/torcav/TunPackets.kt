package dev.halilibrahim.torcav

/**
 * Pure IPv4 packet parsing/building for the stabilizer TUN.
 *
 * Kept free of Android types so it runs under plain JVM unit tests. Every
 * builder emits a fresh 20-byte IPv4 header (no options) with the source
 * and destination swapped relative to the packet being answered.
 */
object TunPackets {
    const val PROTO_ICMP = 1
    const val PROTO_TCP = 6
    const val PROTO_UDP = 17

    private const val IP_HEADER_LEN = 20
    private const val TCP_FLAG_FIN = 0x01
    private const val TCP_FLAG_SYN = 0x02
    private const val TCP_FLAG_RST = 0x04
    private const val TCP_FLAG_ACK = 0x10

    /** What the interceptor should do with a packet read off the TUN. */
    enum class Kind { DNS_QUERY, TCP, UDP_OTHER, OTHER }

    fun ihl(buf: ByteArray): Int = (buf[0].toInt() and 0x0F) * 4

    fun classify(buf: ByteArray, len: Int): Kind {
        if (len < IP_HEADER_LEN) return Kind.OTHER
        if ((buf[0].toInt() ushr 4) and 0x0F != 4) return Kind.OTHER
        val ihl = ihl(buf)
        if (ihl < IP_HEADER_LEN || len < ihl) return Kind.OTHER
        return when (buf[9].toInt() and 0xFF) {
            PROTO_UDP -> {
                if (len < ihl + 8) return Kind.OTHER
                if (u16(buf, ihl + 2) == 53) Kind.DNS_QUERY else Kind.UDP_OTHER
            }
            PROTO_TCP -> if (len < ihl + 20) Kind.OTHER else Kind.TCP
            else -> Kind.OTHER
        }
    }

    /** UDP payload of an IPv4/UDP packet, bounded by the UDP length field. */
    fun udpPayload(buf: ByteArray, len: Int): ByteArray? {
        val ihl = ihl(buf)
        val start = ihl + 8
        if (start > len) return null
        val udpLen = u16(buf, ihl + 4)
        val end = if (udpLen >= 8) minOf(len, ihl + udpLen) else len
        if (end <= start) return null
        return buf.copyOfRange(start, end)
    }

    /**
     * Answers a UDP query: swaps addresses and ports of [query] and carries
     * [payload]. Both IPv4 and UDP checksums are computed.
     */
    fun udpReply(query: ByteArray, payload: ByteArray): ByteArray? {
        val ihl = ihl(query)
        val udpLen = 8 + payload.size
        val total = IP_HEADER_LEN + udpLen
        if (total > 0xFFFF) return null
        val out = ByteArray(total)
        writeIpHeader(out, total, PROTO_UDP, query)
        val u = IP_HEADER_LEN
        put16(out, u, u16(query, ihl + 2))
        put16(out, u + 2, u16(query, ihl))
        put16(out, u + 4, udpLen)
        System.arraycopy(payload, 0, out, u + 8, payload.size)
        val sum = transportChecksum(out, PROTO_UDP, udpLen)
        // RFC 768: a computed zero is sent as all ones.
        put16(out, u + 6, if (sum == 0) 0xFFFF else sum)
        return out
    }

    /**
     * RFC 793 reset for a TCP segment we cannot forward. Makes connections
     * to intercepted resolvers (DoT :853, DoH :443) fail instantly, so
     * clients fall back to plain DNS instead of hanging until timeout.
     * Returns null for an incoming RST, which must never be answered.
     */
    fun tcpReset(seg: ByteArray, len: Int): ByteArray? {
        val ihl = ihl(seg)
        val flags = seg[ihl + 13].toInt() and 0xFF
        if (flags and TCP_FLAG_RST != 0) return null
        val dataOffset = ((seg[ihl + 12].toInt() ushr 4) and 0x0F) * 4
        val totalLen = minOf(len, u16(seg, 2))
        var segLen = (totalLen - ihl - dataOffset).coerceAtLeast(0).toLong()
        if (flags and TCP_FLAG_SYN != 0) segLen++
        if (flags and TCP_FLAG_FIN != 0) segLen++

        val out = ByteArray(IP_HEADER_LEN + 20)
        writeIpHeader(out, out.size, PROTO_TCP, seg)
        val t = IP_HEADER_LEN
        put16(out, t, u16(seg, ihl + 2))
        put16(out, t + 2, u16(seg, ihl))
        if (flags and TCP_FLAG_ACK != 0) {
            put32(out, t + 4, u32(seg, ihl + 8))
            out[t + 13] = TCP_FLAG_RST.toByte()
        } else {
            put32(out, t + 8, (u32(seg, ihl + 4) + segLen) and 0xFFFFFFFFL)
            out[t + 13] = (TCP_FLAG_RST or TCP_FLAG_ACK).toByte()
        }
        out[t + 12] = (5 shl 4).toByte()
        put16(out, t + 16, transportChecksum(out, PROTO_TCP, 20))
        return out
    }

    /**
     * ICMP port-unreachable for a UDP datagram we cannot forward (e.g. QUIC
     * to 1.1.1.1:443), so the sender learns immediately instead of timing
     * out. Quotes the original IP header plus 8 bytes, per RFC 792.
     */
    fun icmpPortUnreachable(dgram: ByteArray, len: Int): ByteArray {
        val quoted = minOf(len, ihl(dgram) + 8)
        val icmpLen = 8 + quoted
        val out = ByteArray(IP_HEADER_LEN + icmpLen)
        writeIpHeader(out, out.size, PROTO_ICMP, dgram)
        val i = IP_HEADER_LEN
        out[i] = 3
        out[i + 1] = 3
        System.arraycopy(dgram, 0, out, i + 8, quoted)
        put16(out, i + 2, checksum(out, i, icmpLen, 0L))
        return out
    }

    // ── Header plumbing ─────────────────────────────────────────────────

    private fun writeIpHeader(out: ByteArray, total: Int, proto: Int, original: ByteArray) {
        out[0] = 0x45
        put16(out, 2, total)
        out[6] = 0x40 // Don't Fragment
        out[8] = 64
        out[9] = proto.toByte()
        System.arraycopy(original, 16, out, 12, 4)
        System.arraycopy(original, 12, out, 16, 4)
        put16(out, 10, checksum(out, 0, IP_HEADER_LEN, 0L))
    }

    private fun transportChecksum(pkt: ByteArray, proto: Int, length: Int): Int {
        var pseudo = 0L
        for (off in 12 until 20 step 2) pseudo += u16(pkt, off)
        pseudo += proto
        pseudo += length
        return checksum(pkt, IP_HEADER_LEN, length, pseudo)
    }

    /** One's-complement Internet checksum over [length] bytes plus [seed]. */
    fun checksum(data: ByteArray, offset: Int, length: Int, seed: Long): Int {
        var sum = seed
        var i = offset
        val end = offset + length
        while (i + 1 < end) {
            sum += u16(data, i)
            i += 2
        }
        if (i < end) sum += (data[i].toInt() and 0xFF) shl 8
        while (sum ushr 16 != 0L) sum = (sum and 0xFFFF) + (sum ushr 16)
        return sum.inv().toInt() and 0xFFFF
    }

    fun u16(b: ByteArray, off: Int): Int =
        ((b[off].toInt() and 0xFF) shl 8) or (b[off + 1].toInt() and 0xFF)

    private fun u32(b: ByteArray, off: Int): Long =
        (u16(b, off).toLong() shl 16) or u16(b, off + 2).toLong()

    private fun put16(b: ByteArray, off: Int, v: Int) {
        b[off] = (v ushr 8).toByte()
        b[off + 1] = v.toByte()
    }

    private fun put32(b: ByteArray, off: Int, v: Long) {
        put16(b, off, (v ushr 16).toInt() and 0xFFFF)
        put16(b, off + 2, v.toInt() and 0xFFFF)
    }
}
