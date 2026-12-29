package dev.halilibrahim.torcav

/** A rule outcome the engine should surface to the user. */
sealed interface StabilizerAlert {
    enum class Kind(val wireName: String) {
        JITTER("jitter"),
        LOSS("loss"),
        LATENCY("latency"),
    }

    data class JitterSpike(val jitterMs: Double, val thresholdMs: Double) : StabilizerAlert

    data class PacketLoss(val lossPct: Double) : StabilizerAlert

    /** Latency well above what this network showed a few minutes ago. */
    data class LatencyRise(val latencyMs: Double, val baselineMs: Double) : StabilizerAlert

    /** The episode behind an earlier alert of [kind] is over. */
    data class Cleared(val kind: Kind) : StabilizerAlert
}

/**
 * RFC 3550 interarrival jitter (§6.4.1): J += (|D| − J) / 16, where D is the
 * change in round-trip time between two successive answered probes. This is
 * the figure VoIP tools report, so the user's threshold means what they
 * expect; the raw |D| it replaces jumped with every single noisy probe.
 */
class JitterEstimator {
    private var lastRttMs: Double? = null

    var jitterMs = 0.0
        private set

    /** Feeds one answered probe; returns the updated jitter. */
    fun onRtt(rttMs: Double): Double {
        lastRttMs?.let { prev -> jitterMs += (kotlin.math.abs(rttMs - prev) - jitterMs) / 16.0 }
        lastRttMs = rttMs
        return jitterMs
    }

    /** A new network is a new path: start over. */
    fun reset() {
        lastRttMs = null
        jitterMs = 0.0
    }
}

/**
 * Jitter, packet-loss and latency episode rules for the ping stabilizer.
 *
 * Deliberately pure: no Android types, no notifications, no wall clock of its
 * own — `nowMs` is passed in. That is what makes these rules testable on the
 * JVM without Robolectric, which matters because they are the native half of
 * the product promise that the app keeps working when it is closed.
 *
 * The engine owns delivery; this class owns *whether* something is worth
 * delivering. Every episode rule is hysteretic: a single bad sample must not
 * alert, a recovered link must not re-alert until it has genuinely settled,
 * and recovery is reported ([StabilizerAlert.Cleared]) so the notification
 * can be withdrawn.
 *
 * With no network at all nothing is evaluated: probes cannot be answered,
 * and "move to a stronger network" is not advice anyone can use then.
 */
