package dev.flexy.controlcenter;

import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;

/**
 * Added by a local patch. A horizontal swipe in the notification center toward the quick settings follows the
 * finger, as the swipe back from the quick settings does: the finger goes to One UI's split helper (PanelSwitch /
 * PanelSpring, the same release decision); where the helper won't take it (the Fold's inner screen, tablet layout)
 * the helper's slide is moved by the finger directly and finished by NcSwitch.finish.
 */
final class NcFollow {
    private static boolean active;
    private static boolean taken;
    /** The touch drives FingerSwitch (big screens). */
    private static boolean drop;
    private static Object[] slider;
    private static float offX;
    private static float offY;
    private static float startX;
    private static VelocityTracker vt;
    private static final float[] RX = new float[6];
    private static final long[] RT = new long[6];
    private static int samples;

    private NcFollow() {
    }

    /** At the horizontal decision in NotifCenter.onTouchEvent (instead of NcSwitch.toQs). */
    static void start(View nc, MotionEvent e) {
        try {
            float downX = field(nc, "downX");
            float downY = field(nc, "downY");
            boolean towardQs = (e.getX() - downX) * PanelSwitch.sign() < 0.0f;
            if (FingerSwitch.startToQs(nc, e, e.getX() - downX)) {
                // big screens: the quick settings' rows drop in with the finger (either way)
                active = true;
                drop = true;
                taken = false;
                slider = null;
                return;
            }
            if (towardQs && NcSwitch.dropToQs()) {
                // big screens: no side slide; the quick settings open row by row from the top
                return;
            }
            if (!towardQs || PanelSpring.running()) {
                NcSwitch.toQs(nc);
                return;
            }
            offsets(nc, e);
            NcLayout.restoreNow();
            active = true;
            taken = false;
            slider = null;
            startX = e.getRawX() - (e.getX() - downX);
            samples = 0;
            if (vt != null) {
                vt.recycle();
            }
            vt = VelocityTracker.obtain();
            vt.addMovement(e);
            // NotifCenter's own coordinates move with the panel while One UI slides it: the window's are used.
            float wx = downX + (e.getRawX() - e.getX());
            float wy = downY + (e.getRawY() - e.getY());
            int[] win = new int[2];
            nc.getRootView().getLocationOnScreen(win);
            if (PanelSwitch.canSlide() && PanelSwitch.begin(e.getDownTime(), e.getEventTime(), wx - win[0], wy - win[1])) {
                taken = PanelSwitch.intercept(e, offX, offY);
            }
            if (!taken) {
                slider = NcSwitch.slider();
            }
            if (taken || slider != null) {
                PanelSpring.dropIn();
            } else {
                active = false;
                NcSwitch.toQs(nc);
            }
        } catch (Throwable th) {
            XLog.e("nc follow", th);
            active = false;
            NcSwitch.toQs(nc);
        }
    }

