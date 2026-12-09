package dev.flexy.controlcenter;

import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Added by a local patch. Opening a stack (or expanding a card) with a downward swipe follows the finger: the stack is
 * opened at once (layout), then every row's position, height, scale and fade are written each frame between where it
 * was drawn before (the stacked look) and where the open layout puts it, by how far the finger has gone. At the
 * release the rows are handed to the notification center's own row springs with the finger's speed (open), or a
 * spring carries them back and the stack is closed again (cancel).
 */
final class NcPull {
    private static final int IDLE = 0;
    private static final int DRAG = 1;
    private static final int BACK = 2;

    private static int state = IDLE;
    private static View view;
    private static float downY;
    private static float dist;
    private static float p;
    private static float pv;
    /** The release was a fast fling (>= 1000 pt/s): the sheet's high-speed damping 0.8. */
    private static boolean fast;
    private static long lastNs;
    private static VelocityTracker vt;
    /** key -> {fromY, fromAlpha, fromScale, fromH, hasGrow}. */
    private static final Map<String, float[]> from = new HashMap<>();
    private static String stackId;
    private static String stackKey;
    private static float stackY;
    private static String cardKey;

    private NcPull() {
    }

    /** Opens a stack (stackId != null) or expands a card (cardKey != null) and starts following the finger. */
    static boolean start(View nc, MotionEvent ev, String stack, String stackRowKey, String card) {
        try {
            if (state != IDLE) {
                finish(true);
            }
            if (((Float) field(nc, "t")).floatValue() < 1100.0f) {
                return false;
            }
            Map<String, float[]> moving = map(nc, "moving");
            float[] sm = stackRowKey != null ? moving.get(stackRowKey) : null;
            stackY = sm != null ? sm[0] : 0.0f;
            if (stack != null) {
                set(nc, "openStacks").add(stack);
            } else {
                set(nc, "expanded").add(card);
            }
            Method lay = nc.getClass().getDeclaredMethod("layoutRows");
            lay.setAccessible(true);
            lay.invoke(nc);
            from.clear();
            Map<String, float[]> grow = map(nc, "grow");
            float growth = 0.0f;
            for (Object row : rows(nc)) {
                String key = (String) field(row, "key");
                float y = ((Float) field(row, "y")).floatValue();
                float[] m = moving.get(key);
                float[] g = grow.get(key);
                Object item = field(row, "item");
                float h = item != null ? ((Float) field(item, "h")).floatValue() : 0.0f;
                float[] f = new float[] {
                    m != null ? m[0] : y, m != null ? m[2] : 1.0f,
                    g != null ? g[2] : 1.0f, g != null ? g[0] : h, g != null ? 1.0f : 0.0f};
                from.put(key, f);
                growth = Math.max(growth, (y + (g != null ? h - f[3] : 0.0f)) - f[0]);
            }
            float u = nc.getResources().getDisplayMetrics().density;
            dist = Math.max(48.0f * u, Math.min(growth, nc.getHeight() * 0.42f));
            view = nc;
            stackId = stack;
            stackKey = stackRowKey;
            cardKey = card;
            Object dy0 = field(nc, "downY");
            downY = dy0 instanceof Float ? ((Float) dy0).floatValue() : ev.getY();
            p = 0.0f;
            pv = 0.0f;
            if (vt != null) {
                vt.recycle();
            }
            vt = VelocityTracker.obtain();
            vt.addMovement(ev);
            state = DRAG;
            touched(ev);
            nc.invalidate();
            return true;
        } catch (Throwable th) {
            XLog.e("nc pull start", th);
            state = IDLE;
            return false;
        }
    }

