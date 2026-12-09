package dev.flexy.controlcenter;

import android.animation.ValueAnimator;
import android.os.SystemClock;
import android.view.VelocityTracker;
import android.view.View;
import java.lang.reflect.Field;
import java.util.List;

/**
 * 3.09. Closing Control Center by swiping up follows the finger, as iOS's: the rows go up with it 1:1 and tuck away
 * one by one under the top (smaller and fading), the blur and the dim melt away with it (NotifCenter.blurFade /
 * dimShare), and on release the finger's speed decides (UIKit's sheet projection, v x 0.099 s): it either carries
 * on and the shade closes (One UI's collapse once the rows are gone) or springs back; a finger can catch it.
 * Before: past 6 touch slops a canned collapse (CCView.collapseIfSwipedUp -> Launch.collapse).
 *
 * Hooks (smali, CCView): down() -> down, collapseIfSwipedUp() -> move (true = ours), up() -> up. The rows are moved
 * with each module's edit transform (editDy / editScale / editAlpha: glass and content together), applied each
 * frame from RowDrop.active (CCView.rowsWanted).
 */
final class CcClose {
    private static final float TUCK_PT = 70f;
    private static float lift;      // px the rows are up
    private static float base;      // lift when the finger came down
    private static boolean tracking;
    private static boolean out;     // going away (committed)
    private static boolean sent;    // Launch.collapse called
    private static ValueAnimator anim;
    private static CCView owner;
    private static Field fPages, fRow, fDy, fScale, fAlpha, fHidden, fRecW, fPage, fEditing, fLongDone, fClosing,
            fVelocity, fSlop, fDragging, fPaging;

    private CcClose() {
    }

    /** How far up all rows are tucked away (the last row too: it lingered at the end when this was 0.6 H). */
    private static float travel(CCView cc) {
        float span = 0f;
        try {
            fields(cc);
            List<?> pages = (List<?>) fPages.get(cc);
            if (pages != null && !pages.isEmpty()) {
                int last = 0;
                for (Object m : (List<?>) pages.get(0)) {
                    if (!fHidden.getBoolean(m)) last = Math.max(last, fRow.getInt(m));
                }
                span = last * (cc.u() + cc.gap()) + (TUCK_PT + 6f) * cc.pt();
            }
        } catch (Throwable ignored) {
            // the screen's share
        }
        return Math.max(1f, Math.max(span, cc.getHeight() * 0.4f));
    }

    /** 0 rows in place ... 1 gone. */
    private static float k() {
        CCView cc = owner;
        return cc == null ? 0f : Math.max(0f, Math.min(1f, lift / travel(cc)));
    }

    /** What is left of the blur, dim and tint: 1 ... 0 by 90 % of the way. */
    static float fade() {
        if (lift <= 0.5f) return 1f;
        return 1f - Math.max(0f, Math.min(1f, k() / 0.9f));
    }

    static boolean active() {
        return lift > 0.5f || tracking || (anim != null && anim.isRunning());
    }

    // ---- hooks

    /** CCView.down: a release spring in flight is caught where it is. */
    static void down(CCView cc) {
        try {
            if (anim != null && anim.isRunning() && !out && cc == owner) {
                anim.cancel();
                base = lift;
                tracking = true;
                disallow(cc);
            } else if (!out) {
                base = 0f;
                if (!(anim != null && anim.isRunning())) reset(cc);
            }
        } catch (Throwable th) {
            XLog.e("cc close down", th);
        }
    }

    /** CCView.collapseIfSwipedUp(dx, dy): true while the swipe up is ours (the canned collapse is skipped). */
    static boolean move(CCView cc, float dx, float dy) {
        try {
            fields(cc);
            if (out) return true;
            if (!tracking) {
                float slop = fSlop.getInt(cc);
                if (fPage.getInt(cc) != 0 || fEditing.getBoolean(cc) || fLongDone.getBoolean(cc)
                        || fClosing.getBoolean(cc) || fDragging.getBoolean(cc) || fPaging.getBoolean(cc) || !(dy < -slop) || -dy <= Math.abs(dx)) {
                    return base > 0.5f; // a caught sheet stays ours
                }
                tracking = true;
                owner = cc;
                disallow(cc);
                base -= slop; // no jump: it starts from where the finger was at the slop
            }
            owner = cc;
            float l = base - dy;
            setLift(cc, l >= 0f ? l : -rubber(-l, 40f * cc.pt()));
            HiFps.on(cc);
            return true;
        } catch (Throwable th) {
            XLog.e("cc close move", th);
            tracking = false;
            return false;
        }
    }

