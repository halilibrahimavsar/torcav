package dev.halilibrahim.torcav

import android.app.Activity
import android.app.PendingIntent
import android.app.PictureInPictureParams
import android.app.RemoteAction
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.RippleDrawable
import android.graphics.drawable.Icon
import android.os.Build
import android.os.Bundle
import android.util.Log
import android.util.Rational
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

/**
 * The live ping, small, over the game (picture-in-picture).
 *
 * Not decoration: from Android 14 the system keeps the Wi-Fi radio awake for
 * an app only while that app shows something, so closing this window also
 * ends that part of the session. Tapping it open gives the numbers and
 * "Finish". Native rather than Flutter: a second engine for one line of
 * text would cost the game memory.
 */
class PingHudActivity : Activity() {
    companion object {
        private const val TAG = "TorcavHud"
        private const val EXTRA_FLOAT = "float"

        /** Opens as the floating window, then brings the session's app up. */
        fun floating(context: Context): Intent = expanded(context).putExtra(EXTRA_FLOAT, true)

        fun expanded(context: Context): Intent =
            Intent(context, PingHudActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)

        fun canFloat(context: Context): Boolean =
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
                context.packageManager.hasSystemFeature(PackageManager.FEATURE_PICTURE_IN_PICTURE)
    }

    private lateinit var ping: TextView
    private lateinit var status: TextView
    private lateinit var dot: View
    private lateinit var buttons: View
    private var floatNext = false

    private val listener: (PlaySessionState?) -> Unit = { state ->
        if (state == null) finishAndRemoveTask() else show(state)
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (PlaySessionBus.state == null) {
            finishAndRemoveTask()
            return
        }
        setContentView(buildView())
        floatNext = savedInstanceState == null && intent.getBooleanExtra(EXTRA_FLOAT, false)
        PlaySessionBus.listen(listener)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        floatNext = intent.getBooleanExtra(EXTRA_FLOAT, false)
    }

    override fun onStart() {
        super.onStart()
        PlaySessionBus.hudVisible = true
    }

    override fun onResume() {
        super.onResume()
        if (floatNext) {
            floatNext = false
            backToApp()
        }
    }

    override fun onStop() {
        PlaySessionBus.hudVisible = false
        super.onStop()
    }

    override fun onDestroy() {
        PlaySessionBus.unlisten(listener)
        super.onDestroy()
    }

    override fun onUserLeaveHint() {
        // Home or another app from the full view: keep floating.
        if (PlaySessionBus.state != null) shrink()
    }

    override fun onPictureInPictureModeChanged(floating: Boolean, newConfig: Configuration) {
        super.onPictureInPictureModeChanged(floating, newConfig)
        layoutFor(floating)
    }

    /** Shrinks to the floating window and opens the session's app behind it. */
    private fun backToApp() {
        shrink()
        val target = PlaySessionBus.state?.focusPackage
            ?.let { packageManager.getLaunchIntentForPackage(it) } ?: return
        try {
            startActivity(target.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        } catch (e: Exception) {
            Log.w(TAG, "Could not open the session's app", e)
        }
    }

    private fun shrink() {
        if (!canFloat(this) || Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val stop = PendingIntent.getService(
            this, 2,
            Intent(this, PlaySessionService::class.java).apply { action = PlaySessionService.ACTION_STOP },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val finish = PlaySessionBus.s("finish", "Finish")
        try {
            layoutFor(floating = true)
            enterPictureInPictureMode(
                PictureInPictureParams.Builder()
                    .setAspectRatio(Rational(21, 9))
                    .setActions(
                        listOf(
                            RemoteAction(
                                Icon.createWithResource(this, android.R.drawable.ic_menu_close_clear_cancel),
                                finish, finish, stop,
                            ),
                        ),
                    )
                    .build(),
            )
        } catch (e: Exception) {
            // Switched off for Torcav in system settings.
            Log.w(TAG, "No floating window", e)
            layoutFor(floating = false)
        }
    }

    // ── View ────────────────────────────────────────────────────────────

    private fun show(state: PlaySessionState) {
        ping.text = PlaySessionText.headline(state)
        val trouble = PlaySessionText.trouble(state)
        status.text = trouble ?: PlaySessionBus.s("steady", "Steady")
        val color = when {
            state.offline -> 0xFFE57373.toInt()
            trouble != null -> 0xFFE0A23C.toInt()
            else -> 0xFF4CC38A.toInt()
        }
        (dot.background as GradientDrawable).setColor(color)
    }

    private fun buildView(): View {
        window.statusBarColor = GROUND
        window.navigationBarColor = GROUND
        ping = TextView(this).apply {
            setTextColor(Color.WHITE)
            typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
            maxLines = 1
        }
        dot = View(this).apply {
            background = GradientDrawable().apply { shape = GradientDrawable.OVAL }
        }
        status = TextView(this).apply {
            setTextColor(0xFFB6BDC8.toInt())
            maxLines = 1
        }
        val line = LinearLayout(this).apply {
            gravity = Gravity.CENTER
            addView(dot, LinearLayout.LayoutParams(dp(8), dp(8)).apply { marginEnd = dp(6) })
            addView(status)
        }
        buttons = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(32), dp(32), dp(32), 0)
            val back = PlaySessionBus.s("backTo", "Back to {app}")
                .replace("{app}", PlaySessionBus.state?.focusLabel.orEmpty())
            addView(button(back, filled = true) { backToApp() }, buttonSpace())
            addView(
                button(PlaySessionBus.s("finish", "Finish"), filled = false) {
                    PlaySessionService.stop(this@PingHudActivity)
                },
                buttonSpace(),
            )
        }
        return LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setBackgroundColor(GROUND)
            addView(ping.apply { gravity = Gravity.CENTER })
            addView(line)
            addView(buttons, LinearLayout.LayoutParams(-1, -2))
        }.also { layoutFor(floating = false) }
    }

    private fun layoutFor(floating: Boolean) {
        if (!::ping.isInitialized) return
        ping.setTextSize(TypedValue.COMPLEX_UNIT_DIP, if (floating) 24f else 64f)
        status.setTextSize(TypedValue.COMPLEX_UNIT_DIP, if (floating) 12f else 18f)
        buttons.visibility = if (floating) View.GONE else View.VISIBLE
    }

    private fun buttonSpace() =
        LinearLayout.LayoutParams(-1, -2).apply { topMargin = dp(12) }

    /** The app's own button shapes; this window is outside Flutter. */
    private fun button(label: String, filled: Boolean, onClick: () -> Unit) = Button(this).apply {
        text = label
        isAllCaps = false
        minHeight = dp(52)
        stateListAnimator = null
        setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
        setTextColor(if (filled) GROUND else ACCENT)
        val shape = GradientDrawable().apply {
            cornerRadius = dp(16).toFloat()
            if (filled) setColor(ACCENT) else setStroke(dp(1), OUTLINE)
        }
        background = RippleDrawable(ColorStateList.valueOf(0x33FFFFFF), shape, null)
        setOnClickListener { onClick() }
    }

    private fun dp(value: Int) = (value * resources.displayMetrics.density).toInt()

    private val GROUND = 0xFF10141B.toInt()
    private val ACCENT = 0xFF8AA5FF.toInt()
    private val OUTLINE = 0xFF3A4354.toInt()
}
