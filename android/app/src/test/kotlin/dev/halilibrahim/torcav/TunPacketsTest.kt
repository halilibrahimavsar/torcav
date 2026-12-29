package dev.halilibrahim.torcav

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Test

/**
 * The stabilizer writes these packets straight back into the kernel; a bad
 * checksum or swapped field means the querying app silently never gets an
 * answer, so every builder is checked field by field.
 */
class TunPacketsTest {

    private val app = byteArrayOf(10, 222.toByte(), 0, 2)
    private val resolver = byteArrayOf(8, 8, 8, 8)

    private fun ipv4(proto: Int, l4: ByteArray): ByteArray {
        val out = ByteArray(20 + l4.size)
        out[0] = 0x45
        out[2] = (out.size ushr 8).toByte()
        out[3] = out.size.toByte()
        out[8] = 64
        out[9] = proto.toByte()
        System.arraycopy(app, 0, out, 12, 4)
        System.arraycopy(resolver, 0, out, 16, 4)
        System.arraycopy(l4, 0, out, 20, l4.size)
        return out
    }

    private fun udp(srcPort: Int, dstPort: Int, payload: ByteArray): ByteArray {
        val l4 = ByteArray(8 + payload.size)
        l4[0] = (srcPort ushr 8).toByte(); l4[1] = srcPort.toByte()
        l4[2] = (dstPort ushr 8).toByte(); l4[3] = dstPort.toByte()
        l4[4] = (l4.size ushr 8).toByte(); l4[5] = l4.size.toByte()
        System.arraycopy(payload, 0, l4, 8, payload.size)
        return ipv4(TunPackets.PROTO_UDP, l4)
    }

    private fun tcp(flags: Int, seq: Long, ack: Long, dataLen: Int = 0): ByteArray {
        val l4 = ByteArray(20 + dataLen)
        l4[0] = 0xC3.toByte(); l4[1] = 0x50 // src 50000
        l4[2] = 0x03; l4[3] = 0x55.toByte() // dst 853
        for (i in 0..3) l4[4 + i] = (seq ushr (24 - 8 * i)).toByte()
        for (i in 0..3) l4[8 + i] = (ack ushr (24 - 8 * i)).toByte()
        l4[12] = 0x50
        l4[13] = flags.toByte()
        return ipv4(TunPackets.PROTO_TCP, l4)
    }

    private fun u32(b: ByteArray, off: Int): Long =
        (TunPackets.u16(b, off).toLong() shl 16) or TunPackets.u16(b, off + 2).toLong()

    /** A packet whose checksum field is included sums to zero when valid. */
    private fun assertIpChecksumValid(pkt: ByteArray) =
        assertEquals(0, TunPackets.checksum(pkt, 0, 20, 0L))

    private fun assertTransportChecksumValid(pkt: ByteArray, proto: Int) {
        val len = pkt.size - 20
        var pseudo = 0L
        for (off in 12 until 20 step 2) pseudo += TunPackets.u16(pkt, off)
        pseudo += proto + len
        assertEquals(0, TunPackets.checksum(pkt, 20, len, pseudo))
    }

    private fun assertAddressesSwapped(reply: ByteArray) {
        assertArrayEquals(resolver, reply.copyOfRange(12, 16))
        assertArrayEquals(app, reply.copyOfRange(16, 20))
    }

    @Test
    fun `classifies DNS, other UDP and TCP`() {
        val dns = udp(40000, 53, byteArrayOf(1, 2, 3))
        assertEquals(TunPackets.Kind.DNS_QUERY, TunPackets.classify(dns, dns.size))
        val quic = udp(40000, 443, byteArrayOf(1))
        assertEquals(TunPackets.Kind.UDP_OTHER, TunPackets.classify(quic, quic.size))
        val syn = tcp(0x02, 1000, 0)
        assertEquals(TunPackets.Kind.TCP, TunPackets.classify(syn, syn.size))
        assertEquals(TunPackets.Kind.OTHER, TunPackets.classify(ByteArray(10), 10))
    }

    @Test
    fun `udp payload honours the UDP length field`() {
        val pkt = udp(40000, 53, byteArrayOf(7, 8, 9))
        val padded = pkt + byteArrayOf(0, 0, 0, 0)
        assertArrayEquals(byteArrayOf(7, 8, 9), TunPackets.udpPayload(padded, padded.size))
    }

    @Test
    fun `udp reply swaps endpoints and carries a valid checksum`() {
        val query = udp(40000, 53, byteArrayOf(0x12, 0x34))
        val answer = ByteArray(3000) { it.toByte() } // larger than the old 2 KB cap
        val reply = TunPackets.udpReply(query, answer)!!

        assertAddressesSwapped(reply)
        assertEquals(53, TunPackets.u16(reply, 20))
        assertEquals(40000, TunPackets.u16(reply, 22))
        assertEquals(8 + answer.size, TunPackets.u16(reply, 24))
        assertEquals(reply.size, TunPackets.u16(reply, 2))
        assertArrayEquals(answer, reply.copyOfRange(28, reply.size))
        assertIpChecksumValid(reply)
        assertTransportChecksumValid(reply, TunPackets.PROTO_UDP)
    }

