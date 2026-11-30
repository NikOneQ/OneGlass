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
 * another page up.
 *
 * <p>2.41 asked View.performHapticFeedback(CLOCK_TICK), which Android plays as
 * EFFECT_TEXTURE_TICK, a texture meant to be barely felt. 2.42 asked the vibrator for its own
 * EFFECT_TICK where it said it had one: on a Galaxy that is as faint, nothing was felt. 2.43
 * plays a short, strong pulse instead (20 ms at 220 of 255 where the amplitude can be set), as
 * the emulation of a physical detent (USAGE_PHYSICAL_EMULATION), the way a dial clicks under
 * the finger: One UI's vibration intensity still scales it.
 */
final class PageTick {
    static final long PULSE_MS = 20L;
    static final int PULSE_AMPLITUDE = 220;

    private static final VibrationAttributes DETENT =
            VibrationAttributes.createForUsage(VibrationAttributes.USAGE_PHYSICAL_EMULATION);
    private static Vibrator vibrator;
    private static VibrationEffect effect;
    private static boolean prepared;
    private static boolean failed;

    private PageTick() {
    }

    static void tick(View view) {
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
                v.vibrate(e, DETENT);
                return;
            } catch (Throwable t) {
                if (!failed) {
                    failed = true;
                    XLog.e("page tick: vibrate failed, the view's haptic instead", t);
                }
            }
        }
        try {
            view.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY);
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
        boolean amplitude = v.hasAmplitudeControl();
        effect = VibrationEffect.createOneShot(PULSE_MS,
                amplitude ? PULSE_AMPLITUDE : VibrationEffect.DEFAULT_AMPLITUDE);
        vibrator = v;
        XLog.i("page tick: " + PULSE_MS + " ms" + (amplitude ? " at " + PULSE_AMPLITUDE : "")
                + ", physical emulation");
    }
}
