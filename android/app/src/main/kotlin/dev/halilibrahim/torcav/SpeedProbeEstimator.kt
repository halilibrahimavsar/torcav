package dev.halilibrahim.torcav

/**
 * Pure maths behind [SpeedProbeWorker]'s download measurement; no Android
 * types, so it runs under plain JVM tests.
 *
 * The probe samples throughput in short buckets instead of timing one long
 * transfer. That lets it
 *  - stop as soon as the speed has settled ([isStable]) instead of always
 *    downloading for a fixed time — most of the data a fixed window spends
 *    re-measures a speed that is already known;
 *  - ignore the ramp-up (TLS handshakes, TCP slow start) by statistics
 *    rather than a fixed warm-up that, on fast lines, ate most of the byte
 *    budget before measuring started ([estimate]).
 */
object SpeedProbeEstimator {

    /** Megabits per second of [bytes] moved in [millis]. */
    fun mbps(bytes: Long, millis: Long): Double =
        if (millis <= 0 || bytes <= 0) 0.0 else (bytes * 8.0) / (millis * 1_000.0)

    /**
     * True when the last [window] samples all lie within [tolerance] of their
     * mean — the line is delivering a steady rate and more data would only
     * re-measure it.
     */
    fun isStable(samples: List<Double>, window: Int = 4, tolerance: Double = 0.10): Boolean {
        if (samples.size < window) return false
        val tail = samples.takeLast(window)
        val mean = tail.average()
        if (mean <= 0.0) return false
        return tail.all { kotlin.math.abs(it - mean) <= mean * tolerance }
    }

    /**
     * The line's speed from bucket samples (Mbps), oldest first.
     *
     * Drops the first bucket (connection set-up), then the slowest 30 % —
     * slow-start and stalls — and the fastest 10 % — bursts from buffers
     * filled earlier — and averages the rest. Returns 0 when fewer than
     * [MIN_SAMPLES] usable buckets exist: too little to call it a measurement.
     */
    fun estimate(samples: List<Double>): Double {
        val usable = samples.drop(1).filter { it > 0.0 }
        if (usable.size < MIN_SAMPLES) return 0.0
        val sorted = usable.sorted()
        val dropLow = (sorted.size * 0.3).toInt()
        val dropHigh = (sorted.size * 0.1).toInt()
        val kept = sorted.subList(dropLow, sorted.size - dropHigh)
        return if (kept.isEmpty()) 0.0 else kept.average()
    }

    const val MIN_SAMPLES = 3
}
