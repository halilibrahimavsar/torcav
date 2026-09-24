package dev.halilibrahim.torcav

/**
 * Pure decision logic for [MonitoringWorker]; no Android types so it runs
 * under plain JVM tests.
 *
 * Two false alarms shaped these rules:
 *  - Mesh and multi-AP homes change BSSID on every roam. A roam between
 *    access points already seen on that SSID is normal; only a BSSID never
 *    seen before on the same SSID (a new node — or an evil twin) is news.
 *  - A background scan can come back empty (throttled, or location access
 *    not granted while backgrounded). Zero visible networks is "no data",
 *    not "all your neighbours vanished".
 */
object MonitorRules {
    /** Remembered (ssid, bssid) pairs, most recent last. */
    const val MAX_KNOWN = 64

    data class Decision(
        val unfamiliarAccessPoint: Boolean,
        val environmentShift: Boolean,
        /** Count to persist for the next tick; null keeps the previous one. */
        val countToStore: Int?,
        val known: List<Pair<String, String>>,
    )

    fun evaluate(
        previousCount: Int,
        known: List<Pair<String, String>>,
        ssid: String?,
        bssid: String?,
        visibleCount: Int,
    ): Decision {
        var unfamiliar = false
        var nextKnown = known
        if (ssid != null && bssid != null) {
            val pair = ssid to bssid
            val seenOnSsid = known.any { it.first == ssid }
            unfamiliar = seenOnSsid && pair !in known
            // Move to the end so eviction drops the stalest pair.
            nextKnown = (known - pair + pair).takeLast(MAX_KNOWN)
        }

        val hasData = visibleCount > 0
        val shift = hasData && previousCount > 0 &&
            kotlin.math.abs(visibleCount - previousCount) * 2 > previousCount

        return Decision(
            unfamiliarAccessPoint = unfamiliar,
            environmentShift = shift,
            countToStore = if (hasData) visibleCount else null,
            known = nextKnown,
        )
    }

    fun encode(known: List<Pair<String, String>>): String =
        known.joinToString("\n") { (s, b) -> "$b\t$s" }

    fun decode(raw: String?): List<Pair<String, String>> =
        raw.orEmpty().split('\n').mapNotNull { line ->
            val tab = line.indexOf('\t')
            if (tab <= 0) null else line.substring(tab + 1) to line.substring(0, tab)
        }
}