    /** CCView.up (cancelled = ACTION_CANCEL). */
    static void up(CCView cc, boolean cancelled) {
        if (!tracking) return;
        tracking = false;
        try {
            float vy = 0f;
            VelocityTracker vt = (VelocityTracker) fVelocity.get(cc);
            if (vt != null) {
                vt.computeCurrentVelocity(1000);
                vy = vt.getYVelocity();
            }
            float pt = cc.pt();
            float proj = lift - vy * Motion.SHEET_PROJECTION;
            boolean go = !cancelled && (proj >= 0.3f * travel(cc)
                    || (vy < -Math.max(500f * pt, 1f) && lift > 8f * pt));
            // going: aimed past the end, so the spring's slow tail is spent off the screen (the last row hung there)
            springTo(cc, go ? 1.25f * travel(cc) : 0f, go ? Math.min(0f, vy) : vy, go);
        } catch (Throwable th) {
            XLog.e("cc close up", th);
            springTo(cc, 0f, 0f, false);
        }
    }

    /** From RowDrop.active (CCView.rowsWanted, each frame before it draws): the rows where the lift puts them. */
    static boolean frame(View v) {
        if (!(v instanceof CCView) || !active()) return false;
        CCView cc = (CCView) v;
        try {
            fields(cc);
            if (sent && ControlCenter.expansion <= 0f) {
                reset(cc);
                return false;
            }
            apply(cc);
            return true;
        } catch (Throwable th) {
            XLog.e("cc close frame", th);
            return false;
        }
    }

    // ----

    private static void setLift(CCView cc, float l) {
        lift = l;
        if (out && !sent && k() >= 0.999f) {
            sent = true;
            try {
                fClosing.setBoolean(cc, true);
            } catch (Throwable ignored) {
                // only a guard
            }
            collapseNow();
            final long at = SystemClock.uptimeMillis();
            final android.os.Handler main = new android.os.Handler(android.os.Looper.getMainLooper());
            main.postDelayed(new Runnable() {
                @Override
                public void run() {
                    // everything comes back (rows, One UI's blur and dim) only once One UI's collapse is over: the
                    // panel hides before it, and One UI's dim came back on the sharp screen for 250 ms
                    if (ControlCenter.expansion > 0f && SystemClock.uptimeMillis() - at < 3000L) {
                        main.postDelayed(this, 50L);
                        return;
                    }
                    reset(cc);
                }
            }, 300L);
        }
        try {
            if (fRecW != null) fRecW.setInt(cc, -1); // re-record the tile layer this frame
        } catch (Throwable ignored) {
            // next frame
        }
        cc.invalidate();
        try {
            SystemBlur.update(false); // the blur in this same frame
        } catch (Throwable ignored) {
            // next frame
        }
    }

    /**
     * The panel is already gone (rows tucked away, blur and dim melted): the shade closes at once, without One UI's
     * own collapse animation, which played 250 ms of its dim over the screen after ours had finished.
     * ShadeControllerImpl.instantCollapseShade (kept by ShotGate); else the animated collapse.
     */
    static void collapseNow() {
        try {
            Field f = ShotGate.class.getDeclaredField("shadeController");
            f.setAccessible(true);
            Object ref = f.get(null);
            Object sc = ref == null ? null : ((java.lang.ref.WeakReference<?>) ref).get();
            if (sc != null) {
                sc.getClass().getMethod("instantCollapseShade").invoke(sc);
                return;
            }
        } catch (Throwable th) {
            XLog.e("collapse now", th);
        }
        Launch.collapse();
    }

