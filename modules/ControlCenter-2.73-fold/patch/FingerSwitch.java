package dev.flexy.controlcenter;

import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;

/**
 * Added by a local patch. Big screens (the Fold's inner screen), both notification layouts: the switch between the
 * notification center and the Control Center follows the finger. The panel coming in plays its own entrance (the
 * Control Center's rows: RowDrop; the notifications' cards: NotifCenter's clock t) and the panel going out plays
 * its entrance backwards, both at the finger's progress (0..1 over TRAVEL of the screen width); let go, the switch
 * runs on (or back) at the entrance's own speed, faster after a flick. Both panels are drawn together meanwhile: the
 * notification center stays shown in the quick settings' state (ncUpdate) and draws only its cards (cardsOnly), the
 * Control Center keeps its dim.
 *  - notifications → quick settings: One UI switches to the quick settings at the start (the Control Center draws
 *    only there); let go short, it switches back.
 *  - quick settings → notifications: One UI stays on the quick settings until the end and switches at the end.
 */
final class FingerSwitch {
    static final int NONE = 0;
    static final int TO_QS = 1;
    static final int TO_NC = 2;
    /** Entrance time the progress maps to (ms of the entrances' clocks; the springs have settled by then). */
    static final float SPAN = 700.0f;
    private static final float NC_END = 1100.0f;
    /** Entrance time the panel going out starts from (backwards to 0): the visible part of the entrance. */
    private static final float OUT_SPAN = 450.0f;
    /** The panel going out leaves over the first HALF of the way, the one coming in arrives over the rest: they
     *  never show together (full-width cards over the tiles were a mess). */
    private static final float HALF = 0.5f;
    private static final float TRAVEL = 0.42f;

    private static int dir;
    private static boolean tracking;
    private static boolean commit;
    private static boolean waitSplit;
    private static long waitSince;
    private static boolean keepNc;
    private static float p;
    private static float startX;
    private static float sign;
    private static float travel;
    private static float rate;
    private static long lastMs;
    private static final float[] RX = new float[8];
    private static final long[] RT = new long[8];
    private static int samples;

    private FingerSwitch() {
    }

    /** Waiting for One UI's switch to the notifications (they are the destination). */
    static boolean waiting() {
        return dir != NONE && waitSplit;
    }

    static boolean active() {
        return dir != NONE;
    }

    /** NcLayout.drawBand: the notification center draws its cards only (no backdrop or dim of its own). */
    static boolean cardsOnly() {
        // waiting for One UI's switch to the notifications: their own backdrop is back already (the Control
        // Center's dim went with the switch before theirs came: a light frame)
        return dir != NONE && !waitSplit;
    }

    // ---- starts ----

    /** NcFollow.start: a horizontal swipe in the notification center (dx: the finger's way so far). */
    static boolean startToQs(View nc, MotionEvent e, float dx) {
        View cc = ControlCenter.current();
        if (dir != NONE || cc == null || !NcLayout.bigScreen(cc) || ControlCenter.splitState != 1) {
            return false;
        }
        try {
            begin(TO_QS, nc, e, dx);
            NcLayout.restoreNow();
            keepNc = true;
            PanelSwitch.jumpTo(0);
            frame();
            return true;
        } catch (Throwable th) {
            XLog.e("finger switch to qs", th);
            dir = NONE;
            keepNc = false;
            return false;
        }
    }

    /** CCView.startSwipe: a horizontal swipe in the Control Center. */
    static boolean startToNc(CCView cc, MotionEvent e, float dx) {
        if (dir != NONE || !NcLayout.bigScreen(cc) || ControlCenter.splitState != 0) {
            return false;
        }
        View nc = nc();
        if (nc == null) {
            return false;
        }
        try {
            begin(TO_NC, cc, e, dx);
            keepNc = true;
            showNc(nc, true);
            frame();
            return true;
        } catch (Throwable th) {
            XLog.e("finger switch to nc", th);
            dir = NONE;
            keepNc = false;
            return false;
        }
    }

