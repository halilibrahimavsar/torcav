package dev.halilibrahim.torcav

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class SpeedProbeEstimatorTest {

    @Test
    fun `mbps converts bytes per millisecond`() {
        // 12.5 MB in one second is 100 Mbps.
        assertEquals(100.0, SpeedProbeEstimator.mbps(12_500_000, 1_000), 1e-9)
        assertEquals(0.0, SpeedProbeEstimator.mbps(1_000, 0), 1e-9)
    }

    @Test
    fun `a steady line is stable, a ramping one is not`() {
        assertTrue(SpeedProbeEstimator.isStable(listOf(98.0, 101.0, 100.0, 99.0)))
        assertFalse(SpeedProbeEstimator.isStable(listOf(20.0, 45.0, 80.0, 100.0)))
        // Too few samples is never "settled".
        assertFalse(SpeedProbeEstimator.isStable(listOf(100.0, 100.0)))
    }

    @Test
    fun `slow start does not drag the estimate down`() {
        // Handshake bucket, a ramp, then a steady 100 Mbps.
        val samples = listOf(2.0, 30.0, 60.0, 95.0, 100.0, 101.0, 99.0, 100.0, 102.0, 98.0, 100.0)
        val estimate = SpeedProbeEstimator.estimate(samples)
        assertEquals(100.0, estimate, 3.0)
    }

    @Test
    fun `a single burst does not inflate the estimate`() {
        val samples = listOf(5.0, 50.0, 50.0, 51.0, 49.0, 50.0, 50.0, 50.0, 49.0, 51.0, 400.0)
        assertEquals(50.0, SpeedProbeEstimator.estimate(samples), 1.5)
    }

    @Test
    fun `too few buckets is no measurement`() {
        assertEquals(0.0, SpeedProbeEstimator.estimate(listOf(10.0, 900.0, 950.0)), 1e-9)
    }

    @Test
    fun `a gigabit line cut short by the byte budget still measures`() {
        // 100 MB at ~940 Mbps: under a second, five 200 ms buckets.
        val samples = listOf(300.0, 900.0, 940.0, 945.0, 938.0)
        assertEquals(940.0, SpeedProbeEstimator.estimate(samples), 10.0)
    }
}
