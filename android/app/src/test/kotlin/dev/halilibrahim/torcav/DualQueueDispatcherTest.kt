package dev.halilibrahim.torcav

import dev.halilibrahim.torcav.qos.DualQueueDispatcher
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class DualQueueDispatcherTest {

    @Test
    fun `priority packet is polled before bulk packet`() {
        val dispatcher = DualQueueDispatcher(priorityCapacity = 10, bulkCapacity = 10)

        val bulkPacket = byteArrayOf(1, 2, 3)
        val priorityPacket = byteArrayOf(9, 9, 9)

        dispatcher.offerBulk(bulkPacket)
        dispatcher.offerPriority(priorityPacket)

        // Despite bulk enqueued first, priority packet must be served first
        val first = dispatcher.poll()
        val second = dispatcher.poll()

        assertArrayEquals(priorityPacket, first)
        assertArrayEquals(bulkPacket, second)
        assertNull(dispatcher.poll())
    }

    @Test
    fun `bulk queue drops packets when full`() {
        val dispatcher = DualQueueDispatcher(priorityCapacity = 5, bulkCapacity = 2)

        assertTrue(dispatcher.offerBulk(byteArrayOf(1)))
        assertTrue(dispatcher.offerBulk(byteArrayOf(2)))
        // Third should be dropped (tail-drop)
        val accepted = dispatcher.offerBulk(byteArrayOf(3))
        assertEquals(false, accepted)

        val stats = dispatcher.getStats()
        assertEquals(2, stats.bulkPackets)
        assertEquals(1, stats.droppedBulkPackets)
    }

    @Test
    fun `priority queue preserves freshest game packets on overflow`() {
        val dispatcher = DualQueueDispatcher(priorityCapacity = 2, bulkCapacity = 5)

        dispatcher.offerPriority(byteArrayOf(1))
        dispatcher.offerPriority(byteArrayOf(2))
        dispatcher.offerPriority(byteArrayOf(3)) // Drops oldest (1)

        val first = dispatcher.poll()
        val second = dispatcher.poll()

        assertArrayEquals(byteArrayOf(2), first)
        assertArrayEquals(byteArrayOf(3), second)
    }

    @Test
    fun `stats counters track accurately and reset on delta`() {
        val dispatcher = DualQueueDispatcher(priorityCapacity = 10, bulkCapacity = 10)

        dispatcher.offerPriority(byteArrayOf(1))
        dispatcher.offerPriority(byteArrayOf(2))
        dispatcher.offerBulk(byteArrayOf(3))

        assertEquals(2, dispatcher.priorityCountDelta())
        assertEquals(0, dispatcher.priorityCountDelta()) // Cleared after reading delta

        assertEquals(1, dispatcher.bulkCountDelta())
        assertEquals(0, dispatcher.bulkCountDelta())
    }
}