    /** First in NotifCenter.onTouchEvent: true while a follow owns the touch. */
    static boolean touch(View nc, MotionEvent e) {
        if (!active) {
            return false;
        }
        int action = e.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            // A new touch: whatever the last one left behind is over.
            reset();
            return false;
        }
        boolean end = action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL;
        if (drop) {
            try {
                FingerSwitch.touch(e);
            } catch (Throwable th) {
                XLog.e("nc follow drop", th);
            }
            if (end) {
                reset();
            }
            return true;
        }
        try {
            if (vt != null) {
                vt.addMovement(e);
            }
            offsets(nc, e);
            if (taken) {
                PanelSpring.touch(e, offX, offY);
            } else if (slider != null) {
                // One UI's tablet (pop-over) slide hides the notifications in its first half and brings the
                // quick settings in over the second: the finger drives the second half, so they come in with it.
                float max = (Float) slider[3];
                float px = Math.max(0.0f, (startX - e.getRawX()) * PanelSwitch.sign());
                RX[samples % RX.length] = e.getRawX();
                RT[samples % RT.length] = e.getEventTime();
                samples++;
                float eff = px > 0.0f ? 0.5f * max + 0.5f * max * Math.min(1.0f, px / travel(nc)) : 0.0f;
                if (!end) {
                    NcSwitch.slideTo(slider, eff, true);
                } else {
                    float v = rawVelocity() * PanelSwitch.sign();
                    float density = nc.getResources().getDisplayMetrics().density;
                    float threshold = 110.0f * density;
                    float w = nc.getRootView().getWidth();
                    boolean commit = action == MotionEvent.ACTION_UP
                        && (px > threshold ? v > -0.3f * w : v > 0.4f * w);
                    NcSwitch.finish(slider, eff, commit, v);
                }
            } else if (action == MotionEvent.ACTION_MOVE && PanelSwitch.intercept(e, offX, offY)) {
                taken = true;
            }
        } catch (Throwable th) {
            XLog.e("nc follow touch", th);
        }
        if (end) {
            reset();
        }
        return true;
    }

    private static void reset() {
        active = false;
        drop = false;
        slider = null;
        if (vt != null) {
            vt.recycle();
            vt = null;
        }
    }

    /** First in NotifCenter.route (the shade window's dispatchTouchEvent): while a follow runs it gets the touch
     *  even after One UI hid the notification center mid-drag (else the lift never arrived and the follow stayed
     *  stuck, eating the next swipes). */
    static boolean route(View window, MotionEvent e) {
        if (!active) {
            return false;
        }
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
            reset();
            return false;
        }
        View nc = notifCenter();
        if (nc == null) {
            reset();
            return false;
        }
        MotionEvent c = MotionEvent.obtain(e);
        try {
            int[] w = new int[2];
            int[] n = new int[2];
            window.getLocationOnScreen(w);
            nc.getLocationOnScreen(n);
            c.offsetLocation(w[0] - n[0], w[1] - n[1]);
            return touch(nc, c);
        } finally {
            c.recycle();
        }
    }

    private static View notifCenter() {
        try {
            java.lang.reflect.Field f = Class.forName("dev.flexy.controlcenter.NotifCenter").getDeclaredField("self");
            f.setAccessible(true);
            Object ref = f.get(null);
            return ref == null ? null : (View) ((java.lang.ref.WeakReference<?>) ref).get();
        } catch (Throwable th) {
            return null;
        }
    }

    private static float field(View nc, String name) throws Exception {
        java.lang.reflect.Field f = nc.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.getFloat(nc);
    }

    /** dx/dy that take the event's NotifCenter coordinates to the shade window's (raw minus the window's origin). */
    private static void offsets(View nc, MotionEvent e) {
        int[] win = new int[2];
        nc.getRootView().getLocationOnScreen(win);
        offX = e.getRawX() - win[0] - e.getX();
        offY = e.getRawY() - win[1] - e.getY();
    }

    /** Finger speed toward the quick settings (px/s, positive = toward them) over the last ~100 ms, raw x. */
    private static float rawVelocity() {
        int n = Math.min(samples, RX.length);
        if (n < 2) {
            return 0.0f;
        }
        int last = (samples - 1) % RX.length;
        int first = last;
        for (int k = 1; k < n; k++) {
            int i = (samples - 1 - k) % RX.length;
            first = i;
            if (RT[last] - RT[i] >= 100L) {
                break;
            }
        }
        long dt = RT[last] - RT[first];
        return dt <= 0 ? 0.0f : (RX[first] - RX[last]) * 1000.0f / dt;
    }

    /** How far the quick settings column travels in: from the screen's right edge to its left edge (px). */
    private static float travel(View nc) {
        float w = nc.getRootView().getWidth();
        try {
            View cc = ControlCenter.current();
            if (cc != null) {
                java.lang.reflect.Field f = cc.getClass().getDeclaredField("frameX");
                f.setAccessible(true);
                int[] at = new int[2];
                cc.getLocationOnScreen(at);
                float t = w - (at[0] + f.getFloat(cc));
                if (t > 100.0f) {
                    return t;
                }
            }
        } catch (Throwable th) {
            // the fallback below
        }
        return w * 0.5f;
    }
}
