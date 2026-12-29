package dev.halilibrahim.torcav

import dev.halilibrahim.torcav.PausePlan.App
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class PausePlanTest {
    private val self = "dev.halilibrahim.torcav"
    private val game = App("com.example.game", 10_201)
    private val photos = App("com.google.android.apps.photos", 10_150)
    private val store = App("com.android.vending", 10_120)

    private fun plan(apps: List<App>, keep: Set<String> = setOf(game.packageName), uids: Set<Int> = emptySet()) =
        PausePlan.toPause(apps, keep, self, uids)

    @Test
    fun `everything but the game and messages is paused`() {
        val apps = listOf(game, photos, store, App("com.whatsapp", 10_160), App(self, 10_250))
        assertEquals(listOf(photos.packageName, store.packageName), plan(apps))
    }

    @Test
    fun `system uids are never paused, on any user profile`() {
        // Settings runs as uid 1000: pausing it would pause the system.
        val apps = listOf(App("com.android.settings", 1_000), App("com.android.phone", 1_001_001), photos)
        assertEquals(listOf(photos.packageName), plan(apps))
    }

    @Test
    fun `an app sharing its uid with a kept one stays open`() {
        val twin = App("com.example.game.launcher", game.uid)
        assertTrue(plan(listOf(game, twin)).isEmpty())
        assertTrue(plan(listOf(photos), uids = setOf(photos.uid)).isEmpty())
    }

    @Test
    fun `play services and the user's own exceptions stay open`() {
        val music = App("com.spotify.music", 10_170)
        val apps = listOf(App("com.google.android.gms", 10_110), music, photos)
        assertEquals(
            listOf(photos.packageName),
            plan(apps, keep = setOf(game.packageName, music.packageName)),
        )
    }

    @Test
    fun `emergency help and Play services are never paused`() {
        val apps = listOf(
            PausePlan.App("com.google.android.apps.safetyhub", 10139),
            PausePlan.App("com.google.android.gms", 10100),
            PausePlan.App("x.other", 10200),
        )
        assertEquals(listOf("x.other"), PausePlan.toPause(apps, emptySet(), "dev.halilibrahim.torcav"))
    }
}
