package dev.halilibrahim.torcav

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Test

class DnsQueryTest {

    @Test
    fun `the canary stays on the privacy list`() {
        // CLAUDE.md and the privacy policy list cloudflare.com as a resolved
        // canary; a different name needs both lists updated first.
        assertEquals("cloudflare.com", DnsQuery.CANARY)
    }

    @Test
    fun `builds a recursive A query in wire format`() {
        val q = DnsQuery.aQuery(name = "a.bc", id = 0x247C)
        val expected = byteArrayOf(
            0x24, 0x7C, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x01, 'a'.code.toByte(),
            0x02, 'b'.code.toByte(), 'c'.code.toByte(),
            0x00, 0x00, 0x01, 0x00, 0x01,
        )
        assertArrayEquals(expected, q)
    }
}
