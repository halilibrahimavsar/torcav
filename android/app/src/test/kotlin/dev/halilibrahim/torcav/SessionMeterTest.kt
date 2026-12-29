package dev.halilibrahim.torcav

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class SessionMeterTest {
    private var now = 0L

    private fun SessionMeter.feed(net: Double?, gateway: Double?, hasGateway: Boolean = true, stepMs: Long = 1_000): LagSide? {
        now += stepMs
        return onSample(now, net, gateway, hasGateway)
    }

    private fun settled(gateway: Double? = 3.0, hasGateway: Boolean = true) =
        SessionMeter().also { m -> repeat(10) { m.feed(30.0, gateway, hasGateway) } }

    @Test
    fun `a steady connection has no spikes`() {
        val m = settled()
        assertNull(m.feed(38.0, 5.0))
        assertEquals(emptyMap<LagSide, Int>(), m.episodes)
    }

    @Test
    fun `a slow modem answer blames the wifi`() {
        assertEquals(LagSide.WIFI, settled().feed(120.0, 85.0))
        assertEquals(LagSide.WIFI, settled().feed(null, null))
    }

    @Test
    fun `a quick modem answer clears the wifi`() {
        assertEquals(LagSide.LINE, settled().feed(150.0, 3.0))
        assertEquals(LagSide.LINE, settled().feed(null, 4.0))
    }

    @Test
    fun `mobile data and silent modems are not guessed about`() {
        assertEquals(LagSide.MOBILE, settled(gateway = null, hasGateway = false).feed(200.0, null, hasGateway = false))
        assertEquals(LagSide.UNKNOWN, settled(gateway = null).feed(200.0, null))
    }

    @Test
    fun `one bad stretch is one episode, a later one is another`() {
        val m = settled()
        repeat(3) { m.feed(140.0, 3.0) }
        assertEquals(1, m.episodes[LagSide.LINE])
        repeat(6) { m.feed(30.0, 3.0) }
        m.feed(140.0, 3.0)
        assertEquals(2, m.episodes[LagSide.LINE])
    }

    @Test
    fun `a long bad stretch does not become the new normal`() {
        val m = settled()
        repeat(90) { m.feed(140.0, 3.0) }
        assertEquals(LagSide.LINE, m.feed(140.0, 3.0))
    }

    @Test
    fun `nothing is judged before the network's normal is known`() {
        val m = SessionMeter()
        assertNull(m.feed(null, null))
        assertNull(m.feed(300.0, 3.0))
    }

    @Test
    fun `a new network starts with its own normal, totals go on`() {
        val m = settled()
        m.onNetworkChanged()
        assertNull(m.feed(110.0, 20.0))
        assertEquals(11, m.answered)
    }

    @Test
    fun `percentiles come from every answered ping`() {
        val m = SessionMeter()
        for (i in 1..100) m.feed(i.toDouble(), 2.0)
        assertEquals(50.0, m.percentile(0.5)!!, 0.0)
        assertEquals(95.0, m.percentile(0.95)!!, 0.0)
        assertNull(SessionMeter().percentile(0.5))
    }
}
