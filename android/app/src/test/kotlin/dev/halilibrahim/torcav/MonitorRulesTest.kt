package dev.halilibrahim.torcav

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class MonitorRulesTest {

    private val home = "HomeNet"
    private val nodeA = "AA:AA:AA:AA:AA:01"
    private val nodeB = "AA:AA:AA:AA:AA:02"
    private val stranger = "34:CE:00:11:22:33"

    @Test
    fun `first access point on an SSID is learned silently`() {
        val d = MonitorRules.evaluate(-1, emptyList(), home, nodeA, 10)
        assertFalse(d.unfamiliarAccessPoint)
        assertEquals(listOf(home to nodeA), d.known)
    }

    @Test
    fun `roaming between known mesh nodes does not alert`() {
        val known = listOf(home to nodeA, home to nodeB)
        val d = MonitorRules.evaluate(10, known, home, nodeA, 10)
        assertFalse(d.unfamiliarAccessPoint)
    }

    @Test
    fun `other hardware under a known SSID alerts once`() {
        val first = MonitorRules.evaluate(10, listOf(home to nodeA), home, stranger, 10)
        assertTrue(first.unfamiliarAccessPoint)
        val second = MonitorRules.evaluate(10, first.known, home, stranger, 10)
        assertFalse(second.unfamiliarAccessPoint)
    }

    @Test
    fun `the first roam to another band or node of the same maker is quiet`() {
        for (sibling in listOf(nodeB, "A8:AA:AA:00:00:09")) {
            val d = MonitorRules.evaluate(10, listOf(home to "AA:AA:AA:AA:AA:01"), home, sibling, 10)
            assertFalse(sibling, d.unfamiliarAccessPoint)
        }
    }

    @Test
    fun `a few networks coming and going is not a shift`() {
        val d = MonitorRules.evaluate(4, emptyList(), null, null, 1)
        assertFalse(d.environmentShift)
    }

    @Test
    fun `switching to a different network is not an alert`() {
        val d = MonitorRules.evaluate(10, listOf(home to nodeA), "Office", nodeB, 10)
        assertFalse(d.unfamiliarAccessPoint)
    }

    @Test
    fun `an empty scan is no data, not a vanished neighbourhood`() {
        val d = MonitorRules.evaluate(20, emptyList(), null, null, 0)
        assertFalse(d.environmentShift)
        assertNull(d.countToStore)
    }

    @Test
    fun `a large swing in visible networks alerts`() {
        val d = MonitorRules.evaluate(10, emptyList(), null, null, 25)
        assertTrue(d.environmentShift)
        assertEquals(25, d.countToStore)
    }

    @Test
    fun `known list is bounded and keeps the most recent`() {
        var known = emptyList<Pair<String, String>>()
        for (i in 0 until MonitorRules.MAX_KNOWN + 5) {
            known = MonitorRules.evaluate(1, known, "net$i", "bssid$i", 1).known
        }
        assertEquals(MonitorRules.MAX_KNOWN, known.size)
        assertEquals("net${MonitorRules.MAX_KNOWN + 4}" to "bssid${MonitorRules.MAX_KNOWN + 4}", known.last())
    }

    @Test
    fun `encoding round-trips SSIDs with spaces`() {
        val known = listOf("My Home 5G" to nodeA)
        assertEquals(known, MonitorRules.decode(MonitorRules.encode(known)))
    }
}
