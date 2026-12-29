package dev.halilibrahim.torcav

import android.content.Context
import android.util.Log
import androidx.work.Constraints
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.NetworkType
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.Worker
import androidx.work.WorkerParameters
import org.json.JSONArray
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicLong

/**
 * Periodic background download probe feeding the paying-vs-getting trend
 * ("taahhüt hızı" comparison) with measurements the user did not have to
 * remember to take.
 *
 * Guardrails, in keeping with the app's conservative posture:
 *  - UNMETERED networks only — never burns mobile data quota;
 *  - requires battery-not-low;
 *  - stops as soon as the speed has settled, at most [MAX_MS] and never
 *    past [BYTE_BUDGET] — see [SpeedProbeEstimator] for why that keeps the
 *    result accurate while spending a fraction of a fixed-length test;
 *  - no upload leg and no notification: this worker only collects evidence.
 *
 * Results are queued as JSON in SharedPreferences; the app imports them
 * into the encrypted history DB on launch and on every return to the
 * foreground (the worker process has no access to the SQLCipher key, and
 * must not).
 */
class SpeedProbeWorker(
    appContext: Context,
    params: WorkerParameters,
) : Worker(appContext, params) {

    companion object {
        private const val TAG = "TorcavSpeedProbe"
        private const val UNIQUE_PERIODIC = "torcav_speed_probe_periodic"

        private const val PREFS = "torcav_speed_probe"
        private const val KEY_QUEUE = "resultQueue"

        /** Bound the queue so an unopened app doesn't grow prefs forever. */
        private const val MAX_QUEUE = 48

        /** Per-request size; streams re-request until the run ends. */
        private const val CHUNK_BYTES = 25_000_000
        private const val DOWNLOAD_URL =
            "https://speed.cloudflare.com/__down?bytes=$CHUNK_BYTES"

        /** Same shape as the foreground test so both land on one trend line. */
        private const val STREAMS = 4

        /** Throughput is sampled per bucket; see [SpeedProbeEstimator]. */
        private const val BUCKET_MS = 200L

        /** Never stop before this, however steady the first buckets look. */
        private const val MIN_MS = 2_000L

        /** Hard stop when the speed never settles (busy Wi-Fi). */
        private const val MAX_MS = 6_000L

        /**
         * Hard cap on data per run. A gigabit line reaches it in under a
         * second — still four usable buckets — while typical home lines
         * settle long before it (≈ 30 MB at 100 Mbps).
         */
        private const val BYTE_BUDGET = 100_000_000L

        private const val LATENCY_URL = "https://speed.cloudflare.com/__down?bytes=0"

        /** Twice a day is plenty for a trend; don't allow tighter loops. */
        private const val MIN_INTERVAL_MS = 6L * 60L * 60_000L

        /** Guards the prefs queue: the worker appends while the app imports. */
        private val queueLock = Any()

        fun schedule(context: Context, intervalMs: Long) {
            val interval = intervalMs.coerceAtLeast(MIN_INTERVAL_MS)
            val constraints = Constraints.Builder()
                .setRequiredNetworkType(NetworkType.UNMETERED)
                .setRequiresBatteryNotLow(true)
                .build()
            WorkManager.getInstance(context).enqueueUniquePeriodicWork(
                UNIQUE_PERIODIC,
                ExistingPeriodicWorkPolicy.UPDATE,
                PeriodicWorkRequestBuilder<SpeedProbeWorker>(
                    interval,
                    TimeUnit.MILLISECONDS,
                ).setConstraints(constraints).build(),
            )
        }

        fun cancel(context: Context) {
            WorkManager.getInstance(context).cancelUniqueWork(UNIQUE_PERIODIC)
        }

        /** Drops every queued result ("delete all my data"). */
        fun wipeData(context: Context) = synchronized(queueLock) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().remove(KEY_QUEUE).commit()
        }

        /** The queued results as a JSON array string; the queue is kept. */
        fun peek(context: Context): String = synchronized(queueLock) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString(KEY_QUEUE, "[]") ?: "[]"
        }

        /**
         * Drops queued results recorded at or before [upToMs] — called once
         * the app has stored them. Later results stay for the next import.
         */
        fun ack(context: Context, upToMs: Long) = synchronized(queueLock) {
            val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            val array = try {
                JSONArray(prefs.getString(KEY_QUEUE, "[]") ?: "[]")
            } catch (_: Exception) {
                JSONArray()
            }
            val kept = JSONArray()
            for (i in 0 until array.length()) {
                val entry = array.optJSONObject(i) ?: continue
                if (entry.optLong("recordedAtMs", 0L) > upToMs) kept.put(entry)
            }
            prefs.edit().putString(KEY_QUEUE, kept.toString()).commit()
        }
    }

    override fun doWork(): Result {
        // Up to 100 MB in the middle of someone's match is the lag they
        // started the session against.
        if (PlaySessionService.isRunning()) return Result.success()
        try {
            val latencyMs = measureLatency()
            val downloadMbps = measureDownload()
            if (downloadMbps > 0) enqueueResult(latencyMs, downloadMbps)
        } catch (e: Exception) {
            // Best-effort evidence gathering; the next periodic run retries.
            Log.e(TAG, "Speed probe failed", e)
        }
        return Result.success()
    }

    /** Median of three zero-byte round-trips (TTFB-style latency). */
    private fun measureLatency(): Double {
        val samples = mutableListOf<Long>()
        repeat(3) {
            val start = System.nanoTime()
            try {
                val conn = URL(LATENCY_URL).openConnection() as HttpURLConnection
                conn.connectTimeout = 5_000
                conn.readTimeout = 5_000
                conn.inputStream.use { it.readBytes() }
                conn.disconnect()
                samples.add((System.nanoTime() - start) / 1_000_000)
            } catch (_: Exception) {
                // Skip the failed sample.
            }
        }
        if (samples.isEmpty()) return 0.0
        samples.sort()
        return samples[samples.size / 2].toDouble()
    }

    private fun measureDownload(): Double {
        val total = AtomicLong(0)
        val stop = AtomicBoolean(false)

        val workers = List(STREAMS) {
            Thread {
                val buffer = ByteArray(64 * 1024)
                try {
                    while (!stop.get()) {
                        val conn = URL(DOWNLOAD_URL).openConnection() as HttpURLConnection
                        conn.connectTimeout = 10_000
                        conn.readTimeout = 10_000
                        try {
                            conn.inputStream.use { input ->
                                while (!stop.get()) {
                                    val read = input.read(buffer)
                                    if (read < 0) break
                                    if (total.addAndGet(read.toLong()) >= BYTE_BUDGET) {
                                        stop.set(true)
                                    }
                                }
                            }
                        } finally {
                            conn.disconnect()
                        }
                    }
                } catch (e: Exception) {
                    Log.w(TAG, "Probe stream failed", e)
                }
            }.apply { start() }
        }

        // Sample throughput per bucket on this thread and decide when the
        // measurement has seen enough.
        val samples = mutableListOf<Double>()
        val start = System.nanoTime()
        var lastBytes = 0L
        var lastAt = start
        try {
            while (!stop.get()) {
                Thread.sleep(BUCKET_MS)
                val now = System.nanoTime()
                val bytes = total.get()
                samples.add(SpeedProbeEstimator.mbps(bytes - lastBytes, (now - lastAt) / 1_000_000))
                lastBytes = bytes
                lastAt = now

                val elapsedMs = (now - start) / 1_000_000
                val settled = elapsedMs >= MIN_MS &&
                    SpeedProbeEstimator.isStable(samples.drop(1))
                if (settled || elapsedMs >= MAX_MS || workers.none { it.isAlive }) {
                    stop.set(true)
                }
            }
        } catch (_: InterruptedException) {
            stop.set(true)
        }
        // The budget can end the run between two samples; count that tail.
        val tailMs = (System.nanoTime() - lastAt) / 1_000_000
        if (tailMs >= BUCKET_MS / 2) {
            samples.add(SpeedProbeEstimator.mbps(total.get() - lastBytes, tailMs))
        }
        workers.forEach { it.join(2_000) }

        return SpeedProbeEstimator.estimate(samples)
    }

    private fun enqueueResult(latencyMs: Double, downloadMbps: Double) = synchronized(queueLock) {
        val prefs = applicationContext.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val array = try {
            JSONArray(prefs.getString(KEY_QUEUE, "[]") ?: "[]")
        } catch (_: Exception) {
            JSONArray()
        }
        array.put(
            JSONObject().apply {
                put("recordedAtMs", System.currentTimeMillis())
                put("latencyMs", latencyMs)
                put("downloadMbps", downloadMbps)
                NetworkSignature.current(applicationContext)?.let { put("network", it) }
            },
        )
        val trimmed = if (array.length() > MAX_QUEUE) {
            JSONArray().also { out ->
                for (i in array.length() - MAX_QUEUE until array.length()) {
                    out.put(array.get(i))
                }
            }
        } else {
            array
        }
        prefs.edit().putString(KEY_QUEUE, trimmed.toString()).commit()
    }
}
