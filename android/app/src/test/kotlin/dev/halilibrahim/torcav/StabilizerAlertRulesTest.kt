package dev.halilibrahim.torcav

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

/**
 * The native half of "Torcav keeps working when the app is closed" — these
 * rules decide every alert the stabilizer raises while there is no Dart side
 * alive to check them.
 */
class StabilizerAlertRulesTest {

    private val threshold = 30.0

    /**
     * A realistic wall-clock base. The cooldown compares `nowMs` against a
     * `0L` sentinel for the first fire, so a test that starts at t=0 would
     * sit inside the cooldown window and swallow the very first alert —
     * something that cannot happen against `System.currentTimeMillis()`.
     */
    private val t0 = 1_800_000_000_000L

    private fun rules() = StabilizerAlertRules { threshold }

    /** Feeds [count] samples and returns every alert produced along the way. */
    private fun StabilizerAlertRules.feed(
        count: Int,
        jitterMs: Double,
        lost: Boolean = false,
        startMs: Long = t0,
        stepMs: Long = 1_000L,
    ): List<StabilizerAlert> {
        val out = mutableListOf<StabilizerAlert>()
        repeat(count) { i ->
            out += onSample(jitterMs, lost, startMs + i * stepMs).alerts
        }
        return out
    }

    // ── Jitter ──────────────────────────────────────────────────────────

    @Test
    fun `one bad sample does not alert`() {
        val alerts = rules().feed(1, jitterMs = 99.0)
        assertTrue(alerts.isEmpty())
    }

    @Test
    fun `two bad samples do not alert - the window is three`() {
        val alerts = rules().feed(2, jitterMs = 99.0)
        assertTrue(alerts.isEmpty())
    }

    @Test
    fun `three consecutive breaches alert once, carrying the values`() {
        val alerts = rules().feed(3, jitterMs = 99.0)

        assertEquals(1, alerts.size)
        val spike = alerts.single() as StabilizerAlert.JitterSpike
        assertEquals(99.0, spike.jitterMs, 0.001)
        assertEquals(threshold, spike.thresholdMs, 0.001)
    }

    @Test
    fun `a clean sample resets the breach run`() {
        val r = rules()
        r.feed(2, jitterMs = 99.0)
        r.feed(1, jitterMs = 5.0, startMs = t0 + 2_000)
        // Two more breaches would be three in a row only if the clean sample
        // had not reset the counter.
        val alerts = r.feed(2, jitterMs = 99.0, startMs = t0 + 3_000)
        assertTrue(alerts.isEmpty())
    }

    @Test
    fun `a sustained bad link alerts once, not on every sample`() {
        val alerts = rules().feed(60, jitterMs = 99.0)
        assertEquals(1, alerts.size)
    }

    @Test
    fun `a lost probe is loss, not jitter`() {
        // Timeouts arrive with a jitter reading that must not be trusted.
        val alerts = rules().feed(5, jitterMs = 9_999.0, lost = true)
        assertTrue(alerts.none { it is StabilizerAlert.JitterSpike })
    }

    @Test
    fun `episode re-arms only after the link genuinely settles`() {
        val r = rules()
        r.feed(3, jitterMs = 99.0) // alert 1 at t=0..2s

        // Nine clean samples: one short of the reset window.
        r.feed(9, jitterMs = 5.0, startMs = t0 + 3_000)
        assertTrue(
            "re-armed before the reset window elapsed",
            r.feed(3, jitterMs = 99.0, startMs = t0 + 12_000).isEmpty(),
        )

        // Now settle properly and get past the re-fire cooldown.
        val settled = StabilizerAlertRules.JITTER_RESET_WINDOW
        r.feed(settled, jitterMs = 5.0, startMs = t0 + 20_000)
        val alerts = r.feed(3, jitterMs = 99.0, startMs = t0 + 20_000 + 11 * 60_000L)
        assertEquals(1, alerts.size)
    }