    private static void begin(int d, View v, MotionEvent e, float dx) {
        dir = d;
        tracking = true;
        commit = false;
        waitSplit = false;
        p = 0.0f;
        sign = dx >= 0.0f ? 1.0f : -1.0f;
        startX = e.getRawX() - dx;
        travel = Math.max(200.0f, v.getRootView().getWidth() * TRAVEL);
        samples = 0;
        sample(e);
        lastMs = SystemClock.uptimeMillis();
        android.view.Choreographer.getInstance().removeFrameCallback(TICK);
        android.view.Choreographer.getInstance().postFrameCallback(TICK);
    }

    // ---- the finger ----

    /** CCView.onTouchEvent (first): the rest of a quick settings → notifications swipe. */
    static boolean ccTouch(View cc, MotionEvent e) {
        if (dir != TO_NC || !tracking) {
            return false;
        }
        touch(e);
        return true;
    }

    /** NcFollow.touch while it carries a switch to the quick settings, and ccTouch. */
    static void touch(MotionEvent e) {
        if (!tracking) {
            return;
        }
        int a = e.getActionMasked();
        sample(e);
        p = clamp(sign * (e.getRawX() - startX) / travel);
        if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
            float v = sign * velocity();
            float flick = 0.5f * travel;
            commit = a == MotionEvent.ACTION_UP && (p > 0.35f ? v > -flick : v > flick);
            tracking = false;
            // the entrance's own speed (SPAN ms for the whole way), faster with the finger's speed
            rate = Math.abs(v) / travel / 1000.0f;
            lastMs = SystemClock.uptimeMillis();
        }
        frame();
    }

    private static final android.view.Choreographer.FrameCallback TICK = new android.view.Choreographer.FrameCallback() {
        @Override
        public void doFrame(long frameTimeNanos) {
            if (dir == NONE) {
                return;
            }
            long now = SystemClock.uptimeMillis();
            long dt = Math.min(48L, now - lastMs);
            lastMs = now;
            if (waitSplit) {
                if (now - waitSince > 600L) {
                    // One UI didn't switch: end as if it had
                    onSplit(ControlCenter.splitState);
                    done();
                    return;
                }
            } else if (!tracking) {
                // each half at its entrance's own speed (times the flick's)
                float half = p < HALF || (p == HALF && !commit) ? HALF / OUT_SPAN : (1.0f - HALF) / SPAN;
                p = clamp(p + (commit ? 1.0f : -1.0f) * Math.max(half, rate) * dt);
                if (commit ? p >= 1.0f : p <= 0.0f) {
                    finish();
                }
            }
            if (dir != NONE) {
                frame();
                android.view.Choreographer.getInstance().postFrameCallback(this);
            }
        }
    };

    /** Writes the progress into both panels. */
    private static void frame() {
        float in = Math.max(0.0f, (p - HALF) / (1.0f - HALF)) * SPAN;
        float out = (1.0f - Math.min(1.0f, p / HALF)) * OUT_SPAN;
        View nc = nc();
        if (dir == TO_QS) {
            RowDrop.scrub(in);
            if (nc != null && keepNc) {
                ncTime(nc, out);
            }
        } else if (dir == TO_NC) {
            RowDrop.scrub(out);
            if (nc != null && keepNc) {
                ncTime(nc, in);
            }
        }
        View cc = ControlCenter.current();
        if (cc != null) {
            cc.invalidate();
        }
    }

    private static void finish() {
        View nc = nc();

        if (dir == TO_QS && commit) {
            keepNc = false;
            if (nc != null) {
                showNc(nc, false);
            }
            done();
        } else if (dir == TO_QS) {
            // back to the notifications: the cards are in place already
            keepNc = false;
            if (nc != null) {
                ncTime(nc, NC_END);
            }
            waitSplit = true;
            waitSince = SystemClock.uptimeMillis();
            PanelSwitch.jumpTo(1);
        } else if (commit) {
            keepNc = false;
            waitSplit = true;
            waitSince = SystemClock.uptimeMillis();
            PanelSwitch.jumpTo(1);
        } else {
            keepNc = false;
            if (nc != null) {
                showNc(nc, false);
            }
            done();
        }
    }

    private static void done() {
        dir = NONE;
        tracking = false;
        waitSplit = false;
        keepNc = false;
        RowDrop.endScrub();
        View cc = ControlCenter.current();
        if (cc != null) {
            cc.invalidate();
        }
    }

    /** NcLayout.onSplit (FixedBackdrop.update, every split state change). */
    static void onSplit(int state) {
        if (dir == NONE || !waitSplit || state != 1) {
            return;
        }
        View nc = nc();
        if (nc != null) {
            try {
                if (dir == TO_NC) {
                    // shown in the quick settings' state it skipped what a show in the notifications' state sets
                    // up: shown again, its entrance kept at the end
                    java.lang.reflect.Field shown = nc.getClass().getDeclaredField("shown");
                    shown.setAccessible(true);
                    shown.setBoolean(nc, false);
                    showNc(nc, true);
                    NcLayout.keepFlat(nc);
                }
                ncTime(nc, NC_END);
            } catch (Throwable th) {
                XLog.e("finger switch split", th);
            }
        }
        done();
    }

    private static void sample(MotionEvent e) {
        RX[samples % RX.length] = e.getRawX();
        RT[samples % RT.length] = e.getEventTime();
        samples++;
    }

    /** Raw x speed (px/s) over the last ~80 ms (window coordinates move with One UI's panels). */
    private static float velocity() {
        int n = Math.min(samples, RX.length);
        if (n < 2) {
            return 0.0f;
        }
        int last = (samples - 1) % RX.length;
        int first = last;
        for (int k = 1; k < n; k++) {
            first = (samples - 1 - k) % RX.length;
            if (RT[last] - RT[first] >= 80L) {
                break;
            }
        }
        long dt = RT[last] - RT[first];
        return dt <= 0 ? 0.0f : (RX[last] - RX[first]) * 1000.0f / dt;
    }

    // ---- the Control Center ----

    /** RowDrop (inside CCView's frame, before it reads prog): its own opening is over at once — the rows come in
     *  with the finger instead, and its dim is full from the first frame. */
    static void forceCcOpen(View cc) {
        try {
            if (fProg == null) {
                Class<?> c = cc.getClass();
                fProg = c.getDeclaredField("prog");
                fProgV = c.getDeclaredField("progV");
                fSegAt = c.getDeclaredField("segAt");
                fPullNew = c.getDeclaredField("pullNew");
                fCatchUp = c.getDeclaredField("catchUp");
                fOpenShow = c.getDeclaredField("openShowNs");
                fExp = c.getDeclaredField("expansion");
                for (java.lang.reflect.Field f : new java.lang.reflect.Field[] {fProg, fProgV, fSegAt, fPullNew, fCatchUp, fOpenShow, fExp}) {
                    f.setAccessible(true);
                }
            }
            float exp = fExp.getFloat(cc);
            if (exp < 0.99f) {
                return;
            }
            fProg.setFloat(cc, exp);
            fProgV.setFloat(cc, 0.0f);
            fSegAt.setLong(cc, 0L);
            fPullNew.setBoolean(cc, false);
            fCatchUp.setBoolean(cc, false);
            fOpenShow.setLong(cc, 1L);
        } catch (Throwable th) {
            // as it is
        }
    }

    private static java.lang.reflect.Field fProg, fProgV, fSegAt, fPullNew, fCatchUp, fOpenShow, fExp;

    /** CCView.drawStatusRow: its status row fades out (in) with the switch; the notifications' row does the rest. */
    static float ccStatus(float a) {
        if (dir == TO_QS) {
            return a * inShare();
        }
        if (dir == TO_NC) {
            return a * outShare();
        }
        return a;
    }

    private static float inShare() {
        return clamp((p - HALF) / (1.0f - HALF));
    }

    private static float outShare() {
        return 1.0f - clamp(p / HALF);
    }

    /** CCView.drawSafely → BackdropPainter.drawBand: the Control Center's band (blurred, darker) leaves and comes
     *  with its tiles; the flat dim under it stays (the notifications have the same). */
    static float band(float a) {
        if (dir == NONE || !NcLayout.columnHere(ControlCenter.current())) {
            // full screen: the notifications' backdrop (one opaque layer) fades over it instead
            return a;
        }
        // the column layout: the notifications' band is on the other side, this one goes as theirs comes
        return a * (1.0f - ncBackdrop());
    }

    /** NcLayout.drawFlat: the notifications' backdrop opacity, with the finger over the whole way. */
    static float ncBackdrop() {
        if (dir == TO_QS) {
            return waitSplit ? 1.0f : 1.0f - p;
        }
        if (dir == TO_NC) {
            return waitSplit ? 1.0f : p;
        }
        return 1.0f;
    }

    /** NcStatus: the notifications' status row share. */
    static float ncStatus() {
        if (dir == TO_QS) {
            return outShare();
        }
        if (dir == TO_NC) {
            return inShare();
        }
        return 1.0f;
    }

    // ---- the notification center ----

    /** NotifCenter.update (first): while a switch keeps it, it stays shown in the quick settings' state. */
    static boolean ncUpdate() {
        if (!keepNc) {
            return false;
        }
        View nc = nc();
        if (nc != null) {
            showNc(nc, true);
        }
        return true;
    }

    private static java.lang.reflect.Field fT, fLast, fShown;
    private static java.lang.reflect.Method mShow;

    private static void ncFields(View nc) throws Exception {
        if (fT != null) {
            return;
        }
        Class<?> c = nc.getClass();
        fT = c.getDeclaredField("t");
        fLast = c.getDeclaredField("lastFrame");
        fShown = c.getDeclaredField("shown");
        mShow = c.getDeclaredMethod("show", boolean.class, float.class);
        for (java.lang.reflect.AccessibleObject o : new java.lang.reflect.AccessibleObject[] {fT, fLast, fShown, mShow}) {
            o.setAccessible(true);
        }
    }

    private static void showNc(View nc, boolean on) {
        try {
            ncFields(nc);
            if (on && fShown.getBoolean(nc)) {
                return;
            }
            mShow.invoke(nc, on, on ? Math.max(0.01f, ControlCenter.expansion) : ControlCenter.expansion);
        } catch (Throwable th) {
            XLog.e("finger switch show", th);
        }
    }

    /** The notification center's entrance clock set to t (its frame adds nothing: lastFrame 0). */
    private static void ncTime(View nc, float t) {
        try {
            ncFields(nc);
            if (!fShown.getBoolean(nc)) {
                showNc(nc, true);
            }
            fT.setFloat(nc, t);
            fLast.setLong(nc, 0L);
            above(nc);
            nc.invalidate();
        } catch (Throwable th) {
            XLog.e("finger switch nc time", th);
        }
    }

    /** The notification center stays above its siblings (the Control Center raises itself at One UI's switch to
     *  the quick settings: its dim then lay over the notifications' layer, doubling the dark). */
    private static void above(View nc) {
        android.view.ViewParent parent = nc.getParent();
        if (!(parent instanceof android.view.ViewGroup)) {
            return;
        }
        android.view.ViewGroup g = (android.view.ViewGroup) parent;
        float z = 0.0f;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c != nc) {
                z = Math.max(z, c.getZ());
            }
        }
        if (nc.getZ() <= z) {
            nc.setTranslationZ(nc.getTranslationZ() + (z - nc.getZ()) + 2.0f);
        }
    }

    private static View nc() {
        try {
            java.lang.reflect.Field f = Class.forName("dev.flexy.controlcenter.NotifCenter").getDeclaredField("self");
            f.setAccessible(true);
            Object ref = f.get(null);
            return ref == null ? null : (View) ((java.lang.ref.WeakReference<?>) ref).get();
        } catch (Throwable th) {
            return null;
        }
    }

    private static float clamp(float v) {
        return v < 0.0f ? 0.0f : (v > 1.0f ? 1.0f : v);
    }
}
