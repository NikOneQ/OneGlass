package dev.flexy.controlcenter;

import android.os.SystemClock;
import android.view.View;

/**
 * Added by a local patch. Notifications → quick settings on big screens: the Control Center's rows drop in one by
 * one from the top exactly as the notification center's cards do (NotifCenter: drop spring(t, 0.7, 15.5) × 49.8 pt,
 * zoom spring(t, 0.85, 9.25) × 0.111 + 1, fade 1 − e^−(t−27)/27, rows staggered by its STARTS), written each frame
 * into every module's edit transform (editDy / editScale / editAlpha: glass and content move together).
 */
final class RowDrop {
    private static final float[] STARTS = {102.5f, 136.8f, 169.5f, 203.0f, 225.3f, 246.3f, 265.5f};
    private static final float LEAD = 90.0f;   // the notifications start with their header; the tiles don't wait
    private static final float END = 1100.0f;
    private static long startAt;
    private static boolean active;
    private static java.lang.reflect.Field fPages, fRow, fDy, fScale, fAlpha, fHidden, fRecW;

    private RowDrop() {
    }

    private static final android.view.Choreographer.FrameCallback TICK = new android.view.Choreographer.FrameCallback() {
        @Override
        public void doFrame(long frameTimeNanos) {
            View cc = ControlCenter.current();
            if (!active || cc == null) {
                active = false;
                return;
            }
            frame(cc);
            if (active) {
                android.view.Choreographer.getInstance().postFrameCallback(this);
            }
        }
    };

    /** The clock starts once frames come steadily (One UI stalls ~170 ms right after the switch: the rows had
     *  fallen by the first frame shown and seemed to appear all at once). */
    private static boolean clock;
    private static long lastTick;
    private static int steady;

    static void start() {
        clock = false;
        steady = 0;
        lastTick = SystemClock.uptimeMillis();
        startAt = SystemClock.uptimeMillis();
        boolean was = active;
        active = true;
        View cc = ControlCenter.current();
        if (cc != null) {
            frame(cc);
        }
        if (!was) {
            android.view.Choreographer.getInstance().postFrameCallback(TICK);
        }
    }

    /** Rows driven from outside (FingerSwitch: the finger's progress as the entrance's time). */
    private static boolean scrubbing;
    private static float scrubT;
    /** Rows following the Control Center's own opening (prog) when it is pulled open or closed. */
    private static boolean byProg;
    private static java.lang.reflect.Field fProg, fExp;

    static void scrub(float t) {
        scrubbing = true;
        scrubT = t;
    }

    static void endScrub() {
        if (!scrubbing) {
            return;
        }
        scrubbing = false;
        View cc = ControlCenter.current();
        if (cc != null) {
            try {
                rest(cc);
            } catch (Throwable th) {
                XLog.e("row drop rest", th);
            }
            cc.invalidate();
        }
    }

    /** CCView.rowsWanted (each frame, before the Control Center reads its progress and draws): true while the rows
     *  are driven here (the rows layer of its own opening stays off). */
    static boolean active() {
        View cc = ControlCenter.current();
        if (cc == null) {
            return active;
        }
        try {
            if (scrubbing) {
                FingerSwitch.forceCcOpen(cc);
                apply(cc, scrubT);
                return true;
            }
            if (active) {
                return true;
            }
            if (slide(cc)) {
                return true;
            }
            return prog(cc);
        } catch (Throwable th) {
            XLog.e("row drop", th);
            scrubbing = false;
            byProg = false;
            return false;
        }
    }

    private static boolean bySlide;

    /**
     * 3.09: sliding between the notifications and the quick settings (One UI's split slide, which follows the
     * finger), the rows come down from under the top of the grid one after another as the quick settings come in,
     * and go back up under it as they leave: Control Center's close (CcClose) played by the slide's progress.
     */
    private static boolean slide(View cc) throws Exception {
        boolean on = ControlCenter.splitState == 2 && cc instanceof CCView && !FingerSwitch.active()
            && cc.getVisibility() == View.VISIBLE;
        if (on) {
            if (!bySlide) {
                snap(cc, "pageDy", 0.0f);
                snap(cc, "pageZ", 1.0f);
                snap(cc, "pageZa", 1.0f);
            }
            bySlide = true;
            CcClose.rowsAt((CCView) cc, ((CCView) cc).pageShare());
            return true;
        }
        if (bySlide) {
            bySlide = false;
            rest(cc);
        }
        return false;
    }

    /** Pulled open (or pushed closed) in the quick settings: the rows drop in at the pull's progress. */
    private static boolean prog(View cc) throws Exception {
        if (fProg == null) {
            fProg = cc.getClass().getDeclaredField("prog");
            fProg.setAccessible(true);
            fExp = cc.getClass().getDeclaredField("expansion");
            fExp.setAccessible(true);
        }
        float pr = fProg.getFloat(cc);
        boolean on = ControlCenter.splitState == 0 && !FingerSwitch.active() && fExp.getFloat(cc) > 0.0f
            && pr > 0.0f && pr < 0.999f && cc.getVisibility() == View.VISIBLE;
        if (on) {
            byProg = true;
            apply(cc, pr * FingerSwitch.SPAN);
            return true;
        }
        if (byProg) {
            byProg = false;
            rest(cc);
        }
        return false;
    }

