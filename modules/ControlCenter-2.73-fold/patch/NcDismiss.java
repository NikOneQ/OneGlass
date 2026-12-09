package dev.flexy.controlcenter;

import android.animation.ValueAnimator;
import android.view.View;

/**
 * Added by a local patch. Swiping a notification card sideways, after Glasmio's UIKit navigation release: the decision
 * projects the release (projected = offset + T*v, T the remaining 0.35 s) past min(187.5 pt, half the width), and the
 * card settles (away or back) on the interactive-release spring, 0.3 s with damping 0.85, carrying the finger's
 * speed. "Старые анимации": the module's 0.35 width / 900 pt/s rule and the 220/300 ms ease.
 */
final class NcDismiss {
    private static int decision = -1;
    private static float velocity;

    private NcDismiss() {
    }

    /** At the start of NotifCenter.release(item, offset, velocity), after NcFilter.swiped. */
    static void decide(View nc, float f, float v) {
        decision = -1;
        velocity = 0.0f;
        if (Motion.legacy) {
            return;
        }
        try {
            float w = nc.getWidth() > 0 ? nc.getWidth() : 1080.0f;
            float d = nc.getResources().getDisplayMetrics().density;
            float share = Math.abs(f) / w;
            float t = Motion.NAV_DURATION * (1.0f - Math.min(1.0f, share));
            float projected = f + t * v;
            float threshold = Math.min(Motion.NAV_COMMIT_PT * d, 0.5f * w);
            decision = Math.abs(projected) > threshold ? 1 : 0;
            velocity = v;
        } catch (Throwable th) {
            XLog.e("nc dismiss", th);
            decision = -1;
        }
    }

    /** The offset the module's own rule sees: 0 when the projection says "back". */
    static float offset(float f) {
        return decision == 0 ? 0.0f : f;
    }

    /** The velocity the module's own rule sees: huge in the projected direction when it says "away". */
    static float velocity(float f, float v) {
        if (decision == 1) {
            float s = Math.signum(f != 0.0f ? f : v);
            return s * 1.0e7f;
        }
        return decision == 0 ? 0.0f : v;
    }

    /** In NotifCenter.settle, after its duration/interpolator: the release spring instead. */
    static void anim(ValueAnimator anim, float start, float target) {
        float v = velocity;
        velocity = 0.0f;
        if (Motion.legacy) {
            return;
        }
        try {
            float dist = target - start;
            float vn = Math.abs(dist) > 0.5f ? Math.max(-40.0f, Math.min(40.0f, v / dist)) : 0.0f;
            Motion.spring(anim, Motion.NAV_RESPONSE, Motion.NAV_RELEASE_DAMPING, vn);
        } catch (Throwable th) {
            XLog.e("nc dismiss anim", th);
        }
    }
}
