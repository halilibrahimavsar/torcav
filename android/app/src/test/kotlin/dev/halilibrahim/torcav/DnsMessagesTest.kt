package dev.halilibrahim.torcav

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

/**
 * SERVFAIL is what the tunnel answers when the upstream cannot: without it a
 * refused or lost query left Android's resolver retrying for ~10 s.
 */
class DnsMessagesTest {

    @Test
    fun `servfail echoes id, question and RD with rcode 2`() {
        val query = DnsQuery.aQuery(name = "discord.com", id = 0xBEEF)
        val reply = DnsMessages.servfail(query)!!

        assertEquals(0xBEEF, TunPackets.u16(reply, 0))
        assertTrue("QR", reply[2].toInt() and 0x80 != 0)
        assertTrue("RD copied", reply[2].toInt() and 0x01 != 0)
        assertEquals(2, reply[3].toInt() and 0x0F)
        assertEquals(1, TunPackets.u16(reply, 4)) // QDCOUNT
        assertEquals(0, TunPackets.u16(reply, 6))
        assertEquals(0, TunPackets.u16(reply, 8))
        assertEquals(0, TunPackets.u16(reply, 10))
        // Header + the question exactly as asked.
        assertEquals(query.size, reply.size)
        assertEquals(query.drop(12), reply.drop(12))
    }

    @Test
    fun `an EDNS record in the query is not echoed`() {
        val base = DnsQuery.aQuery(id = 1)
        // ARCOUNT = 1 and an OPT RR (root name, type 41, size 1232).
        val withOpt = base.copyOf() + byteArrayOf(0, 0, 41, 0x04, 0xD0.toByte(), 0, 0, 0, 0, 0, 0)
        withOpt[11] = 1
        val reply = DnsMessages.servfail(withOpt)!!
        assertEquals(base.size, reply.size)
        assertEquals(0, TunPackets.u16(reply, 10))
    }

    @Test
    fun `a malformed question still yields a header-only servfail`() {
        val broken = DnsQuery.aQuery(id = 9).copyOf(15) // cut inside the name
        val reply = DnsMessages.servfail(broken)!!
        assertEquals(12, reply.size)
        assertEquals(0, TunPackets.u16(reply, 4))
        assertEquals(2, reply[3].toInt() and 0x0F)
    }

    @Test
    fun `responses and runts get no servfail`() {
        val response = DnsQuery.aQuery().also { it[2] = (it[2].toInt() or 0x80).toByte() }
        assertNull(DnsMessages.servfail(response))
        assertNull(DnsMessages.servfail(ByteArray(5)))
    }
}
