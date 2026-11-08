package dev.halilibrahim.torcav

/**
 * Pure decision logic for [MonitoringWorker]'s location-free checks; no
 * Android types so it runs under plain JVM tests.
 *
 * Everything here works without location access: whether the home network
 * reaches the internet, whether its DNS answers, and how strong the Wi-Fi
 * signal is. (Which access point the phone is on needs background location
 * — see [MonitorRules] for that optional layer.)
 *
 * Notifications fire once per problem episode, on the transition into it;
 * recoveries and weak-signal stretches are only logged, for the Status
 * screen to report as "while the app was closed".
 */
object ConnectivityRules {

    /** Below this the signal is weak enough to explain slowness. */
    const val WEAK_RSSI = -75

    enum class Problem { NONE, NO_INTERNET, DNS_FAILURE }

    data class Observation(
        /** The default network is the home network (Wi-Fi or Ethernet). */
        val onHomeNetwork: Boolean,
        /** The connectivity check URL answered 204. */
        val internetOk: Boolean,
        /** The phone's own resolver (the modem's DNS, usually) answered. */
        val systemDnsOk: Boolean,
        /** A public resolver answered directly. */
        val publicDnsOk: Boolean,
        /** The network wants a sign-in page first. */
        val captivePortal: Boolean,
    )

    fun classify(o: Observation): Problem = when {
        // Mobile data or nothing at all: not the home network's fault, and
        // switching Wi-Fi off is a choice, not an outage.
        !o.onHomeNetwork -> Problem.NONE
        // Android already prompts for sign-in pages.
        o.captivePortal -> Problem.NONE
        o.internetOk -> Problem.NONE
        // The internet answers by IP but names don't resolve: the modem's
        // DNS is the culprit, and switching DNS is the user's fix.
        !o.systemDnsOk && o.publicDnsOk -> Problem.DNS_FAILURE
        else -> Problem.NO_INTERNET
    }

    data class State(
        val problem: Problem = Problem.NONE,
        val sinceMs: Long = 0L,
        val weakSignal: Boolean = false,
    )

    data class Event(
        /** internetDown, internetRestored, dnsFailure, dnsRestored, weakSignal */
        val kind: String,
        val atMs: Long,
        /** For *Restored: when the problem was first seen. */
        val sinceMs: Long? = null,
        val rssi: Int? = null,
    )

    data class Decision(
        val next: State,
        /** Post a notification for this problem; null for none. */
        val notify: Problem?,
        val events: List<Event>,
    )

    fun step(prev: State, problem: Problem, rssi: Int?, nowMs: Long): Decision {
        val events = mutableListOf<Event>()
        var notify: Problem? = null
        var problemSince = prev.sinceMs

        if (problem != prev.problem) {
            if (prev.problem != Problem.NONE) {
                events += Event(restoredKind(prev.problem), nowMs, sinceMs = prev.sinceMs)
            }
            if (problem != Problem.NONE) {
                events += Event(startKind(problem), nowMs)
                notify = problem
            }
            problemSince = nowMs
        }

        // Unknown RSSI (not on Wi-Fi) ends a weak stretch without logging.
        val weak = rssi != null && rssi < WEAK_RSSI
        if (weak && !prev.weakSignal) events += Event("weakSignal", nowMs, rssi = rssi)

        return Decision(
            next = State(problem = problem, sinceMs = problemSince, weakSignal = weak),
            notify = notify,
            events = events,
        )
    }

    private fun startKind(p: Problem) = when (p) {
        Problem.NO_INTERNET -> "internetDown"
        Problem.DNS_FAILURE -> "dnsFailure"
        Problem.NONE -> error("no start event for NONE")
    }

    private fun restoredKind(p: Problem) = when (p) {
        Problem.NO_INTERNET -> "internetRestored"
        Problem.DNS_FAILURE -> "dnsRestored"
        Problem.NONE -> error("no restore event for NONE")
    }
}
