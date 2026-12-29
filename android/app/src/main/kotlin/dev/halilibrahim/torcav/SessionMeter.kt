package dev.halilibrahim.torcav

/** Where a lag spike came from, judged from two pings taken together. */
enum class LagSide(val wireName: String) {
    /** The modem itself answered late: the radio between phone and modem. */
    WIFI("wifi"),

    /** The modem answered in time, the internet did not. */
    LINE("line"),

    /** On mobile data there is no modem to compare with. */
    MOBILE("mobile"),

    /** This modem never answers pings, so the two cannot be told apart. */
    UNKNOWN("unknown"),
}

/**
 * Judges the once-a-second pings of a play session. Pure, so the rules are
 * unit-tested; [PlaySessionService] feeds it and shows what it says.
 *
 * A spike is what a player feels: an unanswered ping, or one that took both
 * [SPIKE_RISE_MS] longer and twice as long as is normal on this network.
 * Spikes a few seconds apart are one episode.
 */
class SessionMeter {
    companion object {
        const val SPIKE_RISE_MS = 40.0
        private const val GATEWAY_RISE_MS = 20.0
        private const val EPISODE_GAP_MS = 4_000L
        private const val BASELINE_SAMPLES = 60
        private const val MIN_BASELINE = 5
        private const val MAX_MS = 2_000
    }

    private val recentNet = ArrayDeque<Double>()
    private val recentGateway = ArrayDeque<Double>()
    private val histogram = IntArray(MAX_MS + 1)
    private var lastSpikeAt = Long.MIN_VALUE / 2
    private var lastSide: LagSide? = null

    var answered = 0
        private set
    var lost = 0
        private set
    var worstMs = 0.0
        private set
    val episodes = mutableMapOf<LagSide, Int>()

    /** A different network has its own normal; totals carry on. */
    fun onNetworkChanged() {
        recentNet.clear()
        recentGateway.clear()
        lastSpikeAt = Long.MIN_VALUE / 2
        lastSide = null
    }

    /**
     * One pair of pings. [netMs] / [gatewayMs]: null when unanswered;
     * [hasGateway] is false on mobile data. Returns the side of the spike,
     * or null when this sample was fine.
     */
    fun onSample(
        nowMs: Long,
        netMs: Double?,
        gatewayMs: Double?,
        hasGateway: Boolean,
    ): LagSide? {
        val netNormal = median(recentNet)
        val gatewayNormal = median(recentGateway)
        val settled = recentNet.size >= MIN_BASELINE

        if (netMs == null) lost++ else record(netMs)

        val spike =
            if (netMs == null) settled
            else settled && netNormal != null &&
                netMs >= netNormal + SPIKE_RISE_MS && netMs >= netNormal * 2

        val side = if (!spike) null else when {
            !hasGateway -> LagSide.MOBILE
            gatewayNormal == null -> LagSide.UNKNOWN
            gatewayMs == null || gatewayMs >= gatewayNormal + GATEWAY_RISE_MS -> LagSide.WIFI
            else -> LagSide.LINE
        }

        // Spikes stay out of "normal", or a long bad stretch becomes it.
        if (netMs != null && !spike) push(recentNet, netMs)
        if (gatewayMs != null && side != LagSide.WIFI) push(recentGateway, gatewayMs)

        if (side != null) {
            val sameEpisode = nowMs - lastSpikeAt <= EPISODE_GAP_MS && side == lastSide
            if (!sameEpisode) episodes[side] = (episodes[side] ?: 0) + 1
            lastSpikeAt = nowMs
            lastSide = side
        }
        return side
    }

    fun percentile(p: Double): Double? {
        if (answered == 0) return null
        val rank = Math.ceil(p * answered).toInt().coerceIn(1, answered)
        var seen = 0
        for (ms in histogram.indices) {
            seen += histogram[ms]
            if (seen >= rank) return ms.toDouble()
        }
        return null
    }

    private fun record(ms: Double) {
        answered++
        histogram[Math.round(ms).toInt().coerceIn(0, MAX_MS)]++
        if (ms > worstMs) worstMs = ms
    }

    private fun push(window: ArrayDeque<Double>, value: Double) {
        window.addLast(value)
        if (window.size > BASELINE_SAMPLES) window.removeFirst()
    }

    private fun median(values: Collection<Double>): Double? =
        if (values.isEmpty()) null else values.sorted()[values.size / 2]
}
