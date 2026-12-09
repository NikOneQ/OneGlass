package dev.flexy.controlcenter;

import android.os.SystemClock;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;

/**
 * Added by a local patch. While the finger drags between the quick settings and the notifications, One UI's
 * SecPanelSplitHelper follows it; at the release this keeps feeding it a moving "finger" that a spring carries from
 * the release point and speed to the end (or back), then lifts it there. So the panels settle like an iOS spring
 * instead of One UI's own release animation.
 */
final class PanelSpring implements Choreographer.FrameCallback {
    private static final float RESPONSE = 0.42f;
    private static final float DAMPING = 0.88f;

    private static long downTime;
    private static float downX = Float.NaN;
    private static final float[] XS = new float[4];
    private static final long[] TS = new long[4];
    private static int samples;
    private static PanelSpring running;

    private final float target;
    private final float y;
    private final float response;
    private final float damping;
    private final float overshootSign;
    private float x;
    private float v;
    private long last;

    private PanelSpring(float x, float y, float v, float target, float response, float damping) {
        this.response = response;
        this.damping = damping;
        this.x = x;
        this.y = y;
        this.v = v;
        this.target = target;
        this.last = SystemClock.uptimeMillis();
        // Past the far end One UI clamps the slide, so an overshoot there is invisible: finish as it gets there.
        this.overshootSign = target != downX ? Math.signum(target - downX) : 0.0f;
    }

    /** From PanelSwitch.begin: where One UI's drag starts. */
    static void onBegin(long down, float x) {
        finishNow();
        downTime = down;
        downX = x;
        samples = 0;
    }