    @Test
    fun `cooldown suppresses a second alert inside ten minutes`() {
        val r = rules()
        r.feed(3, jitterMs = 99.0)
        r.feed(StabilizerAlertRules.JITTER_RESET_WINDOW, jitterMs = 5.0, startMs = t0 + 3_000)

        // Settled, but only five minutes have passed.
        val alerts = r.feed(3, jitterMs = 99.0, startMs = t0 + 5 * 60_000L)
        assertTrue(alerts.isEmpty())
    }

    // ── Packet loss ─────────────────────────────────────────────────────

    @Test
    fun `loss below the minimum sample count is not trusted`() {
        // 100 % loss over 10 probes is not yet evidence — the rule needs 30.
        val alerts = rules().feed(10, jitterMs = 5.0, lost = true)
        assertTrue(alerts.none { it is StabilizerAlert.PacketLoss })
    }

    /** Feeds a window where every [period]th probe is lost (separate bursts). */
    private fun StabilizerAlertRules.feedRepeatedLoss(
        count: Int,
        period: Int,
        startMs: Long = t0,
    ): List<StabilizerAlert> {
        val out = mutableListOf<StabilizerAlert>()
        repeat(count) { i ->
            out += onSample(5.0, lost = i % period == period - 1, nowMs = startMs + i * 1_000L).alerts
        }
        return out
    }

    @Test
    fun `losses that keep coming back alert once`() {
        // One lost probe in every ten: 10 % over the window, in many bursts.
        val alerts = rules().feedRepeatedLoss(StabilizerAlertRules.LOSS_WINDOW, period = 10)
        val loss = alerts.filterIsInstance<StabilizerAlert.PacketLoss>()
        assertEquals(1, loss.size)
        assertTrue(loss.single().lossPct >= StabilizerAlertRules.LOSS_ALERT_PCT)
    }

    @Test
    fun `one run of timeouts is a dropout, not persistent loss`() {
        // The airplane-mode false alarm: three lost probes in a row, then
        // nothing but answers. Not "repeated".
        val r = rules()
        r.feed(40, jitterMs = 5.0)
        val alerts = r.feed(8, jitterMs = 5.0, lost = true, startMs = t0 + 40_000) +
            r.feed(10, jitterMs = 5.0, startMs = t0 + 48_000)
        assertTrue(alerts.none { it is StabilizerAlert.PacketLoss })
    }

    @Test
    fun `three lost probes in a full window are not enough`() {
        // The old rule fired at 5 % = 3 of 60; that is not evidence of a bad
        // link, and the alert said "persistent".
        val r = rules()
        repeat(StabilizerAlertRules.LOSS_WINDOW) { i ->
            r.onSample(5.0, lost = i % 20 == 19, nowMs = t0 + i * 1_000L)
        }
        val alerts = r.onSample(5.0, false, t0 + 61_000L).alerts
        assertTrue(alerts.none { it is StabilizerAlert.PacketLoss })
    }

    @Test
    fun `no network means no loss alert`() {
        val r = rules()
        val alerts = mutableListOf<StabilizerAlert>()
        repeat(120) { i ->
            alerts += r.onSample(0.0, lost = true, nowMs = t0 + i * 1_000L, online = false).alerts
        }
        assertTrue(alerts.isEmpty())
    }

    @Test
    fun `recovery withdraws the loss alert`() {
        val r = rules()
        r.feedRepeatedLoss(StabilizerAlertRules.LOSS_WINDOW, period = 10)
        // A clean minute pushes every loss out of the window.
        val alerts = r.feed(StabilizerAlertRules.LOSS_WINDOW, jitterMs = 5.0, startMs = t0 + 60_000)
        assertTrue(alerts.contains(StabilizerAlert.Cleared(StabilizerAlert.Kind.LOSS)))
    }

