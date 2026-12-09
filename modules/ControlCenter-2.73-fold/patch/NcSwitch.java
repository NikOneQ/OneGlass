package dev.flexy.controlcenter;

import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;

/**
 * Added by a local patch. A horizontal swipe outside the cards in the notification center (either way) goes to the
 * quick settings: this starts One UI's slide with a short synthetic drag to the left and hands it to PanelSpring with
 * a flick, so it springs over (One UI itself only slides that way, and passing the real touch on made One UI collapse
 * the shade, as a tap on empty space).
 */
final class NcSwitch {
    private NcSwitch() {
    }

    /** On big screens (the Fold's inner screen): no side slide — One UI switches at once and the Control Center
     *  plays its own opening (rows in from the top, as the notifications' cards do). */
    static boolean dropToQs() {
        View cc = ControlCenter.current();
        if (cc == null || !NcLayout.bigScreen(cc)) {
            return false;
        }
        NcLayout.restoreNow();
        dropPending = true;
        PanelSwitch.jumpTo(0);
        return true;
    }

    static boolean dropPending;
    private static long replayUntil;

    /** SystemBlur.dimDrive: full while the Control Center replays its opening after the switch (its dim started
     *  from 0 with the opening: a light frame). */
    static boolean replaying() {
        return android.os.SystemClock.uptimeMillis() < replayUntil;
    }

    /** NcLayout.onSplit at the quick settings: replays the Control Center's opening (expansion 0 → 1). */
    static void replayOpen() {
        if (!dropPending) {
            return;
        }
        dropPending = false;
        replayUntil = android.os.SystemClock.uptimeMillis() + 700L;
        final CCView cc = ControlCenter.current();
        if (cc == null) {
            return;
        }
        // the rows drop in one by one from the top, as the notifications' cards do
        RowDrop.start();
    }

    static void toQs(View view) {
        if (dropToQs()) {
            return;
        }
        NcLayout.restoreNow();
        try {
            if (PanelSpring.running()) {
                return;
            }
            int w = view.getRootView().getWidth();
            int h = view.getRootView().getHeight();
            if (w <= 0 || h <= 0 || !PanelSwitch.canSlide()) {
                PanelSwitch.jumpTo(0);
                return;
            }
            float[] at = new float[2];
            PanelSwitch.safePoint(h * 0.5f, w, h, at);
            float x0 = Math.min(w - 1.0f, at[0] + w * 0.3f);
            long now = SystemClock.uptimeMillis();
            if (!PanelSwitch.begin(now, now, x0, at[1])) {
                PanelSwitch.jumpTo(0);
                return;
            }
            boolean taken = false;
            float x = x0;
            for (int i = 1; i <= 10 && !taken; i++) {
                x = x0 - w * 0.03f * i;
                MotionEvent move = MotionEvent.obtain(now, now + i * 8L, MotionEvent.ACTION_MOVE, x, at[1], 0);
                try {
                    taken = PanelSwitch.intercept(move, 0.0f, 0.0f);
                } finally {
                    move.recycle();
                }
            }
            if (!taken) {
                PanelSwitch.cancel(false, x, at[1]);
                // One UI's tablet layout (pop-over, the Fold's inner screen) never intercepts a horizontal drag
                // that starts in the notifications: drive its slide ourselves, frame by frame, like a finger.
                if (!driveSlide()) {
                    PanelSwitch.jumpTo(0);
                }
                return;
            }
            PanelSpring.dropIn();
            PanelSpring.releaseProgrammatic(x, at[1], -2.6f * w, w);
        } catch (Throwable th) {
            XLog.e("nc switch", th);
            PanelSwitch.jumpTo(0);
        }
    }

    private static android.animation.ValueAnimator drive;

    /** One UI's split helper set up to be slid by hand from the notifications: {helper, slide, LEFT, max}, or null. */
    static Object[] slider() {
        try {
            java.lang.reflect.Method hm = PanelSwitch.class.getDeclaredMethod("helper");
            hm.setAccessible(true);
            Object helper = hm.invoke(null);
            if (helper == null) {
                return null;
            }
            Class<?> hc = helper.getClass();
            Class<?> dir = Class.forName("com.android.systemui.shade.PanelSlideEventHandler$Direction", false,
                hc.getClassLoader());
            @SuppressWarnings({"unchecked", "rawtypes"})
            Object left = Enum.valueOf((Class) dir, "LEFT");
            java.lang.reflect.Method slide = hc.getMethod("slide", float.class, dir, boolean.class);
            float max = ((Number) hc.getMethod("getMaxSlideDistance").invoke(helper)).floatValue();
            java.lang.reflect.Field cur = hc.getDeclaredField("currentState");
            cur.setAccessible(true);
            java.lang.reflect.Field onDown = hc.getDeclaredField("stateOnDown");
            onDown.setAccessible(true);
            int state = cur.getInt(helper);
            if (max <= 0.0f || state != 1) {
                return null;
            }
            onDown.setInt(helper, state);
            if (drive != null) {
                drive.cancel();
                drive = null;
            }
            return new Object[] {helper, slide, left, max};
        } catch (Throwable th) {
            XLog.e("nc switch slider", th);
            return null;
        }
    }

    /** Slides to px toward the quick settings (0 .. max). */
    static void slideTo(Object[] s, float px, boolean tracking) {
        try {
            float max = (Float) s[3];
            ((java.lang.reflect.Method) s[1]).invoke(s[0], -Math.max(0.0f, Math.min(max, px)), s[2], tracking);
        } catch (Throwable th) {
            XLog.e("nc switch slide", th);
        }
    }

    /** Animates from px to the quick settings (commit) or back to the notifications. */
    static void finish(final Object[] s, final float from, final boolean commit, float velocity) {
        final float max = (Float) s[3];
        final float to = commit ? max : 0.0f;
        if (drive != null) {
            drive.cancel();
        }
        float dist = Math.abs(to - from) / Math.max(1.0f, max);
        drive = android.animation.ValueAnimator.ofFloat(from, to);
        drive.setDuration(Math.max(140L, Math.round(380.0 * Math.sqrt(dist))));
        drive.setInterpolator(new android.view.animation.PathInterpolator(0.2f, 0.0f, 0.2f, 1.0f));
        drive.addUpdateListener(a -> slideTo(s, (Float) a.getAnimatedValue(), a.getAnimatedFraction() < 1.0f));
        drive.start();
    }

    /** Slides One UI's split helper from the notifications to the quick settings over ~0.4 s (no finger). */
    static boolean driveSlide() {
        Object[] s = slider();
        if (s == null) {
            return false;
        }
        PanelSpring.dropIn();
        finish(s, 0.0f, true, 0.0f);
        return true;
    }

    /** Diagnostics: the split helper's slide state. */
    static String helperState() {
        try {
            java.lang.reflect.Method hm = PanelSwitch.class.getDeclaredMethod("helper");
            hm.setAccessible(true);
            Object h = hm.invoke(null);
            if (h == null) {
                return "no helper";
            }
            StringBuilder b = new StringBuilder();
            for (String n : new String[] {"currentState", "stateOnDown", "stateToChange", "draggedFraction", "onceOverSlide", "overSlideAmount"}) {
                try {
                    java.lang.reflect.Field f = h.getClass().getDeclaredField(n);
                    f.setAccessible(true);
                    b.append(n).append('=').append(f.get(h)).append(' ');
                } catch (Throwable ignored) {
                    b.append(n).append("=? ");
                }
            }
            b.append("drive=").append(drive != null && drive.isRunning());
            return b.toString();
        } catch (Throwable th) {
            return "helper state: " + th;
        }
    }
}
