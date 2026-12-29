package dev.halilibrahim.torcav

import java.io.ByteArrayOutputStream

/**
 * A minimal TCP responder for DNS over TCP (port 53) on the stabilizer TUN.
 *
 * Android's resolver sends no EDNS, so any answer over 512 bytes (TXT, SRV,
 * HTTPS records, long CNAME chains, many AAAA) comes back truncated and the
 * resolver retries over TCP. The tunnel used to answer that with a reset,
 * so those lookups failed outright. This class terminates the client's TCP
 * connection inside the tunnel, hands each length-prefixed query to
 * [resolve] (the service sends it upstream over a protected TCP socket) and
 * writes the answer back as TCP segments.
 *
 * It implements only what a DNS exchange needs: the handshake, in-order
 * data, cumulative ACKs, the peer's receive window, retransmission of our
 * unacknowledged bytes, and an orderly close. Out-of-order client data is
 * dropped and re-ACKed (the client retransmits); no window scaling, SACK or
 * timestamps are offered, so the peer uses none.
 *
 * Pure apart from the callbacks — no Android types — so it is covered by JVM
 * tests. Thread-safe: the TUN reader, resolver workers and the retransmit
 * timer all call in.
 */
class DnsTcpBridge(
    /** Writes one IPv4 packet into the TUN. */
    private val output: (ByteArray) -> Unit,
    /**
     * Answers one DNS query, asynchronously. `done(null)` resets the
     * connection.
     */
    private val resolve: (query: ByteArray, done: (ByteArray?) -> Unit) -> Unit,
    private val clock: () -> Long = System::currentTimeMillis,
    private val initialSeq: () -> Long = { kotlin.random.Random.nextLong(0, 1L shl 32) },
) {
    companion object {
        const val WINDOW = 65_535
        const val OUR_MSS = 1_400
        const val DEFAULT_MSS = 536
        const val RTO_MS = 400L
        const val MAX_RETRIES = 4
        const val IDLE_MS = 20_000L
        const val MAX_CONNECTIONS = 64

        /** Client bytes buffered per connection before we give up on it. */
        const val MAX_BUFFERED_QUERY = 4_096

        private const val MASK = 0xFFFFFFFFL

        /** Signed distance a − b in 32-bit sequence space. */
        fun seqDiff(a: Long, b: Long): Int = (a - b).toInt()
    }

    private data class Key(val clientIp: Int, val clientPort: Int, val serverIp: Int, val serverPort: Int)

    private class Conn(
        val key: Key,
        val clientIp: ByteArray,
        val serverIp: ByteArray,
        val clientPort: Int,
        val serverPort: Int,
        /** Client's initial sequence number, to recognise a retransmitted SYN. */
        val irs: Long,
        val iss: Long,
        val mss: Int,
        now: Long,
    ) {
        var rcvNxt = (irs + 1) and MASK
        var synAcked = false

        /** Sequence number of pending[0]: the oldest unacknowledged data byte. */
        var sndUna = (iss + 1) and MASK

        /** Our bytes from [sndUna] on: sent-but-unacked, then unsent. */
        var pending = ByteArray(0)
        var sent = 0
        var peerWindow = WINDOW
        val inbox = ByteArrayOutputStream()

        var awaiting = 0
        var peerFin = false
        var finQueued = false
        var finSent = false
        var finAcked = false

        var lastSendMs = now
        var lastActivityMs = now
        var retries = 0
    }

    private val conns = LinkedHashMap<Key, Conn>()

    @Synchronized
    fun connectionCount(): Int = conns.size

    /** Feeds one TCP segment read off the TUN. */
    @Synchronized
    fun onSegment(packet: ByteArray, len: Int) {
        val now = clock()
        val s = TunPackets.parseTcp(packet, len) ?: return
        val key = Key(ip(s.srcIp), s.srcPort, ip(s.dstIp), s.dstPort)

        if (s.has(TunPackets.TCP_RST)) {
            conns.remove(key)
            return
        }

        var c = conns[key]
        if (s.has(TunPackets.TCP_SYN) && !s.has(TunPackets.TCP_ACK)) {
            if (c == null || c.irs != s.seq) {
                if (c == null && conns.size >= MAX_CONNECTIONS) {
                    conns.values.firstOrNull()?.let { reset(it) }
                }
                c = Conn(
                    key = key,
                    clientIp = s.srcIp,
                    serverIp = s.dstIp,
                    clientPort = s.srcPort,
                    serverPort = s.dstPort,
                    irs = s.seq,
                    iss = initialSeq() and MASK,
                    mss = (s.mss ?: DEFAULT_MSS).coerceIn(64, OUR_MSS),
                    now = now,
                )
                conns[key] = c
            }
            c.peerWindow = s.window
            c.lastActivityMs = now
            sendSynAck(c, now)
            return
        }

        if (c == null) {
            // Not ours (or long gone): refuse, as for any unknown segment.
            TunPackets.tcpReset(packet, len)?.let(output)
            return
        }
        c.lastActivityMs = now
        c.peerWindow = s.window

        if (s.has(TunPackets.TCP_ACK)) onAck(c, s.ack)
        if (!c.synAcked) return // a data segment before the handshake completed

        var needAck = false
        if (s.payloadLength > 0) {
            needAck = true
            if (s.seq == c.rcvNxt) {
                if (c.inbox.size() + s.payloadLength > MAX_BUFFERED_QUERY) {
                    reset(c)
                    return
                }
                c.inbox.write(packet, s.payloadOffset, s.payloadLength)
                c.rcvNxt = (c.rcvNxt + s.payloadLength) and MASK
                drainQueries(c)
                if (conns[key] !== c) return // a lookup failed and reset it
            }
            // Otherwise a retransmission or out-of-order data: the ACK below
            // tells the client where we are.
        }
        if (s.has(TunPackets.TCP_FIN)) {
            needAck = true
            val finSeq = (s.seq + s.payloadLength) and MASK
            if (!c.peerFin && finSeq == c.rcvNxt) {
                c.peerFin = true
                c.rcvNxt = (c.rcvNxt + 1) and MASK
            }
        }
        if (needAck) sendAck(c)
        afterProgress(c, now)
    }

    /**
     * Retransmits unacknowledged data and drops idle connections. Returns
     * whether connections remain (the caller keeps ticking while true).
     */
    @Synchronized
    fun tick(): Boolean {
        val now = clock()
        for (c in conns.values.toList()) {
            if (now - c.lastActivityMs > IDLE_MS) {
                reset(c)
                continue
            }
            val outstanding = !c.synAcked || c.sent > 0 || (c.finSent && !c.finAcked)
            if (!outstanding || now - c.lastSendMs < RTO_MS) continue
            if (++c.retries > MAX_RETRIES) {
                reset(c)
                continue
            }
            if (!c.synAcked) {
                sendSynAck(c, now)
            } else {
                // Go back to the oldest unacked byte and send again.
                c.sent = 0
                c.finSent = false
                flush(c, now)
            }
        }
        return conns.isNotEmpty()
    }

    private fun onAck(c: Conn, ack: Long) {
        if (!c.synAcked) {
            if (ack != (c.iss + 1) and MASK) return
            c.synAcked = true
            c.retries = 0
            return
        }
        val acked = seqDiff(ack, c.sndUna)
        if (acked <= 0) return
        val dataAcked = minOf(acked, c.sent)
        if (dataAcked > 0) {
            c.pending = c.pending.copyOfRange(dataAcked, c.pending.size)
            c.sent -= dataAcked
            c.sndUna = (c.sndUna + dataAcked) and MASK
            c.retries = 0
        }
        if (c.finSent && acked > dataAcked && c.pending.isEmpty()) c.finAcked = true
    }

    private fun drainQueries(c: Conn) {
        while (true) {
            val buf = c.inbox.toByteArray()
            if (buf.size < 2) return
            val msgLen = TunPackets.u16(buf, 0)
            if (buf.size < 2 + msgLen) return
            val query = buf.copyOfRange(2, 2 + msgLen)
            c.inbox.reset()
            c.inbox.write(buf, 2 + msgLen, buf.size - 2 - msgLen)
            c.awaiting++
            val conn = c
            resolve(query) { answer -> onAnswer(conn, answer) }
        }
    }

    @Synchronized
    private fun onAnswer(c: Conn, answer: ByteArray?) {
        if (conns[c.key] !== c) return // closed meanwhile, or the tuple was reused
        c.awaiting--
        if (answer == null || answer.size > 0xFFFF) {
            reset(c)
            return
        }
        val framed = ByteArray(2 + answer.size)
        framed[0] = (answer.size ushr 8).toByte()
        framed[1] = answer.size.toByte()
        System.arraycopy(answer, 0, framed, 2, answer.size)
        c.pending += framed
        afterProgress(c, clock())
    }

    private fun afterProgress(c: Conn, now: Long) {
        // Close our side once the client has closed its side and every
        // query it sent has been answered.
        if (c.peerFin && c.awaiting == 0) c.finQueued = true
        flush(c, now)
        if (c.peerFin && c.finAcked) conns.remove(c.key)
    }

    private fun flush(c: Conn, now: Long) {
        if (!c.synAcked) return
        while (c.sent < c.pending.size) {
            val windowLeft = c.peerWindow - c.sent
            if (windowLeft <= 0) break
            val n = minOf(c.mss, c.pending.size - c.sent, windowLeft)
            output(
                TunPackets.tcpPacket(
                    src = c.serverIp,
                    dst = c.clientIp,
                    srcPort = c.serverPort,
                    dstPort = c.clientPort,
                    seq = (c.sndUna + c.sent) and MASK,
                    ack = c.rcvNxt,
                    flags = TunPackets.TCP_ACK or TunPackets.TCP_PSH,
                    window = WINDOW,
                    payload = c.pending,
                    payloadOffset = c.sent,
                    payloadLength = n,
                ),
            )
            c.sent += n
            c.lastSendMs = now
        }
        if (c.finQueued && !c.finSent && c.sent == c.pending.size) {
            output(segment(c, TunPackets.TCP_FIN or TunPackets.TCP_ACK, (c.sndUna + c.sent) and MASK))
            c.finSent = true
            c.lastSendMs = now
        }
    }

    private fun sendSynAck(c: Conn, now: Long) {
        output(
            TunPackets.tcpPacket(
                src = c.serverIp,
                dst = c.clientIp,
                srcPort = c.serverPort,
                dstPort = c.clientPort,
                seq = c.iss,
                ack = c.rcvNxt,
                flags = TunPackets.TCP_SYN or TunPackets.TCP_ACK,
                window = WINDOW,
                mss = OUR_MSS,
            ),
        )
        c.lastSendMs = now
    }

    private fun sendAck(c: Conn) {
        output(segment(c, TunPackets.TCP_ACK, (c.sndUna + c.sent) and MASK))
    }

    private fun reset(c: Conn) {
        output(segment(c, TunPackets.TCP_RST or TunPackets.TCP_ACK, (c.sndUna + c.sent) and MASK))
        conns.remove(c.key)
    }

    private fun segment(c: Conn, flags: Int, seq: Long): ByteArray =
        TunPackets.tcpPacket(
            src = c.serverIp,
            dst = c.clientIp,
            srcPort = c.serverPort,
            dstPort = c.clientPort,
            seq = seq,
            ack = c.rcvNxt,
            flags = flags,
            window = WINDOW,
        )

    private fun ip(b: ByteArray): Int =
        ((b[0].toInt() and 0xFF) shl 24) or ((b[1].toInt() and 0xFF) shl 16) or
            ((b[2].toInt() and 0xFF) shl 8) or (b[3].toInt() and 0xFF)
}
