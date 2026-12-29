package dev.halilibrahim.torcav

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertTrue
import org.junit.Test

/**
 * DNS over TCP inside the tunnel. Android retries every truncated UDP answer
 * over TCP; before this bridge the tunnel reset those connections and every
 * answer over 512 bytes (TXT google.com: 1176 B) failed while it ran.
 */
class DnsTcpBridgeTest {

    private val client = byteArrayOf(10, 222.toByte(), 0, 2)
    private val server = byteArrayOf(10, 222.toByte(), 0, 1)
    private val clientPort = 40_000
    private val clientIsn = 1_000L
    private val serverIsn = 5_000L

    private val written = mutableListOf<ByteArray>()
    private var now = 0L

    /** Queries handed to the resolver, with their completion callbacks. */
    private val pending = mutableListOf<Pair<ByteArray, (ByteArray?) -> Unit>>()

    private fun bridge(autoAnswer: ((ByteArray) -> ByteArray?)? = null) = DnsTcpBridge(
        output = { written += it },
        resolve = { query, done ->
            if (autoAnswer != null) done(autoAnswer(query)) else pending += query to done
        },
        clock = { now },
        initialSeq = { serverIsn },
    )

    private fun segment(
        flags: Int,
        seq: Long,
        ack: Long = 0,
        payload: ByteArray = ByteArray(0),
        window: Int = 65_535,
        mss: Int? = null,
    ): ByteArray = TunPackets.tcpPacket(
        src = client,
        dst = server,
        srcPort = clientPort,
        dstPort = 53,
        seq = seq,
        ack = ack,
        flags = flags,
        window = window,
        mss = mss,
        payload = payload,
    )

    private fun DnsTcpBridge.feed(pkt: ByteArray) = onSegment(pkt, pkt.size)

    private fun parsed(pkt: ByteArray) = TunPackets.parseTcp(pkt, pkt.size)!!

    private fun framed(msg: ByteArray): ByteArray =
        byteArrayOf((msg.size ushr 8).toByte(), msg.size.toByte()) + msg

