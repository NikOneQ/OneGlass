package dev.flexy.controlcenter;

import android.os.SystemClock;
import android.view.Choreographer;

/**
 * Fold switch (FoldPrefs). Going from the notifications to the quick settings (NcSwitch, NcFollow), the Control
 * Center's tiles fall in from above and spring down, like the notification center's cards.
 */
final class TileDrop {
    private TileDrop() {
    }

    /**
     * Going to the quick settings: the tiles fall in from above and spring down into place while fading in, like the
     * notification center's cards. Uses the Control Center's own page springs (pageDy offsets the page, pageZ scales
     * it, pageZa is its alpha), which its draw loop steps.
     */
    /**
     * Driven frame by frame with the notification center's own card motion (NotifCenter.paint: t ms since shown, the
     * first row starting at 102.5 ms; drop spring(t, 0.7, 15.5) x 49.8 pt, zoom spring(t, 0.85, 9.25) x 0.111 + 1,
     * fade 1 - exp(-(t - 27) / 27)), written into the Control Center's page springs with snap() so its own stepping
     * leaves them alone.
     */
    static void dropIn() {
        if (FoldPrefs.swipe) {
            return; // 3.09: the rows come down with the slide itself (RowDrop.slide)
        }
        try {
            final CCView cc = ControlCenter.current();
            if (cc == null || cc.getHeight() <= 0) {
                return;
            }
            final Glass.Spring dy = spring(cc, "pageDy");
            final Glass.Spring za = spring(cc, "pageZa");
            final Glass.Spring z = spring(cc, "pageZ");
            final long start = SystemClock.uptimeMillis();
            final boolean still = Motion.reduced(); // Reduce Motion: fade only
            final float drop = still ? 0.0f : 85.0f * cc.pt(); // the cards fall 49.8 pt; more here, the tiles move with the panel at first
            Choreographer.FrameCallback frame = new Choreographer.FrameCallback() {
                @Override
                public void doFrame(long frameTimeNanos) {
                    try {
                        // No first-row delay (the cards wait 102.5 ms): the tiles slide in with the panel while they fall.
                        float t = (SystemClock.uptimeMillis() - start) - Motion.tileDelay();
                        boolean end = t >= 1100.0f;
                        float alpha = t <= 27.0f ? 0.0f : 1.0f - (float) Math.exp(-(t - 27.0f) / 27.0f);
                        dy.snap(end ? 0.0f : ncSpring(t, 0.7f, 15.5f) * drop);
                        z.snap(end || still ? 1.0f : ncSpring(t, 0.85f, 9.25f) * 0.15f + 1.0f);
                        za.snap(end ? 1.0f : alpha);
                        cc.invalidate();
                        if (!end) {
                            Choreographer.getInstance().postFrameCallback(this);
                        }
                    } catch (Throwable th) {
                        XLog.e("tiles drop frame", th);
                    }
                }
            };
            frame.doFrame(0L);
        } catch (Throwable th) {
            XLog.e("tiles drop in", th);
        }
    }

    /** NotifCenter.spring: -1 at t <= 0, then a damped spring settling at 0 (t in ms, w in rad/s). */
    private static float ncSpring(float t, float zeta, float w) {
        if (t <= 0.0f) {
            return -1.0f;
        }
        double s = t / 1000.0;
        double wd = w * Math.sqrt(1.0 - zeta * zeta);
        return (float) (-Math.exp(-zeta * w * s) * (Math.cos(wd * s) + (zeta * w / wd) * Math.sin(wd * s)));
    }

    private static Glass.Spring spring(CCView cc, String name) throws Exception {
        java.lang.reflect.Field f = CCView.class.getDeclaredField(name);
        f.setAccessible(true);
        return (Glass.Spring) f.get(cc);
    }
}