    /** Called first in NotifCenter.onTouchEvent: true = the pull took the event. */
    static boolean touch(View nc, MotionEvent ev) {
        if (state != DRAG || nc != view) {
            return false;
        }
        try {
            vt.addMovement(ev);
            int a = ev.getActionMasked();
            if (a == MotionEvent.ACTION_MOVE) {
                touched(ev);
                nc.invalidate();
                return true;
            }
            if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                vt.computeCurrentVelocity(1000);
                float vy = vt.getYVelocity();
                vt.recycle();
                vt = null;
                release(nc, vy);
                Method end = nc.getClass().getDeclaredMethod("endTouch");
                end.setAccessible(true);
                end.invoke(nc);
                return true;
            }
            return true;
        } catch (Throwable th) {
            XLog.e("nc pull touch", th);
            state = IDLE;
            return false;
        }
    }

    private static void touched(MotionEvent ev) {
        float raw = (ev.getY() - downY) / dist;
        if (raw < 0.0f) {
            raw = 0.0f;
        }
        // Past the end it goes on with resistance, as the shade does.
        if (Motion.legacy) {
            p = raw <= 1.0f ? raw : 1.0f + 0.14f * (1.0f - (float) Math.exp(-(raw - 1.0f) * 1.6f));
        } else if (raw <= 1.0f) {
            p = raw;
        } else {
            // UIKit's sheet rubber band: coefficient 0.55, extent 25 % of the height, at most 200 pt.
            View nc = view;
            float d = nc != null ? nc.getResources().getDisplayMetrics().density : 3.0f;
            float h = nc != null ? nc.getHeight() : 2000.0f;
            float e = Math.min(0.25f * h, 200.0f * d);
            p = 1.0f + Motion.rubber((raw - 1.0f) * dist, e) / dist;
        }
    }

    private static void release(View nc, float vy) throws Exception {
        float d = nc.getResources().getDisplayMetrics().density;
        boolean open;
        if (Motion.legacy) {
            open = vy > 350.0f * d || (p > 0.35f && vy > -350.0f * d);
        } else {
            // UIKit sheet release: project the release point with deceleration 0.99 (v x 0.099 s), speeds under
            // 250 pt/s count as 0, the nearest state wins; from 1000 pt/s the fling direction decides.
            float v = Math.abs(vy) < Motion.SHEET_MIN_SPEED_PT * d ? 0.0f : vy;
            float projected = Math.min(1.0f, p) + v * Motion.SHEET_PROJECTION / dist;
            open = Math.abs(vy) >= Motion.SHEET_FAST_SPEED_PT * d ? vy > 0.0f : projected >= 0.5f;
            fast = Math.abs(vy) >= Motion.SHEET_FAST_SPEED_PT * d;
        }
        if (open) {
            // The row springs take over from here, with the finger's speed.
            float vp = Math.max(-6.0f, Math.min(6.0f, vy / dist));
            apply(nc, Math.min(p, 1.14f), vp);
            state = IDLE;
            from.clear();
            nc.performHapticFeedback(4);
            nc.invalidate();
        } else {
            pv = Math.min(0.0f, vy / dist);
            lastNs = 0L;
            state = BACK;
            nc.invalidate();
        }
    }

    /** Called in NotifCenter.onDraw right after stepRows (its result passed and returned): drives the rows. */
    static boolean frame(View nc, boolean busy) {
        if (NcPress.step(nc)) {
            busy = true;
        }
        if (state == IDLE || nc != view) {
            return busy;
        }
        try {
            if (state == BACK) {
                long now = System.nanoTime();
                float dt = lastNs == 0L ? 0.008f : Math.min(0.032f, (now - lastNs) / 1e9f);
                lastNs = now;
                // Back to 0: legacy critical k 420; else UIKit's sheet spring (0.344 s, ζ 1; ζ 0.8 when fast).
                float k = Motion.legacy ? 420.0f : Motion.stiffness(Motion.SHEET_RESPONSE);
                float c = Motion.legacy ? 2.0f * (float) Math.sqrt(k)
                    : Motion.damping(Motion.SHEET_RESPONSE, fast ? Motion.SHEET_FAST_DAMPING : Motion.SHEET_DAMPING);
                pv += (-k * p - c * pv) * dt;
                p += pv * dt;
                if ((Motion.legacy && p <= 0.002f) || (Math.abs(p) < 0.004f && Math.abs(pv) < 0.05f)) {
                    p = 0.0f;
                    apply(nc, 0.0f, 0.0f);
                    finish(false);
                    nc.invalidate();
                    return true;
                }
            }
            apply(nc, p, 0.0f);
            return true;
        } catch (Throwable th) {
            XLog.e("nc pull frame", th);
            state = IDLE;
            return busy;
        }
    }

    /** Writes the rows at fraction q (0 = as before, 1 = open); vq = dq/dt seeds the springs' speed. */
    private static void apply(View nc, float q, float vq) throws Exception {
        Map<String, float[]> moving = map(nc, "moving");
        Map<String, float[]> grow = map(nc, "grow");
        float qc = Math.min(1.0f, q);
        for (Object row : rows(nc)) {
            String key = (String) field(row, "key");
            float[] f = from.get(key);
            if (f == null) {
                continue;
            }
            float y = ((Float) field(row, "y")).floatValue();
            float[] m = moving.get(key);
            if (m != null) {
                m[0] = f[0] + (y - f[0]) * q;
                m[1] = (y - f[0]) * vq;
                m[2] = Math.max(0.0f, Math.min(1.0f, f[1] + (1.0f - f[1]) * qc));
            }
            float[] g = grow.get(key);
            Object item = field(row, "item");
            if (g != null && f[4] > 0.0f && item != null) {
                float h = ((Float) field(item, "h")).floatValue();
                g[0] = f[3] + (h - f[3]) * qc;
                g[1] = (h - f[3]) * (q < 1.0f ? vq : 0.0f);
                g[2] = f[2] + (1.0f - f[2]) * qc;
                g[3] = (1.0f - f[2]) * (q < 1.0f ? vq : 0.0f);
            }
        }
    }

    /** Ends the pull; cancelled = close the stack / card again (everything is back where it was drawn before). */
    private static void finish(boolean keepOpen) throws Exception {
        View nc = view;
        state = IDLE;
        from.clear();
        if (vt != null) {
            vt.recycle();
            vt = null;
        }
        if (nc == null || keepOpen) {
            return;
        }
        if (stackId != null) {
            set(nc, "openStacks").remove(stackId);
            if (stackKey != null) {
                // The stack row comes back where it was, fully shown (else it would fade in).
                map(nc, "moving").put(stackKey, new float[] {stackY, 0.0f, 1.0f});
            }
        } else if (cardKey != null) {
            set(nc, "expanded").remove(cardKey);
        }
        Field laid = nc.getClass().getDeclaredField("laidOut");
        laid.setAccessible(true);
        laid.setBoolean(nc, false);
    }

    @SuppressWarnings("unchecked")
    private static List<Object> rows(View nc) throws Exception {
        return (List<Object>) field(nc, "rows");
    }

    @SuppressWarnings("unchecked")
    private static Map<String, float[]> map(View nc, String name) throws Exception {
        return (Map<String, float[]>) field(nc, name);
    }

    @SuppressWarnings("unchecked")
    private static Set<String> set(View nc, String name) throws Exception {
        return (Set<String>) field(nc, name);
    }

    private static Object field(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        while (c != null) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f.get(o);
            } catch (NoSuchFieldException e) {
                c = c.getSuperclass();
            }
        }
        return null;
    }
}
