package dev.halilibrahim.torcav

import org.junit.Assert.assertEquals
import org.junit.Test

class NetworkLinkTest {

    @Test
    fun `wifi wins over the other transports`() {
        // A VPN on Wi-Fi with mobile data as backup still reads as Wi-Fi.
        assertEquals("wifi", NetworkLink.classify(wifi = true, ethernet = false, cellular = true))
        assertEquals("ethernet", NetworkLink.classify(wifi = false, ethernet = true, cellular = true))
        assertEquals("cellular", NetworkLink.classify(wifi = false, ethernet = false, cellular = true))
        assertEquals("other", NetworkLink.classify(wifi = false, ethernet = false, cellular = false))
    }
}
