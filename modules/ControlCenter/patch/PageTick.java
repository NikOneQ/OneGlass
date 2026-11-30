package dev.flexy.controlcenter;

import android.content.Context;
import android.os.VibrationAttributes;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.view.HapticFeedbackConstants;
import android.view.View;

/**
 * The tick of the page column on the right, as iOS's: each time the finger (or a tap) brings
 * another page up. Before, CCView asked View.performHapticFeedback(CLOCK_TICK), which Android
 * plays as EFFECT_TEXTURE_TICK, a texture meant to be barely felt: on One UI nothing is felt.
 * The vibrator is asked directly instead, for the HAL's own tick where it says it has one, else
 * a short pulse. It is touch feedback (USAGE_TOUCH), so One UI's touch vibration setting and
 * intensity still apply.
 */
final class PageTick {
    /** The pulse where the vibrator has no tick of its own: short and crisp. */
    static final long PULSE_MS = 15L;
    static final int PULSE_AMPLITUDE = 170;

    private static final VibrationAttributes TOUCH =
            VibrationAttributes.createForUsage(VibrationAttributes.USAGE_TOUCH);
    private static Vibrator vibrator;
    private static VibrationEffect effect;
    private static boolean prepared;

    private PageTick() {
    }

    static void tick(View view) {
        try {
            if (!prepared) {
                prepared = true;
                prepare(view.getContext());
            }
            if (vibrator != null && effect != null) {
                vibrator.vibrate(effect, TOUCH);
                return;
            }
        } catch (Throwable ignored) {
            // The old haptic below.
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
        if (v == null || !v.hasVibrator()) return;
        String what;
        if (v.areAllEffectsSupported(VibrationEffect.EFFECT_TICK)
                == Vibrator.VIBRATION_EFFECT_SUPPORT_YES) {
            effect = VibrationEffect.createPredefined(VibrationEffect.EFFECT_TICK);
            what = "the vibrator's tick";
        } else if (v.hasAmplitudeControl()) {
            effect = VibrationEffect.createOneShot(PULSE_MS, PULSE_AMPLITUDE);
            what = PULSE_MS + " ms at " + PULSE_AMPLITUDE;
        } else {
            effect = VibrationEffect.createOneShot(PULSE_MS, VibrationEffect.DEFAULT_AMPLITUDE);
            what = PULSE_MS + " ms";
        }
        vibrator = v;
        XLog.i("page tick: " + what);
    }
}