    private static void springTo(final CCView cc, float to, float vy, boolean go) {
        if (anim != null) anim.cancel();
        out = go;
        owner = cc;
        final float from = lift;
        if (Math.abs(to - from) < 0.5f) {
            setLift(cc, to);
            if (!go) reset(cc);
            return;
        }
        anim = ValueAnimator.ofFloat(0f, 1f);
        float vn = Math.max(-40f, Math.min(40f, -vy / (to - from)));
        Motion.spring(anim, Motion.SHEET_RESPONSE, 1f, vn);
        final float target = to;
        anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator a) {
                setLift(cc, from + (target - from) * (Float) a.getAnimatedValue());
                HiFps.on(cc);
                if (!out && a.getAnimatedFraction() >= 1f) reset(cc);
            }
        });
        anim.start();
    }

    private static void apply(CCView cc) throws Exception {
        rows(cc, lift, k());
    }

    /**
     * RowDrop.slide: the rows at p (0 all tucked away under the top of the grid ... 1 in place), as the close
     * played backwards: they come down from under the top one after another.
     */
    static void rowsAt(CCView cc, float p) {
        try {
            fields(cc);
            List<?> pages = (List<?>) fPages.get(cc);
            if (pages == null || pages.isEmpty()) return;
            int last = 0;
            for (Object m : (List<?>) pages.get(0)) {
                if (!fHidden.getBoolean(m)) last = Math.max(last, fRow.getInt(m));
            }
            float pt = cc.pt();
            float span = (last + 1) * (cc.u() + cc.gap()) + (TUCK_PT + 6f) * pt;
            float q = Math.max(0f, Math.min(1f, p));
            rows(cc, (1f - q) * span, 1f - q);
        } catch (Throwable th) {
            XLog.e("cc rows at", th);
        }
    }

    /** Each row up by l, tucking away (smaller, fading) as it reaches the top of the grid. */
    private static void rows(CCView cc, float l, float kk) throws Exception {
        List<?> pages = (List<?>) fPages.get(cc);
        if (pages == null || pages.isEmpty()) return;
        float pt = cc.pt();
        float top = cc.gridTop();
        float pitch = cc.u() + cc.gap();
        float edge = top - 6f * pt;
        for (Object m : (List<?>) pages.get(0)) {
            if (fHidden.getBoolean(m)) continue;
            float y = top + fRow.getInt(m) * pitch - l;
            float tuck = l <= 0.5f ? 0f : Math.max(0f, Math.min(1f, (edge - y) / (TUCK_PT * pt) + 0.15f * kk));
            fDy.setFloat(m, -l);
            fScale.setFloat(m, 1f - 0.12f * tuck);
            fAlpha.setFloat(m, 1f - tuck);
        }
        if (fRecW != null) fRecW.setInt(cc, -1);
    }

    private static void reset(CCView cc) {
        if (anim != null && anim.isRunning() && cc == owner && out && !sent) return;
        if (anim != null) anim.cancel();
        anim = null;
        boolean was = lift != 0f || out;
        lift = 0f;
        base = 0f;
        tracking = false;
        out = false;
        sent = false;
        if (!was || cc == null) return;
        try {
            fields(cc);
            List<?> pages = (List<?>) fPages.get(cc);
            if (pages != null) {
                for (Object pg : pages) {
                    for (Object m : (List<?>) pg) {
                        fDy.setFloat(m, 0f);
                        fScale.setFloat(m, 1f);
                        fAlpha.setFloat(m, 1f);
                    }
                }
            }
            if (fRecW != null) fRecW.setInt(cc, -1);
            cc.invalidate();
            SystemBlur.update(false);
        } catch (Throwable th) {
            XLog.e("cc close reset", th);
        }
    }

    private static void disallow(CCView cc) {
        try {
            cc.disallowShade();
        } catch (Throwable ignored) {
            // One UI may take it then
        }
    }

    /** iOS rubber band: x D c / (D + c x), c 0.55. */
    private static float rubber(float x, float d) {
        return x * d * 0.55f / (d + 0.55f * x);
    }

    private static void fields(CCView cc) throws Exception {
        if (fPages != null) return;
        Class<?> c = CCView.class;
        fPages = f(c, "pages");
        fPage = f(c, "page");
        fEditing = f(c, "editing");
        fLongDone = f(c, "longDone");
        fClosing = f(c, "closing");
        fVelocity = f(c, "velocity");
        fSlop = f(c, "touchSlop");
        fDragging = f(c, "dragging");
        fPaging = f(c, "paging");
        try {
            fRecW = f(c, "recW");
        } catch (Throwable th) {
            fRecW = null;
        }
        Class<?> mc = Class.forName("dev.flexy.controlcenter.Module", false, c.getClassLoader());
        fRow = f(mc, "row");
        fDy = f(mc, "editDy");
        fScale = f(mc, "editScale");
        fAlpha = f(mc, "editAlpha");
        fHidden = f(mc, "hidden");
    }

    private static Field f(Class<?> c, String n) throws Exception {
        Field f = c.getDeclaredField(n);
        f.setAccessible(true);
        return f;
    }
}
