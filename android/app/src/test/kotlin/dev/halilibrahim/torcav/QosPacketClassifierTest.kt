package dev.halilibrahim.torcav

import dev.halilibrahim.torcav.qos.NativeQosRule
import dev.halilibrahim.torcav.qos.PacketClass
import dev.halilibrahim.torcav.qos.QosPacketClassifier
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class QosPacketClassifierTest {

    private val valorantRule = NativeQosRule(
        protocol = "udp",
        portStart = 7000,
        portEnd = 7500,
        isLowLatency = true,
        dscp = 46,
    )

    private val pubgRule = NativeQosRule(
        protocol = "udp",
        portStart = 10000,
        portEnd = 20000,
        isLowLatency = true,
        dscp = 46,
    )

    private val zoomVideoRule = NativeQosRule(
        protocol = "udp",
        portStart = 8801,
        portEnd = 8810,
        isLowLatency = true,
        dscp = 34, // AF41
    )

    private val whatsAppVoipRule = NativeQosRule(
        protocol = "udp",
        portStart = 4244,
        portEnd = 4244,
        isLowLatency = true,
        dscp = 46, // EF
    )

    private val stunNatRule = NativeQosRule(
        protocol = "udp",
        portStart = 3478,
        portEnd = 3481,
        isLowLatency = true,
        dscp = 46, // EF
    )

    private val classifier = QosPacketClassifier(
        listOf(valorantRule, pubgRule, zoomVideoRule, whatsAppVoipRule, stunNatRule),
    )

    private fun makePacket(srcPort: Int, dstPort: Int, proto: Int = 17, payloadSize: Int = 12): ByteArray {
        val totalLength = 20 + 8 + payloadSize
        val buf = ByteArray(totalLength)
        buf[0] = 0x45.toByte() // Version 4, IHL 5
        buf[1] = 0x00.toByte() // TOS
        buf[2] = ((totalLength ushr 8) and 0xFF).toByte()
        buf[3] = (totalLength and 0xFF).toByte()
        buf[9] = proto.toByte() // UDP (17) or other
        buf[12] = 192.toByte(); buf[13] = 168.toByte(); buf[14] = 1.toByte(); buf[15] = 50.toByte()
        buf[16] = 104.toByte(); buf[17] = 28.toByte(); buf[18] = 4.toByte(); buf[19] = 1.toByte()

        // L4 header at offset 20
        buf[20] = ((srcPort ushr 8) and 0xFF).toByte()
        buf[21] = (srcPort and 0xFF).toByte()
        buf[22] = ((dstPort ushr 8) and 0xFF).toByte()
        buf[23] = (dstPort and 0xFF).toByte()
        val udpLen = 8 + payloadSize
        buf[24] = ((udpLen ushr 8) and 0xFF).toByte()
        buf[25] = (udpLen and 0xFF).toByte()
        return buf
    }

    @Test
    fun `classifies port 53 UDP as DNS`() {
        val pkt = makePacket(srcPort = 54321, dstPort = 53)
        val res = classifier.classify(pkt, pkt.size)

        assertEquals(PacketClass.DNS, res.packetClass)
        assertEquals(46, res.dscp)
        assertEquals(53, res.dstPort)
    }

    @Test
    fun `classifies Valorant port in range as GAME_PRIORITY`() {
        val pkt = makePacket(srcPort = 50000, dstPort = 7120)
        val res = classifier.classify(pkt, pkt.size)

        assertEquals(PacketClass.GAME_PRIORITY, res.packetClass)
        assertEquals(46, res.dscp)
        assertEquals(7120, res.dstPort)
    }

    @Test
    fun `classifies PUBG Mobile port in range as GAME_PRIORITY`() {
        val pkt = makePacket(srcPort = 42000, dstPort = 15500)
        val res = classifier.classify(pkt, pkt.size)

        assertEquals(PacketClass.GAME_PRIORITY, res.packetClass)
        assertEquals(46, res.dscp)
        assertEquals(15500, res.dstPort)
    }

    @Test
    fun `classifies Zoom meeting video port with AF41 DSCP 34`() {
        val pkt = makePacket(srcPort = 49152, dstPort = 8805)
        val res = classifier.classify(pkt, pkt.size)

        assertEquals(PacketClass.GAME_PRIORITY, res.packetClass)
        assertEquals(34, res.dscp)
        assertEquals(8805, res.dstPort)
    }

    @Test
    fun `classifies WhatsApp call port with EF DSCP 46`() {
        val pkt = makePacket(srcPort = 51234, dstPort = 4244)
        val res = classifier.classify(pkt, pkt.size)

        assertEquals(PacketClass.GAME_PRIORITY, res.packetClass)
        assertEquals(46, res.dscp)
        assertEquals(4244, res.dstPort)
    }

    @Test
    fun `classifies STUN NAT traversal port with EF DSCP 46`() {
        val pkt = makePacket(srcPort = 55000, dstPort = 3478)
        val res = classifier.classify(pkt, pkt.size)

        assertEquals(PacketClass.GAME_PRIORITY, res.packetClass)
        assertEquals(46, res.dscp)
        assertEquals(3478, res.dstPort)
    }

    @Test
    fun `classifies non-matching UDP port as BULK`() {
        val pkt = makePacket(srcPort = 50000, dstPort = 8080)
        val res = classifier.classify(pkt, pkt.size)

        assertEquals(PacketClass.BULK, res.packetClass)
        assertEquals(0, res.dscp)
    }

    @Test
    fun `classifies non-UDP protocol as BULK or UNSUPPORTED`() {
        // TCP protocol (6)
        val pkt = makePacket(srcPort = 50000, dstPort = 7120, proto = 6, payloadSize = 24)
        val res = classifier.classify(pkt, pkt.size)

        // Valorant rule is UDP only, so TCP must not match game rule
        assertEquals(PacketClass.BULK, res.packetClass)
    }

    @Test
    fun `returns UNSUPPORTED for truncated packet`() {
        val truncated = ByteArray(10)
        val res = classifier.classify(truncated, truncated.size)

        assertEquals(PacketClass.UNSUPPORTED, res.packetClass)
    }

    @Test
    fun `returns UNSUPPORTED for non-IPv4 version`() {
        val pkt = makePacket(srcPort = 50000, dstPort = 53)
        pkt[0] = 0x60.toByte() // IPv6 header start
        val res = classifier.classify(pkt, pkt.size)

        assertEquals(PacketClass.UNSUPPORTED, res.packetClass)
    }
}
