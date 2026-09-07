package dev.halilibrahim.torcav.qos

import java.util.concurrent.ArrayBlockingQueue
import java.util.concurrent.atomic.AtomicInteger

/**
 * Statistics snapshot of the dual-queue priority dispatcher.
 */
data class DispatcherStats(
    val priorityPackets: Int,
    val bulkPackets: Int,
    val droppedBulkPackets: Int,
    val priorityQueueDepth: Int,
    val bulkQueueDepth: Int,
)

/**
 * Dual-Queue QoS Dispatcher for Phase 1.5.
 *
 * Provides Expedited Forwarding (EF) for low-latency game and DNS packets
 * while queuing and pacing bulk background traffic to avoid bufferbloat.
 *
 * Strict Priority: packets from the [priorityQueue] are always drained before
 * [bulkQueue]. If [bulkQueue] overflows, tail-drop occurs on bulk traffic rather
 * than starving or delaying game packets.
 */
class DualQueueDispatcher(
    priorityCapacity: Int = 128,
    bulkCapacity: Int = 64,
) {
    private val priorityQueue = ArrayBlockingQueue<ByteArray>(priorityCapacity)
    private val bulkQueue = ArrayBlockingQueue<ByteArray>(bulkCapacity)

    private val priorityCounter = AtomicInteger(0)
    private val bulkCounter = AtomicInteger(0)
    private val droppedCounter = AtomicInteger(0)

    /**
     * Enqueues a high-priority packet (DNS or Game UDP).
     * If the priority queue is full, forces room by dropping the oldest priority packet.
     */
    fun offerPriority(packet: ByteArray): Boolean {
        priorityCounter.incrementAndGet()
        val copied = packet.clone()
        if (!priorityQueue.offer(copied)) {
            // Drop oldest to preserve freshness of real-time game state
            priorityQueue.poll()
            priorityQueue.offer(copied)
        }
        return true
    }

    /**
     * Enqueues a bulk/best-effort packet.
     * Drops with tail-drop if bulk queue is full, preventing memory bloat.
     */
    fun offerBulk(packet: ByteArray): Boolean {
        val copied = packet.clone()
        return if (bulkQueue.offer(copied)) {
            bulkCounter.incrementAndGet()
            true
        } else {
            droppedCounter.incrementAndGet()
            false
        }
    }

    /**
     * Polls the next packet according to strict priority order.
     * Returns null if both queues are empty.
     */
    fun poll(): ByteArray? {
        return priorityQueue.poll() ?: bulkQueue.poll()
    }

    /**
     * Drains all pending packets and resets counters.
     */
    fun clear() {
        priorityQueue.clear()
        bulkQueue.clear()
        priorityCounter.set(0)
        bulkCounter.set(0)
        droppedCounter.set(0)
    }

    fun getStats(): DispatcherStats = DispatcherStats(
        priorityPackets = priorityCounter.get(),
        bulkPackets = bulkCounter.get(),
        droppedBulkPackets = droppedCounter.get(),
        priorityQueueDepth = priorityQueue.size,
        bulkQueueDepth = bulkQueue.size,
    )

    fun priorityCountDelta(): Int = priorityCounter.getAndSet(0)
    fun bulkCountDelta(): Int = bulkCounter.getAndSet(0)
}
