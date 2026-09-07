package dev.halilibrahim.torcav.qos

/**
 * Data specification of a QoS rule passed from Dart.
 */
data class NativeQosRule(
    val protocol: String, // "udp", "tcp", "any"
    val portStart: Int,
    val portEnd: Int,
    val isLowLatency: Boolean,
    val dscp: Int = 46, // 46 = Expedited Forwarding (EF)
) {
    fun matches(protoNum: Int, port: Int): Boolean {
        val protoMatch = when (protocol.lowercase()) {
            "any" -> true
            "udp" -> protoNum == 17
            "tcp" -> protoNum == 6
            else -> false
        }
        if (!protoMatch) return false
        return port in portStart..portEnd
    }
}

enum class PacketClass {
    DNS,           // UDP port 53
    GAME_PRIORITY, // Matches low-latency game rules
    BULK,          // Best-effort non-priority traffic
    UNSUPPORTED,   // Non-IPv4 or truncated packet
}

data class ParsedPacket(
    val packetClass: PacketClass,
    val protocol: Int,
    val srcPort: Int,
    val dstPort: Int,
    val dscp: Int,
    val totalLength: Int,
    val payloadOffset: Int,
    val payloadLength: Int,
)

/**
 * Lightweight, zero-allocation packet parser and classifier for Phase 1.5.
 *
 * Inspects IPv4 headers and Layer 4 ports against active QoS rules to assign
 * packets to either the low-latency priority queue or the bulk queue.
 */
class QosPacketClassifier(
    private var rules: List<NativeQosRule> = emptyList(),
) {

    companion object {
        const val PROTOCOL_ICMP = 1
        const val PROTOCOL_TCP = 6
        const val PROTOCOL_UDP = 17
        const val DSCP_EXPEDITED_FORWARDING = 46 // 0x2E -> TOS 0xB8 (VoIP & Game Priority)
        const val DSCP_ASSURED_FORWARDING_41 = 34 // 0x22 -> TOS 0x88 (Interactive Video / WebRTC)
    }

    fun updateRules(newRules: List<NativeQosRule>) {
        rules = newRules
    }

    /**
     * Parses and classifies an IPv4 raw packet buffer.
     *
     * Returns [ParsedPacket] containing classification and header details,
     * or a fallback with [PacketClass.UNSUPPORTED] if truncated or non-IPv4.
     */
    fun classify(buf: ByteArray, len: Int): ParsedPacket {
        if (len < 20) {
            return unsupported(len)
        }

        val version = (buf[0].toInt() ushr 4) and 0x0F
        if (version != 4) {
            return unsupported(len)
        }

        val ihl = (buf[0].toInt() and 0x0F) * 4
        if (len < ihl || ihl < 20) {
            return unsupported(len)
        }

        val totalLength = ((buf[2].toInt() and 0xFF) shl 8) or (buf[3].toInt() and 0xFF)
        val protocol = buf[9].toInt() and 0xFF

        // Extract ports for UDP and TCP
        val (srcPort, dstPort, payloadOffset, payloadLength) = when (protocol) {
            PROTOCOL_UDP -> {
                if (len < ihl + 8) return unsupported(len)
                val src = ((buf[ihl].toInt() and 0xFF) shl 8) or (buf[ihl + 1].toInt() and 0xFF)
                val dst = ((buf[ihl + 2].toInt() and 0xFF) shl 8) or (buf[ihl + 3].toInt() and 0xFF)
                val offset = ihl + 8
                val pLen = maxOf(0, len - offset)
                Quad(src, dst, offset, pLen)
            }
            PROTOCOL_TCP -> {
                if (len < ihl + 20) return unsupported(len)
                val src = ((buf[ihl].toInt() and 0xFF) shl 8) or (buf[ihl + 1].toInt() and 0xFF)
                val dst = ((buf[ihl + 2].toInt() and 0xFF) shl 8) or (buf[ihl + 3].toInt() and 0xFF)
                val dataOffset = ((buf[ihl + 12].toInt() ushr 4) and 0x0F) * 4
                val offset = ihl + dataOffset
                val pLen = maxOf(0, len - offset)
                Quad(src, dst, offset, pLen)
            }
            else -> {
                Quad(0, 0, ihl, maxOf(0, len - ihl))
            }
        }

        // 1. DNS classification (UDP port 53)
        if (protocol == PROTOCOL_UDP && (dstPort == 53 || srcPort == 53)) {
            return ParsedPacket(
                packetClass = PacketClass.DNS,
                protocol = protocol,
                srcPort = srcPort,
                dstPort = dstPort,
                dscp = DSCP_EXPEDITED_FORWARDING,
                totalLength = minOf(totalLength, len),
                payloadOffset = payloadOffset,
                payloadLength = payloadLength,
            )
        }

        // 2. QoS game rule matching (checks destination port, then source port)
        for (rule in rules) {
            if (rule.matches(protocol, dstPort) || rule.matches(protocol, srcPort)) {
                val classification = if (rule.isLowLatency) {
                    PacketClass.GAME_PRIORITY
                } else {
                    PacketClass.BULK
                }
                return ParsedPacket(
                    packetClass = classification,
                    protocol = protocol,
                    srcPort = srcPort,
                    dstPort = dstPort,
                    dscp = rule.dscp,
                    totalLength = minOf(totalLength, len),
                    payloadOffset = payloadOffset,
                    payloadLength = payloadLength,
                )
            }
        }

        // 3. Fallback: Bulk/Best-Effort traffic
        return ParsedPacket(
            packetClass = PacketClass.BULK,
            protocol = protocol,
            srcPort = srcPort,
            dstPort = dstPort,
            dscp = 0,
            totalLength = minOf(totalLength, len),
            payloadOffset = payloadOffset,
            payloadLength = payloadLength,
        )
    }

    private fun unsupported(len: Int) = ParsedPacket(
        packetClass = PacketClass.UNSUPPORTED,
        protocol = 0,
        srcPort = 0,
        dstPort = 0,
        dscp = 0,
        totalLength = len,
        payloadOffset = 0,
        payloadLength = 0,
    )

    private data class Quad(
        val src: Int,
        val dst: Int,
        val offset: Int,
        val length: Int,
    )
}
