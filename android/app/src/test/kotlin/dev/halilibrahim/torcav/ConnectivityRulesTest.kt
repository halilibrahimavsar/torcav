package dev.halilibrahim.torcav

import dev.halilibrahim.torcav.ConnectivityRules.Observation
import dev.halilibrahim.torcav.ConnectivityRules.Problem
import dev.halilibrahim.torcav.ConnectivityRules.State
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class ConnectivityRulesTest {

    private val healthy = Observation(
        onHomeNetwork = true,
        internetOk = true,
        systemDnsOk = true,
        publicDnsOk = true,
        captivePortal = false,
    )

    @Test
    fun `a working home network has no problem`() {
        assertEquals(Problem.NONE, ConnectivityRules.classify(healthy))
    }

    @Test
    fun `wifi without internet is an outage`() {
        val o = healthy.copy(internetOk = false, systemDnsOk = false, publicDnsOk = false)
        assertEquals(Problem.NO_INTERNET, ConnectivityRules.classify(o))
    }

    @Test
    fun `names failing while a public resolver answers blames the modem DNS`() {
        val o = healthy.copy(internetOk = false, systemDnsOk = false, publicDnsOk = true)
        assertEquals(Problem.DNS_FAILURE, ConnectivityRules.classify(o))
    }

    @Test
    fun `mobile data and sign-in pages are not home network problems`() {
        val mobile = healthy.copy(onHomeNetwork = false, internetOk = false)
        assertEquals(Problem.NONE, ConnectivityRules.classify(mobile))
        val captive = healthy.copy(internetOk = false, captivePortal = true)
        assertEquals(Problem.NONE, ConnectivityRules.classify(captive))
    }

    @Test
    fun `an outage notifies once and logs its start`() {
        val first = ConnectivityRules.step(State(), Problem.NO_INTERNET, rssi = -60, nowMs = 1_000)
        assertEquals(Problem.NO_INTERNET, first.notify)
        assertEquals(listOf("internetDown"), first.events.map { it.kind })

        // Still down on the next tick: no second notification.
        val second = ConnectivityRules.step(first.next, Problem.NO_INTERNET, rssi = -60, nowMs = 2_000)
        assertNull(second.notify)
        assertTrue(second.events.isEmpty())
    }

    @Test
    fun `recovery is logged with the time the problem was first seen`() {
        val down = ConnectivityRules.step(State(), Problem.DNS_FAILURE, rssi = null, nowMs = 1_000)
        val up = ConnectivityRules.step(down.next, Problem.NONE, rssi = null, nowMs = 5_000)
        assertNull(up.notify)
        assertEquals("dnsRestored", up.events.single().kind)
        assertEquals(1_000L, up.events.single().sinceMs)
    }

    @Test
    fun `a weak stretch is logged once, without a notification`() {
        val a = ConnectivityRules.step(State(), Problem.NONE, rssi = -80, nowMs = 1)
        assertEquals(listOf("weakSignal"), a.events.map { it.kind })
        assertNull(a.notify)
        val b = ConnectivityRules.step(a.next, Problem.NONE, rssi = -82, nowMs = 2)
        assertTrue(b.events.isEmpty())
        // Recovering and weakening again is a new stretch.
        val c = ConnectivityRules.step(b.next, Problem.NONE, rssi = -60, nowMs = 3)
        val d = ConnectivityRules.step(c.next, Problem.NONE, rssi = -79, nowMs = 4)
        assertEquals(listOf("weakSignal"), d.events.map { it.kind })
    }
}