    @Test
    fun `reset for a SYN acknowledges seq plus one`() {
        val rst = TunPackets.tcpReset(tcp(0x02, 1000, 0), 40)!!

        assertAddressesSwapped(rst)
        assertEquals(853, TunPackets.u16(rst, 20))
        assertEquals(50000, TunPackets.u16(rst, 22))
        assertEquals(0L, u32(rst, 24))
        assertEquals(1001L, u32(rst, 28))
        assertEquals(0x14, rst[33].toInt() and 0xFF) // RST|ACK
        assertIpChecksumValid(rst)
        assertTransportChecksumValid(rst, TunPackets.PROTO_TCP)
    }

    @Test
    fun `reset for an ACK segment uses the peer ack as seq`() {
        val rst = TunPackets.tcpReset(tcp(0x18, 5000, 0xFFFFFFF0L, dataLen = 10), 50)!!

        assertEquals(0xFFFFFFF0L, u32(rst, 24))
        assertEquals(0x04, rst[33].toInt() and 0xFF) // RST only
        assertTransportChecksumValid(rst, TunPackets.PROTO_TCP)
    }

    @Test
    fun `never answers a reset with a reset`() {
        assertNull(TunPackets.tcpReset(tcp(0x04, 1, 0), 40))
    }

    @Test
    fun `icmp port unreachable quotes the original header`() {
        val quic = udp(40000, 443, ByteArray(100))
        val icmp = TunPackets.icmpPortUnreachable(quic, quic.size)

        assertNotNull(icmp)
        assertAddressesSwapped(icmp)
        assertEquals(TunPackets.PROTO_ICMP, icmp[9].toInt())
        assertEquals(3, icmp[20].toInt())
        assertEquals(3, icmp[21].toInt())
        assertArrayEquals(quic.copyOfRange(0, 28), icmp.copyOfRange(28, 56))
        assertIpChecksumValid(icmp)
        assertEquals(0, TunPackets.checksum(icmp, 20, icmp.size - 20, 0L))
    }

    private fun ipv6(next: Int, l4: ByteArray, dstFirst: Int = 0x2a): ByteArray {
        val out = ByteArray(40 + l4.size)
        out[0] = 0x60
        out[4] = (l4.size ushr 8).toByte()
        out[5] = l4.size.toByte()
        out[6] = next.toByte()
        out[7] = 64
        out[8] = 0xfd.toByte()
        out[23] = 2
        out[24] = dstFirst.toByte()
        out[39] = 9
        System.arraycopy(l4, 0, out, 40, l4.size)
        return out
    }

    @Test
    fun `a paused app's IPv6 packet is refused with a valid ICMPv6 error`() {
        val syn = ipv6(TunPackets.PROTO_TCP, ByteArray(1400) { it.toByte() })
        val reply = TunPackets.icmp6Unreachable(syn, syn.size)!!

        assertEquals(1280, reply.size)
        assertArrayEquals(syn.copyOfRange(24, 40), reply.copyOfRange(8, 24))
        assertArrayEquals(syn.copyOfRange(8, 24), reply.copyOfRange(24, 40))
        assertEquals(1, reply[40].toInt())
        assertEquals(4, reply[41].toInt())
        assertArrayEquals(syn.copyOfRange(0, 60), reply.copyOfRange(48, 108))
        val icmpLen = reply.size - 40
        assertEquals(icmpLen, TunPackets.u16(reply, 4))
        var pseudo = icmpLen.toLong() + TunPackets.PROTO_ICMP6
        for (off in 8 until 40 step 2) pseudo += TunPackets.u16(reply, off)
        assertEquals(0, TunPackets.checksum(reply, 40, icmpLen, pseudo))
    }

    @Test
    fun `multicast, IPv4 and ICMPv6 errors get no answer`() {
        val payload = ByteArray(16)
        val multicast = ipv6(TunPackets.PROTO_UDP, payload, dstFirst = 0xff)
        assertNull(TunPackets.icmp6Unreachable(multicast, multicast.size))
        val error = ipv6(TunPackets.PROTO_ICMP6, byteArrayOf(1, 0, 0, 0, 0, 0, 0, 0))
        assertNull(TunPackets.icmp6Unreachable(error, error.size))
        val v4 = ipv4(TunPackets.PROTO_UDP, payload)
        assertNull(TunPackets.icmp6Unreachable(v4, v4.size))
    }
}