    /** Opens a connection and returns the bridge, with the handshake done. */
    private fun connected(b: DnsTcpBridge, mss: Int? = 1_460): DnsTcpBridge {
        b.feed(segment(TunPackets.TCP_SYN, clientIsn, mss = mss))
        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 1, ack = serverIsn + 1))
        written.clear()
        return b
    }

    /** The byte stream our data segments carry, in sequence order. */
    private fun dataFrom(packets: List<ByteArray>): ByteArray {
        var out = ByteArray(0)
        packets.map { it to parsed(it) }
            .filter { it.second.payloadLength > 0 }
            .sortedBy { it.second.seq }
            .forEach { (pkt, s) -> out += pkt.copyOfRange(s.payloadOffset, s.payloadOffset + s.payloadLength) }
        return out
    }

    @Test
    fun `answers a SYN with a SYN-ACK carrying an MSS`() {
        val b = bridge()
        b.feed(segment(TunPackets.TCP_SYN, clientIsn, mss = 1_460))

        val synAck = parsed(written.single())
        assertTrue(synAck.has(TunPackets.TCP_SYN) && synAck.has(TunPackets.TCP_ACK))
        assertEquals(serverIsn, synAck.seq)
        assertEquals(clientIsn + 1, synAck.ack)
        assertEquals(DnsTcpBridge.OUR_MSS, synAck.mss)
        assertArrayEquals(server, synAck.srcIp)
        assertArrayEquals(client, synAck.dstIp)
        assertEquals(53, synAck.srcPort)
        assertEquals(clientPort, synAck.dstPort)
    }

    @Test
    fun `a whole query is resolved and its answer framed back`() {
        val query = DnsQuery.aQuery(id = 0x4242)
        val answer = ByteArray(1_176) { (it % 251).toByte() } // the TXT google.com size
        val b = connected(bridge { answer })

        b.feed(segment(TunPackets.TCP_ACK or TunPackets.TCP_PSH, clientIsn + 1, serverIsn + 1, framed(query)))

        assertEquals(framed(answer).toList(), dataFrom(written).toList())
        // ACK of the query: everything the client sent.
        val acks = written.map(::parsed)
        assertTrue(acks.all { it.ack == clientIsn + 1 + query.size + 2 })
    }

    @Test
    fun `a query split across segments is reassembled`() {
        val query = DnsQuery.aQuery(id = 7)
        val whole = framed(query)
        var received: ByteArray? = null
        val b = connected(bridge { q -> received = q; ByteArray(40) })

        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 1, serverIsn + 1, whole.copyOfRange(0, 1)))
        assertEquals(null, received)
        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 2, serverIsn + 1, whole.copyOfRange(1, whole.size)))
        assertArrayEquals(query, received)
    }

    @Test
    fun `answers are cut to the client's MSS`() {
        val answer = ByteArray(3_000) { it.toByte() }
        val b = connected(bridge { answer }, mss = 536)
        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 1, serverIsn + 1, framed(DnsQuery.aQuery())))

        val data = written.map(::parsed).filter { it.payloadLength > 0 }
        assertTrue(data.all { it.payloadLength <= 536 })
        assertEquals(3_002, data.sumOf { it.payloadLength })
    }

    @Test
    fun `the client's receive window is respected`() {
        val answer = ByteArray(3_000)
        val b = connected(bridge { answer })
        b.feed(
            segment(
                TunPackets.TCP_ACK, clientIsn + 1, serverIsn + 1,
                framed(DnsQuery.aQuery()), window = 1_000,
            ),
        )
        val first = written.map(::parsed).filter { it.payloadLength > 0 }
        assertEquals(1_000, first.sumOf { it.payloadLength })

        // The client reads it and opens the window again.
        written.clear()
        val queryEnd = clientIsn + 1 + DnsQuery.aQuery().size + 2
        b.feed(segment(TunPackets.TCP_ACK, queryEnd, serverIsn + 1 + 1_000, window = 65_535))
        assertEquals(2_002, written.map(::parsed).sumOf { it.payloadLength })
    }

    @Test
    fun `unacknowledged data is sent again after the timeout`() {
        val b = connected(bridge { ByteArray(100) })
        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 1, serverIsn + 1, framed(DnsQuery.aQuery())))
        val firstData = written.map(::parsed).first { it.payloadLength > 0 }
        written.clear()

        now += DnsTcpBridge.RTO_MS + 1
        assertTrue(b.tick())
        val again = written.map(::parsed).single { it.payloadLength > 0 }
        assertEquals(firstData.seq, again.seq)
        assertEquals(firstData.payloadLength, again.payloadLength)
    }

    @Test
    fun `a clean close finishes the connection`() {
        val query = DnsQuery.aQuery()
        val b = connected(bridge { ByteArray(50) })
        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 1, serverIsn + 1, framed(query)))
        val queryEnd = clientIsn + 1 + query.size + 2
        val answerEnd = serverIsn + 1 + 52
        written.clear()

        // The client acks the answer and closes; we ack its FIN and close too.
        b.feed(segment(TunPackets.TCP_ACK or TunPackets.TCP_FIN, queryEnd, answerEnd))
        val fin = written.map(::parsed).single { it.has(TunPackets.TCP_FIN) }
        assertEquals(answerEnd, fin.seq)
        assertEquals(queryEnd + 1, fin.ack)
        assertEquals(1, b.connectionCount())

        b.feed(segment(TunPackets.TCP_ACK, queryEnd + 1, answerEnd + 1))
        assertEquals(0, b.connectionCount())
    }

    @Test
    fun `we close only after every query has been answered`() {
        val query = DnsQuery.aQuery()
        val b = connected(bridge())
        // Query, then the client half-closes before the answer exists.
        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 1, serverIsn + 1, framed(query)))
        val queryEnd = clientIsn + 1 + query.size + 2
        b.feed(segment(TunPackets.TCP_ACK or TunPackets.TCP_FIN, queryEnd, serverIsn + 1))
        assertTrue(written.none { parsed(it).has(TunPackets.TCP_FIN) })

        pending.single().second(ByteArray(30))
        val sent = written.map(::parsed)
        val data = sent.single { it.payloadLength > 0 }
        val fin = sent.single { it.has(TunPackets.TCP_FIN) }
        assertEquals(data.seq + data.payloadLength, fin.seq)
    }

    @Test
    fun `a failed lookup resets the connection`() {
        val b = connected(bridge { null })
        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 1, serverIsn + 1, framed(DnsQuery.aQuery())))
        assertTrue(written.any { parsed(it).has(TunPackets.TCP_RST) })
        assertEquals(0, b.connectionCount())
    }

    @Test
    fun `a segment for an unknown connection is refused`() {
        val b = bridge()
        b.feed(segment(TunPackets.TCP_ACK, 77, 88))
        val rst = parsed(written.single())
        assertTrue(rst.has(TunPackets.TCP_RST))
    }

    @Test
    fun `an idle connection is dropped`() {
        val b = connected(bridge())
        now += DnsTcpBridge.IDLE_MS + 1
        b.tick()
        assertEquals(0, b.connectionCount())
    }

    @Test
    fun `out-of-order data is not consumed and gets a duplicate ack`() {
        var resolved = 0
        val b = connected(bridge { resolved++; ByteArray(10) })
        val whole = framed(DnsQuery.aQuery())
        // Second half first.
        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 1 + 5, serverIsn + 1, whole.copyOfRange(5, whole.size)))
        assertEquals(0, resolved)
        val dupAck = parsed(written.single())
        assertEquals(clientIsn + 1, dupAck.ack)
    }

    @Test
    fun `segments carry valid checksums`() {
        val b = connected(bridge { ByteArray(300) })
        b.feed(segment(TunPackets.TCP_ACK, clientIsn + 1, serverIsn + 1, framed(DnsQuery.aQuery())))
        for (pkt in written) {
            assertEquals(0, TunPackets.checksum(pkt, 0, 20, 0L))
            val len = pkt.size - 20
            var pseudo = 0L
            for (off in 12 until 20 step 2) pseudo += TunPackets.u16(pkt, off)
            pseudo += TunPackets.PROTO_TCP + len
            assertEquals(0, TunPackets.checksum(pkt, 20, len, pseudo))
        }
        assertNotNull(written.firstOrNull())
    }
}