    /** Rows at entrance time t (ms; 0 = all above and transparent). */
    private static void apply(View cc, float t) throws Exception {
        fields(cc);
        float pt = ((CCView) cc).pt();
        java.util.List<?> pages = (java.util.List<?>) fPages.get(cc);
        snap(cc, "pageDy", 0.0f);
        snap(cc, "pageZ", 1.0f);
        snap(cc, "pageZa", 1.0f);
        if (pages != null && !pages.isEmpty()) {
            for (Object m : (java.util.List<?>) pages.get(0)) {
                if (fHidden.getBoolean(m)) {
                    continue;
                }
                int row = Math.max(0, Math.min(fRow.getInt(m), STARTS.length - 1));
                float ts = t - (STARTS[row] - LEAD);
                fDy.setFloat(m, spring(ts, 0.7f, 15.5f) * 49.8f * pt);
                fScale.setFloat(m, spring(ts, 0.85f, 9.25f) * 0.111f + 1.0f);
                fAlpha.setFloat(m, ts <= 27.0f ? 0.0f : 1.0f - (float) Math.exp(-(ts - 27.0f) / 27.0f));
            }
        }
        if (fRecW != null) {
            fRecW.setInt(cc, -1);
        }
    }

    private static void rest(View cc) throws Exception {
        fields(cc);
        java.util.List<?> pages = (java.util.List<?>) fPages.get(cc);
        if (pages != null) {
            for (Object pg : pages) {
                for (Object m : (java.util.List<?>) pg) {
                    fDy.setFloat(m, 0.0f);
                    fScale.setFloat(m, 1.0f);
                    fAlpha.setFloat(m, 1.0f);
                }
            }
        }
        if (fRecW != null) {
            fRecW.setInt(cc, -1);
        }
    }

    /** From the Control Center's frames (NcLayout.holdCcDim / ccDim). */
    static void frame(View cc) {
        if (!active || cc == null) {
            return;
        }
        try {
            fields(cc);
            long now = SystemClock.uptimeMillis();
            if (!clock) {
                steady = now - lastTick < 40L ? steady + 1 : 0;
                lastTick = now;
                if (steady >= 2 || now - startAt > 600L) {
                    clock = true;
                    startAt = now;
                }
            }
            float t = clock ? now - startAt : 0.0f;
            float pt = ((CCView) cc).pt();
            java.util.List<?> pages = (java.util.List<?>) fPages.get(cc);
            // the page path's own springs (used for the side slide) stay neutral: the page is fully there
            snap(cc, "pageDy", 0.0f);
            snap(cc, "pageZ", 1.0f);
            snap(cc, "pageZa", 1.0f);
            boolean done = t >= END + STARTS[STARTS.length - 1];
            if (pages != null && !pages.isEmpty()) {
                for (Object m : (java.util.List<?>) pages.get(0)) {
                    if (fHidden.getBoolean(m)) {
                        continue;
                    }
                    if (done) {
                        fDy.setFloat(m, 0.0f);
                        fScale.setFloat(m, 1.0f);
                        fAlpha.setFloat(m, 1.0f);
                        continue;
                    }
                    int row = Math.max(0, Math.min(fRow.getInt(m), STARTS.length - 1));
                    float ts = t - (STARTS[row] - LEAD);
                    fDy.setFloat(m, spring(ts, 0.7f, 15.5f) * 49.8f * pt);
                    fScale.setFloat(m, spring(ts, 0.85f, 9.25f) * 0.111f + 1.0f);
                    fAlpha.setFloat(m, ts <= 27.0f ? 0.0f : 1.0f - (float) Math.exp(-(ts - 27.0f) / 27.0f));
                }
            }
            if (done) {
                active = false;
            }
            // while the Control Center still runs its own opening (prog < 1) it re-records its tile layer only
            // every 100 ms and only for its own reasons: the rows' frames never reached the screen. A stale size
            // makes it record this frame (recordWhy 8, no gap).
            if (fRecW != null) {
                fRecW.setInt(cc, -1);
            }
            cc.invalidate();
        } catch (Throwable th) {
            active = false;
            XLog.e("row drop", th);
        }
    }

    private static void fields(View cc) throws Exception {
        if (fPages != null) {
            return;
        }
        fPages = cc.getClass().getDeclaredField("pages");
        fPages.setAccessible(true);
        Class<?> mc = Class.forName("dev.flexy.controlcenter.Module", false, cc.getClass().getClassLoader());
        fRow = mc.getDeclaredField("row");
        fDy = mc.getDeclaredField("editDy");
        fScale = mc.getDeclaredField("editScale");
        fAlpha = mc.getDeclaredField("editAlpha");
        fHidden = mc.getDeclaredField("hidden");
        try {
            fRecW = CCView.class.getDeclaredField("recW");
            fRecW.setAccessible(true);
        } catch (Throwable th) {
            fRecW = null;
        }
        for (java.lang.reflect.Field f : new java.lang.reflect.Field[] {fRow, fDy, fScale, fAlpha, fHidden}) {
            f.setAccessible(true);
        }
    }

    private static void snap(View cc, String name, float v) {
        try {
            java.lang.reflect.Field f = cc.getClass().getDeclaredField(name);
            f.setAccessible(true);
            Object spring = f.get(cc);
            java.lang.reflect.Method m = spring.getClass().getDeclaredMethod("snap", float.class);
            m.setAccessible(true);
            m.invoke(spring, v);
        } catch (Throwable th) {
            // not there
        }
    }

    /** NotifCenter.spring: −1 at 0 → 0, underdamped. */
    private static float spring(float t, float zeta, float w) {
        if (t <= 0.0f) {
            return -1.0f;
        }
        double s = t / 1000.0;
        double wd = w * Math.sqrt(1.0 - zeta * zeta);
        return (float) (-Math.exp(-zeta * w * s) * (Math.cos(s * wd) + (zeta * w / wd) * Math.sin(s * wd)));
    }
}