    @Test
    fun `going offline withdraws an active alert`() {
        val r = rules()
        r.feedRepeatedLoss(StabilizerAlertRules.LOSS_WINDOW, period = 10)
        val outcome = r.onSample(0.0, lost = true, nowMs = t0 + 61_000L, online = false)
        assertTrue(outcome.alerts.contains(StabilizerAlert.Cleared(StabilizerAlert.Kind.LOSS)))
        assertTrue(outcome.active.isEmpty())
    }

    @Test
    fun `loss percentage is the rolling window, not the lifetime rate`() {
        val r = rules()
        // Fill the window with losses, then flood it with clean probes.
        r.feed(StabilizerAlertRules.LOSS_WINDOW, jitterMs = 5.0, lost = true)
        val outcome = (1..StabilizerAlertRules.LOSS_WINDOW).fold(0.0) { _, i ->
            r.onSample(5.0, false, t0 + 100_000L + i * 1_000L).lossPct
        }
        assertEquals(0.0, outcome, 0.001)
    }

    @Test
    fun `a link under the alert threshold stays quiet`() {
        val r = rules()
        // 2 losses in 60 probes ≈ 3.3 %, above the clear line but below alert.
        repeat(StabilizerAlertRules.LOSS_WINDOW) { i ->
            r.onSample(5.0, lost = i < 2, nowMs = t0 + i * 1_000L)
        }
        val alerts = r.onSample(5.0, false, t0 + 61_000L).alerts
        assertTrue(alerts.none { it is StabilizerAlert.PacketLoss })
    }

    // ── Reporting ───────────────────────────────────────────────────────

    @Test
    fun `loss percentage is returned on every sample regardless of alerts`() {
        val r = rules()
        // i = 0 and 2 are losses → 2 of 4, then a fifth clean probe → 2 of 5.
        repeat(4) { i -> r.onSample(5.0, lost = i % 2 == 0, nowMs = t0 + i * 1_000L) }
        assertEquals(40.0, r.onSample(5.0, false, t0 + 5_000L).lossPct, 0.001)
    }

    @Test
    fun `threshold changes take effect on the next sample`() {
        var current = 30.0
        val r = StabilizerAlertRules { current }

        r.feed(2, jitterMs = 40.0) // breaching at 30 ms
        current = 100.0 // user relaxes the threshold mid-episode
        val alerts = r.feed(1, jitterMs = 40.0, startMs = t0 + 2_000)

        assertTrue("stale threshold was used", alerts.isEmpty())
    }

    @Test
    fun `an empty sample stream reports zero loss and no alerts`() {
        val outcome = rules().onSample(5.0, false, t0)
        assertEquals(0.0, outcome.lossPct, 0.001)
        assertTrue(outcome.alerts.isEmpty())
        assertNull(outcome.alerts.firstOrNull())
    }

    // ── Jitter recovery ─────────────────────────────────────────────────

    @Test
    fun `a settled link withdraws the jitter alert`() {
        val r = rules()
        r.feed(3, jitterMs = 99.0)
        val alerts = r.feed(StabilizerAlertRules.JITTER_RESET_WINDOW, jitterMs = 5.0, startMs = t0 + 3_000)
        assertTrue(alerts.contains(StabilizerAlert.Cleared(StabilizerAlert.Kind.JITTER)))
    }

    // ── Latency rise (bufferbloat) ──────────────────────────────────────

    private fun StabilizerAlertRules.feedLatency(
        count: Int,
        latencyMs: Double,
        startMs: Long,
    ): List<StabilizerAlert> {
        val out = mutableListOf<StabilizerAlert>()
        repeat(count) { i ->
            out += onSample(1.0, lost = false, nowMs = startMs + i * 1_000L, latencyMs = latencyMs).alerts
        }
        return out
    }