class StabilizerAlertRules(
    /**
     * Read per sample rather than captured once — the Dart side can push a new
     * threshold through `StabilizerConfig` while the tunnel is running.
     */
    private val jitterThresholdMs: () -> Double,
) {
    companion object {
        /** Consecutive over-threshold samples before a jitter alert fires. */
        const val JITTER_BREACH_WINDOW = 3

        /** Clean samples required before a new jitter episode may re-alert. */
        const val JITTER_RESET_WINDOW = 10

        /** Rolling probe-outcome window for loss percentage (≈1 min @ 1 Hz). */
        const val LOSS_WINDOW = 60

        /** Minimum filled window before the loss rule is trusted. */
        const val LOSS_MIN_SAMPLES = 30
        const val LOSS_ALERT_PCT = 5.0
        const val LOSS_CLEAR_PCT = 2.0

        /**
         * A loss alert needs this many unanswered probes, in at least
         * [LOSS_MIN_BURSTS] separate bursts. One run of timeouts is a
         * dropout (a handover, a lift, a microwave); losses that keep coming
         * back are what the alert's advice is for.
         */
        const val LOSS_MIN_LOST = 5
        const val LOSS_MIN_BURSTS = 3

        /** Answered probes remembered for the latency baseline (≈5 min). */
        const val LATENCY_BASELINE_WINDOW = 300

        /** Answered probes needed before a baseline is trusted. */
        const val LATENCY_MIN_SAMPLES = 30

        /** Recent answered probes whose median is compared with the baseline. */
        const val LATENCY_RECENT_WINDOW = 10

        /**
         * Rise that counts as an episode: at least this many ms *and* at
         * least double the baseline. A 10 ms fibre line alerts at 60 ms; a
         * 40 ms mobile line at 90 ms — both well into "calls start to lag".
         */
        const val LATENCY_RISE_MIN_MS = 50.0

        /** The episode is over once the median is back under base + this. */
        const val LATENCY_CLEAR_MIN_MS = 25.0

        /** Floor between two alerts of the same kind. */
        const val REFIRE_COOLDOWN_MS = 10 * 60_000L
    }

    /** Result of feeding one probe outcome through the rules. */
    data class Outcome(
        val lossPct: Double,
        val alerts: List<StabilizerAlert>,
        /** Episodes in progress after this sample (alerted or not). */
        val active: Set<StabilizerAlert.Kind>,
        /** Lowest recent answered RTT, once trusted. */
        val baselineMs: Double?,
    )

    // ── Jitter episode state ────────────────────────────────────────────
    private var consecutiveBreaches = 0
    private var cleanSamples = 0
    private var jitterEpisodeActive = false

    // ── Loss window (true = probe timed out) ────────────────────────────
    private val lossWindow = ArrayDeque<Boolean>()
    private var lossEpisodeActive = false

    // ── Latency (answered probes only) ──────────────────────────────────
    private val latencies = ArrayDeque<Double>()
    private var latencyEpisodeActive = false

    // ── Cooldown, keyed by alert kind ───────────────────────────────────
    private val lastFiredAtMs = HashMap<StabilizerAlert.Kind, Long>()

    /**
     * Feed one probe outcome. Returns the current rolling loss percentage
     * (which the service emits to Flutter regardless) plus any alerts that
     * became due on this sample.
     *
     * @param latencyMs RTT of an answered probe; ignored when [lost].
     * @param online whether the device has a network at all. Offline
     *   samples are not evidence about any path and are not counted.
     */
    fun onSample(
        jitterMs: Double,
        lost: Boolean,
        nowMs: Long,
        latencyMs: Double = 0.0,
        online: Boolean = true,
    ): Outcome {
        val alerts = mutableListOf<StabilizerAlert>()
        if (!online) {
            // Nothing to measure; withdraw what no longer applies and start
            // the windows afresh when a network comes back.
            endAllEpisodes(alerts)
            resetWindows()
            return Outcome(0.0, alerts, emptySet(), null)
        }

        lossWindow.addLast(lost)
        while (lossWindow.size > LOSS_WINDOW) lossWindow.removeFirst()
        val lossPct =
            if (lossWindow.isEmpty()) 0.0
            else lossWindow.count { it } * 100.0 / lossWindow.size

        if (!lost) {
            latencies.addLast(latencyMs)
            while (latencies.size > LATENCY_BASELINE_WINDOW) latencies.removeFirst()
        }

        evaluateJitter(jitterMs, lost, nowMs, alerts)
        evaluateLoss(lossPct, nowMs, alerts)
        evaluateLatency(lost, nowMs, alerts)
        return Outcome(lossPct, alerts, activeKinds(), baseline())
    }

    /**
     * The device moved to another network: its latency, loss and jitter say
     * nothing about the new one. Ends every episode.
     */
    fun onNetworkChanged(): List<StabilizerAlert> {
        val alerts = mutableListOf<StabilizerAlert>()
        endAllEpisodes(alerts)
        resetWindows()
        return alerts
    }

    private fun evaluateJitter(
        jitterMs: Double,
        lost: Boolean,
        nowMs: Long,
        alerts: MutableList<StabilizerAlert>,
    ) {
        if (lost) return // timeouts are loss, not jitter

        val threshold = jitterThresholdMs()
        if (jitterMs > threshold) {
            consecutiveBreaches++
            cleanSamples = 0
        } else {
            consecutiveBreaches = 0
            cleanSamples++
            if (cleanSamples >= JITTER_RESET_WINDOW && jitterEpisodeActive) {
                jitterEpisodeActive = false
                alerts.add(StabilizerAlert.Cleared(StabilizerAlert.Kind.JITTER))
            }
        }

        if (consecutiveBreaches >= JITTER_BREACH_WINDOW && !jitterEpisodeActive) {
            // The episode latches even when the cooldown swallows the alert,
            // so a still-bad link does not re-arm the moment the cooldown
            // expires — it has to recover first.
            jitterEpisodeActive = true
            if (cooldownOk(StabilizerAlert.Kind.JITTER, nowMs)) {
                alerts.add(StabilizerAlert.JitterSpike(jitterMs, threshold))
            }
        }
    }

    private fun evaluateLoss(
        lossPct: Double,
        nowMs: Long,
        alerts: MutableList<StabilizerAlert>,
    ) {
        if (lossPct < LOSS_CLEAR_PCT && lossEpisodeActive) {
            lossEpisodeActive = false
            alerts.add(StabilizerAlert.Cleared(StabilizerAlert.Kind.LOSS))
        }
        // Below the minimum sample count the percentage is noise: 1 timeout in
        // the first 4 probes is 25 %, which is not evidence of anything.
        if (lossWindow.size < LOSS_MIN_SAMPLES || lossEpisodeActive) return
        if (lossPct < LOSS_ALERT_PCT) return
        if (lossWindow.count { it } < LOSS_MIN_LOST || lossBursts() < LOSS_MIN_BURSTS) return

        lossEpisodeActive = true
        if (cooldownOk(StabilizerAlert.Kind.LOSS, nowMs)) {
            alerts.add(StabilizerAlert.PacketLoss(lossPct))
        }
    }

    private fun evaluateLatency(
        lost: Boolean,
        nowMs: Long,
        alerts: MutableList<StabilizerAlert>,
    ) {
        if (lost) return
        val base = baseline() ?: return
        val recent = recentMedian() ?: return

        if (latencyEpisodeActive) {
            if (recent < base + maxOf(LATENCY_CLEAR_MIN_MS, base * 0.5)) {
                latencyEpisodeActive = false
                alerts.add(StabilizerAlert.Cleared(StabilizerAlert.Kind.LATENCY))
            }
            return
        }
        if (recent > base + maxOf(LATENCY_RISE_MIN_MS, base)) {
            latencyEpisodeActive = true
            if (cooldownOk(StabilizerAlert.Kind.LATENCY, nowMs)) {
                alerts.add(StabilizerAlert.LatencyRise(recent, base))
            }
        }
    }

    /** Lowest answered RTT of the last few minutes, once there are enough. */
    private fun baseline(): Double? =
        if (latencies.size < LATENCY_MIN_SAMPLES) null else latencies.min()

    private fun recentMedian(): Double? {
        if (latencies.size < LATENCY_RECENT_WINDOW) return null
        val recent = latencies.toList().takeLast(LATENCY_RECENT_WINDOW).sorted()
        return (recent[recent.size / 2 - 1] + recent[recent.size / 2]) / 2
    }

    /** Separate runs of consecutive timeouts in the loss window. */
    private fun lossBursts(): Int {
        var bursts = 0
        var previous = false
        for (lost in lossWindow) {
            if (lost && !previous) bursts++
            previous = lost
        }
        return bursts
    }

    private fun activeKinds(): Set<StabilizerAlert.Kind> = buildSet {
        if (jitterEpisodeActive) add(StabilizerAlert.Kind.JITTER)
        if (lossEpisodeActive) add(StabilizerAlert.Kind.LOSS)
        if (latencyEpisodeActive) add(StabilizerAlert.Kind.LATENCY)
    }

    private fun endAllEpisodes(alerts: MutableList<StabilizerAlert>) {
        for (kind in activeKinds()) alerts.add(StabilizerAlert.Cleared(kind))
        jitterEpisodeActive = false
        lossEpisodeActive = false
        latencyEpisodeActive = false
    }

    private fun resetWindows() {
        consecutiveBreaches = 0
        cleanSamples = 0
        lossWindow.clear()
        latencies.clear()
    }

    private fun cooldownOk(kind: StabilizerAlert.Kind, nowMs: Long): Boolean {
        val last = lastFiredAtMs[kind] ?: Long.MIN_VALUE / 2
        if (nowMs - last < REFIRE_COOLDOWN_MS) return false
        lastFiredAtMs[kind] = nowMs
        return true
    }
}
