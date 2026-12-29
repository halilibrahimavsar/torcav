package dev.halilibrahim.torcav

/**
 * Pure decision logic for [MonitoringWorker]; no Android types so it runs
 * under plain JVM tests.
 *
 * Two false alarms shaped these rules:
 *  - Mesh and multi-AP homes change BSSID on every roam. A roam between
 *    access points already seen on that SSID is normal, and so is the first
 *    roam to another band or node of the same maker; only hardware from a
 *    different maker answering to the same name is news.
 *  - A background scan can come back empty (throttled, or location access
 *    not granted while backgrounded). Zero visible networks is "no data",
 *    not "all your neighbours vanished".
 */
object MonitorRules {
    /** Remembered (ssid, bssid) pairs, most recent last. */
    const val MAX_KNOWN = 64

    const val MIN_SHIFT = 5

    /** Same OUI, ignoring the "locally administered" bit a band may set. */
    fun sameMaker(a: String, b: String): Boolean {
        fun oui(bssid: String): Int? =
            bssid.replace(":", "").take(6).toIntOrNull(16)?.and(0xFDFFFF)
        val first = oui(a) ?: return false
        return first == oui(b)
    }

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
            val onSsid = known.filter { it.first == ssid }.map { it.second }
            unfamiliar = onSsid.isNotEmpty() &&
                pair !in known &&
                onSsid.none { sameMaker(it, bssid) }
            // Move to the end so eviction drops the stalest pair.
            nextKnown = (known - pair + pair).takeLast(MAX_KNOWN)
        }

        val hasData = visibleCount > 0
        val change = kotlin.math.abs(visibleCount - previousCount)
        // Scans miss networks from one pass to the next, so a small
        // neighbourhood must also move by a few networks, not just by half.
        val shift = hasData && previousCount > 0 &&
            change >= MIN_SHIFT && change * 2 > previousCount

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
