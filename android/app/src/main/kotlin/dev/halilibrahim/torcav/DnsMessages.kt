package dev.halilibrahim.torcav

/**
 * Just enough DNS wire format for the stabilizer's forwarder: building a
 * SERVFAIL answer for a query the upstream could not answer.
 *
 * Pure (no Android types) so it is covered by JVM tests.
 */
object DnsMessages {
    private const val HEADER_LEN = 12
    private const val RCODE_SERVFAIL = 2

    /**
     * A SERVFAIL response to [query], echoing its id, opcode, RD bit and
     * first question. Clients treat it as "this resolver failed" and give up
     * (or try their next server) at once, instead of waiting out their own
     * retry timers — a silently dropped query costs Android ~10 s.
     *
     * Null when [query] is too short to carry a header, or is itself a
     * response.
     */
    fun servfail(query: ByteArray): ByteArray? {
        if (query.size < HEADER_LEN) return null
        if (query[2].toInt() and 0x80 != 0) return null // QR set: not a query
        val qdCount = TunPackets.u16(query, 4)
        val questionEnd = if (qdCount >= 1) questionEnd(query) else -1
        val end = if (questionEnd > 0) questionEnd else HEADER_LEN
        val out = query.copyOf(end)
        val opcode = query[2].toInt() and 0x78
        val rd = query[2].toInt() and 0x01
        out[2] = (0x80 or opcode or rd).toByte() // QR, opcode, RD
        out[3] = (0x80 or RCODE_SERVFAIL).toByte() // RA, SERVFAIL
        put16(out, 4, if (questionEnd > 0) 1 else 0)
        put16(out, 6, 0)
        put16(out, 8, 0)
        put16(out, 10, 0)
        return out
    }

    /** Offset just past the first question, or -1 when it is malformed. */
    fun questionEnd(msg: ByteArray): Int {
        var i = HEADER_LEN
        while (true) {
            if (i >= msg.size) return -1
            val len = msg[i].toInt() and 0xFF
            when {
                len == 0 -> {
                    i += 1
                    break
                }
                len and 0xC0 == 0xC0 -> {
                    i += 2
                    break
                }
                len > 63 -> return -1
                else -> i += 1 + len
            }
        }
        i += 4 // QTYPE + QCLASS
        return if (i <= msg.size) i else -1
    }

    private fun put16(b: ByteArray, off: Int, v: Int) {
        b[off] = (v ushr 8).toByte()
        b[off + 1] = v.toByte()
    }
}
