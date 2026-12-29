package dev.halilibrahim.torcav

/**
 * Which apps lose internet while the user plays or talks.
 *
 * The tunnel of [PlaySessionService] captures only the apps named here, so
 * a mistake in this list is what could hurt the user. Hence the rules:
 * nothing below the first app uid (telephony, settings, the system itself),
 * nothing that shares a uid with an app that must keep working (a VPN acts
 * on uids, not packages), never Torcav, never Play services — push
 * messages and game sign-in ride on it.
 */
object PausePlan {
    data class App(val packageName: String, val uid: Int)

    /** Uids below this are the platform's own (per user, modulo [PER_USER]). */
    private const val FIRST_APP_UID = 10_000
    private const val PER_USER = 100_000

    /** Calls and messages keep working during a session (product decision). */
    val TALK = setOf(
        "com.whatsapp",
        "com.whatsapp.w4b",
        "org.telegram.messenger",
        "org.telegram.messenger.web",
        "org.thunderdog.challegram",
        "org.thoughtcrime.securesms",
        "com.facebook.orca",
        "com.facebook.mlite",
        "com.viber.voip",
        "com.discord",
        "com.google.android.apps.tachyon",
        "com.google.android.apps.meetings",
        "com.google.android.apps.messaging",
        "com.google.android.dialer",
        "com.google.android.contacts",
        "com.samsung.android.messaging",
        "com.samsung.android.dialer",
        "us.zoom.videomeetings",
        "com.microsoft.teams",
        "com.skype.raider",
        "com.turkcell.bip",
        "jp.naver.line.android",
        "ch.threema.app",
        "com.tencent.mm",
        "com.imo.android.imoim",
        "com.google.android.apps.dynamite",
        "com.Slack",
        "com.google.android.apps.googlevoice",
        "im.vector.app",
        "io.element.android.x",
        "com.wire",
    )

    /** What other apps lean on to work at all. */
    val PLUMBING = setOf(
        "com.google.android.gms",
        "com.google.android.gsf",
        "com.google.android.play.games",
        "com.google.android.webview",
        // Emergency help: car crash detection, safety check, alerts.
        "com.google.android.apps.safetyhub",
        // Turkey's 112 emergency button (Ministry of Health).
        "tr.gov.saglik.acilyardim",
    )

    /**
     * [installed] minus everything that must stay online. [keepOpen]: the
     * focus app and whatever the user added. [keepUids]: uids of kept
     * packages that are not in [installed] (they have no launcher icon).
     */
    fun toPause(
        installed: List<App>,
        keepOpen: Set<String>,
        self: String,
        keepUids: Set<Int> = emptySet(),
    ): List<String> {
        val kept = keepOpen + TALK + PLUMBING + self
        val safeUids = keepUids + installed.filter { it.packageName in kept }.map { it.uid }
        return installed
            .filter { it.uid % PER_USER >= FIRST_APP_UID }
            .filter { it.packageName !in kept && it.uid !in safeUids }
            .map { it.packageName }
            .distinct()
    }
}
