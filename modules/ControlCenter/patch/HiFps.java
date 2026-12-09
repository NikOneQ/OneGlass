package dev.flexy.controlcenter;

import android.view.Display;
import android.view.View;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * 3.09. Animations at the screen's top refresh rate (120 Hz on the Fold): System UI's windows run at what One UI votes
 * for them (often 60 Hz) unless a view asks for more. A view that draws an animation frame (or follows a finger)
 * asks for the display's peak rate (View.setRequestedFrameRate, Android 15+), and the request is dropped 250 ms
 * after its last frame, so a still panel costs nothing. As CCView.boostFrameRate does for the Control Center.
 */
final class HiFps {
    private static final long HOLD_MS = 250L;
    private static final Map<View, Runnable> OFF = new WeakHashMap<>();
    private static final Map<View, Long> LAST = new WeakHashMap<>();
    private static boolean broken;

    private HiFps() {
    }

    /** This frame of {@code v} is part of an animation (or a finger is moving it). */
    static void on(final View v) {
        if (broken || v == null) {
            return;
        }
        try {
            long now = android.os.SystemClock.uptimeMillis();
            Long last = LAST.get(v);
            LAST.put(v, now);
            Runnable off = OFF.get(v);
            if (off == null) {
                if (v.getRequestedFrameRate() >= peak(v) - 0.5f) {
                    // the view already asks for it itself (CCView.boostFrameRate): its own request, left alone
                    LAST.remove(v);
                    return;
                }
                v.setRequestedFrameRate(peak(v));
                off = new Runnable() {
                    @Override
                    public void run() {
                        Long l = LAST.get(v);
                        long idle = android.os.SystemClock.uptimeMillis() - (l != null ? l : 0L);
                        if (idle < HOLD_MS) {
                            v.postDelayed(this, HOLD_MS - idle);
                            return;
                        }
                        OFF.remove(v);
                        try {
                            v.setRequestedFrameRate(View.REQUESTED_FRAME_RATE_CATEGORY_DEFAULT);
                        } catch (Throwable t) {
                            broken = true;
                        }
                    }
                };
                OFF.put(v, off);
                v.postDelayed(off, HOLD_MS);
            } else if (last == null) {
                v.setRequestedFrameRate(peak(v));
            }
        } catch (Throwable t) {
            broken = true; // before Android 15: no per-view frame rate
        }
    }

    private static float peak(View v) {
        float hz = 120f;
        try {
            Display d = v.getDisplay();
            if (d != null) {
                float max = 0f;
                for (Display.Mode m : d.getSupportedModes()) {
                    max = Math.max(max, m.getRefreshRate());
                }
                if (max > 0f) hz = max;
            }
        } catch (Throwable ignored) {
            // the default
        }
        return hz;
    }
}