    @Test
    fun `a sustained latency rise alerts once with the baseline`() {
        // The measured bufferbloat case: 47 ms idle, 117 ms under upload.
        val r = rules()
        r.feedLatency(40, 47.0, t0)
        val alerts = r.feedLatency(30, 117.0, t0 + 40_000)
        val rise = alerts.filterIsInstance<StabilizerAlert.LatencyRise>()
        assertEquals(1, rise.size)
        assertEquals(47.0, rise.single().baselineMs, 0.001)
        assertEquals(117.0, rise.single().latencyMs, 0.001)
    }

    @Test
    fun `a short latency spike does not alert`() {
        val r = rules()
        r.feedLatency(40, 20.0, t0)
        // Four slow probes among ten: the median stays at the baseline.
        val alerts = r.feedLatency(4, 300.0, t0 + 40_000) + r.feedLatency(6, 20.0, t0 + 44_000)
        assertTrue(alerts.none { it is StabilizerAlert.LatencyRise })
    }

    @Test
    fun `a rise smaller than the margin does not alert`() {
        // 10 → 45 ms is 4.5x but only +35 ms: below the 50 ms floor.
        val r = rules()
        r.feedLatency(40, 10.0, t0)
        val alerts = r.feedLatency(30, 45.0, t0 + 40_000)
        assertTrue(alerts.none { it is StabilizerAlert.LatencyRise })
    }

    @Test
    fun `no latency verdict before the baseline is trusted`() {
        val r = rules()
        r.feedLatency(10, 20.0, t0)
        val alerts = r.feedLatency(10, 400.0, t0 + 10_000)
        assertTrue(alerts.none { it is StabilizerAlert.LatencyRise })
    }

    @Test
    fun `latency back to normal withdraws the alert`() {
        val r = rules()
        r.feedLatency(40, 47.0, t0)
        r.feedLatency(30, 117.0, t0 + 40_000)
        val alerts = r.feedLatency(15, 50.0, t0 + 70_000)
        assertTrue(alerts.contains(StabilizerAlert.Cleared(StabilizerAlert.Kind.LATENCY)))
    }

    @Test
    fun `a new network starts the baseline over`() {
        val r = rules()
        r.feedLatency(40, 10.0, t0) // fibre
        val cleared = r.onNetworkChanged()
        assertTrue(cleared.isEmpty())
        // Mobile is slower by nature; that is not a "rise".
        r.feedLatency(40, 70.0, t0 + 40_000)
        val outcome = r.onSample(1.0, false, t0 + 81_000, latencyMs = 70.0)
        assertTrue(outcome.alerts.none { it is StabilizerAlert.LatencyRise })
        assertEquals(70.0, outcome.baselineMs!!, 0.001)
    }

    @Test
    fun `active episodes are reported for the in-app cards`() {
        val r = rules()
        r.feedLatency(40, 47.0, t0)
        r.feedLatency(30, 117.0, t0 + 40_000)
        val outcome = r.onSample(1.0, false, t0 + 70_000, latencyMs = 117.0)
        assertEquals(setOf(StabilizerAlert.Kind.LATENCY), outcome.active)
    }

    // ── RFC 3550 jitter ─────────────────────────────────────────────────

    @Test
    fun `jitter is the smoothed rtt change, not one noisy probe`() {
        val j = JitterEstimator()
        j.onRtt(20.0)
        // One 100 ms outlier moves the estimate by |D|/16, not to 80 ms.
        assertEquals(5.0, j.onRtt(100.0), 0.001)
    }

    @Test
    fun `steady rtt keeps jitter at zero, alternating rtt converges`() {
        val j = JitterEstimator()
        repeat(20) { j.onRtt(30.0) }
        assertEquals(0.0, j.jitterMs, 0.001)
        repeat(200) { i -> j.onRtt(if (i % 2 == 0) 10.0 else 70.0) }
        assertEquals(60.0, j.jitterMs, 0.5)
        j.reset()
        assertEquals(0.0, j.jitterMs, 0.001)
    }
}