    /** CCView forwards the finger here instead of PanelSwitch.touch. */
    static void touch(MotionEvent event, float dx, float dy) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_MOVE) {
            record(event.getX() + dx, event.getEventTime());
            PanelSwitch.touch(event, dx, dy);
            return;
        }
        if (action == MotionEvent.ACTION_UP && !Float.isNaN(downX)) {
            float x = event.getX() + dx;
            record(x, event.getEventTime());
            release(x, event.getY() + dy, velocity(), width());
            return;
        }
        PanelSwitch.touch(event, dx, dy);
    }

    /** Starts the spring from a release at x with velocity v (px/s); width is One UI's slide distance. */
    static void release(float x, float y, float v, float width) {
        release(x, y, v, width, false);
    }

    /** NcSwitch: a switch the finger didn't drive (iOS: the noninteractive spring, damping 1, from rest). */
    static void releaseProgrammatic(float x, float y, float v, float width) {
        release(x, y, v, width, true);
    }

    private static void release(float x, float y, float v, float width, boolean programmatic) {
        try {
            float travel = x - downX;
            float dir = Math.signum(travel != 0.0f ? travel : v);
            float share = Math.abs(travel) / Math.max(1.0f, width);
            float along = v * dir;
            boolean commit;
            float response = RESPONSE;
            float damping = DAMPING;
            if (Motion.legacy) {
                commit = (share > 0.5f && along > -0.4f * width) || (along > 0.6f * width && share > 0.01f);
            } else if (programmatic) {
                commit = true;
                v = 0.0f;
                response = Motion.NAV_RESPONSE;
                damping = Motion.NAV_PROGRAM_DAMPING;
            } else {
                // UIKit's interactive pop: projected = p + T*v + T^2*a/2 with 3-sample averages (normalized by the
                // width), T the remaining 0.35 s; complete past min(187.5 pt / width, 0.5). Release spring 0.3 s, 0.85.
                commit = navCommit(share, dir, width);
                response = Motion.NAV_RESPONSE;
                damping = Motion.NAV_RELEASE_DAMPING;
            }
            float target = commit ? downX + dir * width : downX;
            running = new PanelSpring(x, y, v, target, response, damping);
            Choreographer.getInstance().postFrameCallback(running);
        } catch (Throwable th) {
            XLog.e("panel spring", th);
            lift(x, y);
        }
    }

    static boolean running() {
        return running != null;
    }

    static float downX() {
        return downX;
    }

    private static void finishNow() {
        PanelSpring spring = running;
        if (spring != null) {
            running = null;
            move(spring.target, spring.y);
            lift(spring.target, spring.y);
        }
    }

    @Override
    public void doFrame(long frameTimeNanos) {
        if (running != this) {
            return;
        }
        try {
            long now = SystemClock.uptimeMillis();
            float dt = Math.min(0.05f, Math.max(0.001f, (now - last) / 1000.0f));
            last = now;
            float k = (float) Math.pow(2.0 * Math.PI / response, 2.0);
            float c = (float) (4.0 * Math.PI * damping / response);
            int steps = 4;
            float h = dt / steps;
            for (int i = 0; i < steps; i++) {
                float a = -k * (x - target) - c * v;
                v += a * h;
                x += v * h;
            }
            boolean done = (Math.abs(x - target) < 0.75f && Math.abs(v) < 40.0f)
                || (overshootSign != 0.0f && (x - target) * overshootSign >= 0.0f);
            if (done) {
                x = target;
            }
            move(x, y);
            if (done) {
                running = null;
                lift(x, y);
                boolean toQs = overshootSign != 0.0f && overshootSign == -PanelSwitch.sign();
                showTiles(toQs);
                return;
            }
            Choreographer.getInstance().postFrameCallback(this);
        } catch (Throwable th) {
            running = null;
            XLog.e("panel spring frame", th);
            lift(target, y);
        }
    }

    /**
     * Going to the quick settings: the Control Center replays its own opening (rows fall in from above and spring
     * down, one after another) from the start of the slide. CCView.onClosed() resets that opening to the shade's
     * expansion, so it runs with the expansion briefly at 0; the opening then springs to the real one.
     */
    static void replayOpening() {
        try {
            CCView cc = ControlCenter.current();
            if (cc == null) {
                return;
            }
            java.lang.reflect.Field expansion = CCView.class.getDeclaredField("expansion");
            java.lang.reflect.Method onClosed = CCView.class.getDeclaredMethod("onClosed");
            expansion.setAccessible(true);
            onClosed.setAccessible(true);
            float real = expansion.getFloat(cc);
            if (real <= 0.0f) {
                return;
            }
            expansion.setFloat(cc, 0.0f);
            try {
                onClosed.invoke(cc);
            } finally {
                expansion.setFloat(cc, real);
            }
            cc.invalidate();
        } catch (Throwable th) {
            XLog.e("tiles opening", th);
        }
    }

    private static boolean tilesHidden;
    private static boolean dropPending;

    static boolean tilesHidden() {
        return tilesHidden;
    }

    /** From FixedBackdrop.update when One UI's split state changes. */
    static void onSplitState(int state) {
        if (state == 0 && dropPending) {
            showTiles(true);
        }
    }

    /** While the panels slide to the quick settings the Control Center stays hidden (its slide path draws the tiles flat). */
    static void hideTiles() {
        try {
            final CCView cc = ControlCenter.current();
            if (cc == null) {
                return;
            }
            cc.animate().cancel();
            cc.setAlpha(0.0f);
            tilesHidden = true;
            cc.postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (tilesHidden && running == null) {
                        showTiles(false);
                    }
                }
            }, 1500L);
        } catch (Throwable th) {
            XLog.e("tiles hide", th);
        }
    }

    static void showTiles(boolean drop) {
        try {
            CCView cc = ControlCenter.current();
            if (cc == null || !tilesHidden) {
                return;
            }
            if (drop && ControlCenter.splitState != 0) {
                // One UI is still finishing the slide: drop in once it reports the quick settings (onQsState).
                dropPending = true;
                return;
            }
            tilesHidden = false;
            dropPending = false;
            if (drop) {
                dropIn();
                // For ~5 frames after the switch the Control Center still draws its cached rows (without the page offset):
                // fade in after them, so only the fall shows.
                cc.animate().alpha(1.0f).setStartDelay(170L).setDuration(160L).start();
            } else {
                cc.setAlpha(1.0f);
            }
            final CCView view = cc;
            view.postDelayed(new Runnable() {
                @Override
                public void run() {
                    FixedBackdrop.update(view, ControlCenter.splitState);
                }
            }, 420L);
        } catch (Throwable th) {
            XLog.e("tiles show", th);
        }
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

    private static void move(float x, float y) {
        long now = SystemClock.uptimeMillis();
        MotionEvent e = MotionEvent.obtain(downTime, now, MotionEvent.ACTION_MOVE, x, y, 0);
        try {
            PanelSwitch.touch(e, 0.0f, 0.0f);
        } finally {
            e.recycle();
        }
    }

    private static void lift(float x, float y) {
        long now = SystemClock.uptimeMillis();
        MotionEvent e = MotionEvent.obtain(downTime, now, MotionEvent.ACTION_UP, x, y, 0);
        try {
            PanelSwitch.touch(e, 0.0f, 0.0f);
        } finally {
            e.recycle();
            downX = Float.NaN;
        }
    }

    private static void record(float x, long t) {
        if (samples == XS.length) {
            System.arraycopy(XS, 1, XS, 0, XS.length - 1);
            System.arraycopy(TS, 1, TS, 0, TS.length - 1);
            samples--;
        }
        XS[samples] = x;
        TS[samples] = t;
        samples++;
    }

    private static float velocity() {
        if (samples < 2) {
            return 0.0f;
        }
        int first = 0;
        long end = TS[samples - 1];
        while (first < samples - 2 && end - TS[first] > 100L) {
            first++;
        }
        long dt = end - TS[first];
        return dt <= 0 ? 0.0f : (XS[samples - 1] - XS[first]) * 1000.0f / dt;
    }

    private static boolean navCommit(float share, float dir, float width) {
        float w = Math.max(1.0f, width);
        if (samples < 3) {
            float v = velocity() * dir;
            return v != 0.0f ? v > 0.0f : share > 0.5f;
        }
        int n = samples;
        float v1 = 0.0f;
        float v2 = 0.0f;
        float vSum = 0.0f;
        int vCount = 0;
        float aSum = 0.0f;
        int aCount = 0;
        float prevV = Float.NaN;
        long prevT = 0L;
        for (int i = Math.max(1, n - 3); i < n; i++) {
            long dtMs = TS[i] - TS[i - 1];
            if (dtMs < 1L) {
                continue;
            }
            float v = (XS[i] - XS[i - 1]) * dir / w / (dtMs / 1000.0f);
            vSum += v;
            vCount++;
            if (!Float.isNaN(prevV)) {
                float a = (v - prevV) / (dtMs / 1000.0f);
                aSum += Math.max(-5.0f / 0.016f, Math.min(5.0f / 0.016f, a));
                aCount++;
            }
            prevV = v;
            prevT = TS[i];
        }
        float vAvg = vCount > 0 ? vSum / vCount : 0.0f;
        float aAvg = aCount > 0 ? aSum / aCount : 0.0f;
        float t = Motion.NAV_DURATION * (1.0f - Math.min(1.0f, share));
        // The finger slows down hard as it lifts: the acceleration term may only take back what the velocity
        // projects, never the distance already travelled (it used to undo 60 % of the width, so switching the
        // panels needed a very long swipe).
        float ahead = t * vAvg;
        float accel = 0.5f * t * t * aAvg;
        if (ahead > 0.0f) {
            accel = Math.max(-ahead, accel);
        } else {
            accel = Math.min(0.0f, accel);
        }
        float projected = share + ahead + accel;
        View cc = ControlCenter.current();
        float density = cc != null ? cc.getResources().getDisplayMetrics().density : 3.0f;
        // A short swipe switches the panels: ~110 dp (at most 30 % of the width) completes unless flicked back;
        // shorter, a forward flick of 0.4 width/s does.
        float threshold = Math.min(SHORT_COMMIT_DP * density / w, 0.3f);
        // The last move before the lift often repeats the position: the whole drag's speed counts as well.
        float vAll = velocity() * dir / w;
        float vFlick = Math.max(vAvg, vAll);
        if (share > threshold) {
            return vFlick > -0.3f;
        }
        return projected > threshold || vFlick > 0.4f;
    }

    private static final float SHORT_COMMIT_DP = 110.0f;

    static float width() {
        View cc = ControlCenter.current();
        View root = cc != null ? cc.getRootView() : null;
        return root != null && root.getWidth() > 0 ? root.getWidth() : 1080.0f;
    }
}
