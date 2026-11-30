package dev.flexy.controlcenter;

import android.content.Context;
import android.os.SystemClock;
import android.os.VibrationAttributes;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.view.HapticFeedbackConstants;
import android.view.View;

/**
 * The feel of the page column on the right: each time the finger (or a tap) brings another page
 * up, a light page turn.
 *
 * <p>2.41 asked View.performHapticFeedback(CLOCK_TICK), played as EFFECT_TEXTURE_TICK, and
 * 2.42 the vibrator's own EFFECT_TICK: on a Galaxy neither is felt. 2.43 played a 20 ms pulse at
 * 220 of 255, felt but far too strong. 2.44 turns a page: a soft swell of 38 ms that rises to 100
 * of 255 and fades (the page lifts, goes over and settles), about a sixth of 2.43's energy. It is
 * the emulation of something physical (USAGE_PHYSICAL_EMULATION): One UI's vibration intensity
 * still scales it. Without amplitude control, a single 8 ms tap.
 *
 * <p>2.45: the finger landing on the column turns a page at once too, on the page already shown
 * (the heart, as the panel opens) as well, so a swipe down the column starts with it. When that
 * touch also changes the page, the page's own turn right after it is the same one, not a second.
 */
final class PageTick {
    /** The page turn: how long each step lasts (ms) and how strong it is (of 255). */
    static final long[] TURN_MS = {6L, 6L, 8L, 8L, 10L};
    static final int[] TURN_AMPLITUDE = {40, 75, 100, 60, 25};
    /** Where the strength cannot be set: one short tap. */
    static final long TAP_MS = 8L;
    /** A second turn this soon after the last one belongs to the same touch. */
    static final long SAME_TOUCH_MS = 30L;

    private static final VibrationAttributes PHYSICAL =
            VibrationAttributes.createForUsage(VibrationAttributes.USAGE_PHYSICAL_EMULATION);
    private static Vibrator vibrator;
    private static VibrationEffect effect;
    private static boolean prepared;
    private static boolean failed;
    private static long lastTurn = -SAME_TOUCH_MS;

    private PageTick() {
    }

    static void tick(View view) {
        long now = SystemClock.uptimeMillis();
        if (now - lastTurn < SAME_TOUCH_MS) return;
        lastTurn = now;
        if (!prepared) {
            prepared = true;
            try {
                prepare(view.getContext());
            } catch (Throwable t) {
                XLog.e("page tick: no vibrator", t);
            }
        }
        Vibrator v = vibrator;
        VibrationEffect e = effect;
        if (v != null && e != null) {
            try {
                v.vibrate(e, PHYSICAL);
                return;
            } catch (Throwable t) {
                if (!failed) {
                    failed = true;
                    XLog.e("page tick: vibrate failed, the view's haptic instead", t);
                }
            }
        }
        try {
            view.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
        } catch (Throwable ignored) {
            // No haptic then.
        }
    }

    private static void prepare(Context context) {
        Vibrator v = null;
        VibratorManager manager = context.getSystemService(VibratorManager.class);
        if (manager != null) v = manager.getDefaultVibrator();
        if (v == null) v = context.getSystemService(Vibrator.class);
        if (v == null || !v.hasVibrator()) {
            XLog.i("page tick: no vibrator, the view's haptic instead");
            return;
        }
        String what;
        if (v.hasAmplitudeControl()) {
            effect = VibrationEffect.createWaveform(TURN_MS, TURN_AMPLITUDE, -1);
            what = "page turn, 38 ms rising to 100";
        } else {
            effect = VibrationEffect.createOneShot(TAP_MS, VibrationEffect.DEFAULT_AMPLITUDE);
            what = TAP_MS + " ms tap (no amplitude control)";
        }
        vibrator = v;
        XLog.i("page tick: " + what + ", physical emulation");
    }
}
