package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Added by a local patch. Liquid Glass press response for notification cards and stacks, after Glasmio's recovered
 * UIKit recipe (docs/native-materials.md, "Edges, shadows and touch"): while a finger rests on a card it lifts
 * (scales up by a size rule) with a 0.1 s critical spring and a soft glow follows the finger (0.15 s spring); on
 * release the lift falls back with a 0.5 s critical spring while the glow expands to 4x and fades. A lift lives at
 * least 0.22 s (short taps finish that dwell). Scrolls, swipes and pulls drop it at once.
 */
final class NcPress {
    /** Touches shorter than this never light up (they are usually the start of a scroll). */
    private static final long ARM_MS = 70L;
    private static final long MIN_LIFT_MS = 220L;
    /** Lift in points added to the card's width (a 140 pt button lifts ~15 pt; cards a little less). */
    private static final float LIFT_PT = 20.0f;

    private static View view;
    private static String key;
    private static boolean down;
    private static long downAt;
    private static long upAt;
    private static float fx;
    private static float fy;
    private static float gx;
    private static float gy;
    private static float gvx;
    private static float gvy;
    private static float lift;
    private static float liftV;
    private static float spread = 1.0f;
    private static float spreadV;
    private static long lastNs;
    private static boolean released;

    private static Object drawRow;
    private static float drawY;

    private static final Paint glow = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint wash = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Path clip = new Path();
    private static final RectF rect = new RectF();

    private NcPress() {
    }

    /** First thing in NotifCenter.onTouchEvent (after NcPull); never takes the event. */
    static void touch(View nc, MotionEvent ev) {
        try {
            int a = ev.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                key = null;
                down = false;
                Float sy = (Float) field(nc, "scrollY");
                Method rowAt = nc.getClass().getDeclaredMethod("rowAt", float.class);
                rowAt.setAccessible(true);
                Object row = rowAt.invoke(nc, ev.getY() + (sy != null ? sy.floatValue() : 0.0f));
                if (row == null) {
                    return;
                }
                int type = ((Integer) field(row, "type")).intValue();
                if (type != 3 && type != 4) {
                    return;
                }
                view = nc;
                key = (String) field(row, "key");
                down = true;
                released = false;
                downAt = SystemClock.uptimeMillis();
                upAt = 0L;
                fx = ev.getX();
                fy = ev.getY();
                gx = fx;
                gy = fy;
                gvx = 0.0f;
                gvy = 0.0f;
                lift = 0.0f;
                liftV = 0.0f;
                spread = 1.0f;
                spreadV = 0.0f;
                lastNs = 0L;
                nc.postInvalidateDelayed(Motion.legacy ? ARM_MS : 0L);
                return;
            }
            if (nc != view || key == null) {
                return;
            }
            if (a == MotionEvent.ACTION_MOVE) {
                fx = ev.getX();
                fy = ev.getY();
                nc.invalidate();
            } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                down = false;
                upAt = SystemClock.uptimeMillis();
                nc.invalidate();
            }
        } catch (Throwable th) {
            XLog.e("nc press touch", th);
            key = null;
        }
    }

    /** Called per frame from onDraw (through NcPull.frame): steps the springs; true while anything moves. */
    static boolean step(View nc) {
        if (nc != view || key == null) {
            return false;
        }
        try {
            long now = SystemClock.uptimeMillis();
            long ns = System.nanoTime();
            float dt = lastNs == 0L ? 0.0f : Math.min(0.05f, (ns - lastNs) / 1e9f);
            lastNs = ns;
            Object m = field(nc, "mode");
            int mode = m instanceof Integer ? ((Integer) m).intValue() : 0;
            boolean armed = now - downAt >= (Motion.legacy ? ARM_MS : 0L);
            if (down && mode != 0) {
                // A scroll, swipe or pull took the touch: drop the lift without the release bloom.
                down = false;
                upAt = 0L;
                released = true;
                spread = 1.0f;
                if (!armed || lift < 0.02f) {
                    key = null;
                    return false;
                }
            }
            boolean held = down || (upAt != 0L && lift > 0.0f && now - downAt < MIN_LIFT_MS);
            if (down && !armed) {
                return true;
            }
            if (held) {
                // Appearance: critical spring, response 0.1 s. Glow tracks the finger: 0.15 s.
                float[] r = critical(lift, liftV, 1.0f, 0.10f, dt);
                lift = r[0];
                liftV = r[1];
            } else {
                if (!released) {
                    released = true;
                }
                float[] r = critical(lift, liftV, 0.0f, 0.50f, dt);
                lift = r[0];
                liftV = r[1];
                if (upAt != 0L) {
                    float[] s = critical(spread, spreadV, 4.0f, 0.50f, dt);
                    spread = s[0];
                    spreadV = s[1];
                }
            }
            if (Motion.legacy) {
                float[] x = critical(gx, gvx, fx, 0.15f, dt);
                gx = x[0];
                gvx = x[1];
                float[] y = critical(gy, gvy, fy, 0.15f, dt);
                gy = y[0];
                gvy = y[1];
            } else {
                // InteractiveHighlight: the light follows the finger on spring(dampingRatio 0.5, stiffness 300).
                float c = 2.0f * 0.5f * (float) Math.sqrt(300.0f);
                int n = Math.max(1, (int) Math.ceil(dt / 0.004f));
                float h = dt / n;
                for (int i = 0; i < n; i++) {
                    gvx += (-300.0f * (gx - fx) - c * gvx) * h;
                    gx += gvx * h;
                    gvy += (-300.0f * (gy - fy) - c * gvy) * h;
                    gy += gvy * h;
                }
            }
            if (!held && lift < 0.002f && Math.abs(liftV) < 0.01f) {
                lift = 0.0f;
                key = null;
                return false;
            }
            return true;
        } catch (Throwable th) {
            XLog.e("nc press step", th);
            key = null;
            return false;
        }
    }

    /** Closed form of a critically damped spring toward target, response in seconds. */
    private static float[] critical(float x, float v, float target, float response, float dt) {
        if (dt <= 0.0f) {
            return new float[] {x, v};
        }
        float w = (float) (2.0 * Math.PI / response);
        float x0 = x - target;
        float b = v + w * x0;
        float e = (float) Math.exp(-w * dt);
        float nx = (x0 + b * dt) * e;
        float nv = (b - w * (x0 + b * dt)) * e;
        if (Math.abs(nx) < 1e-4f && Math.abs(nv) < 1e-3f) {
            return new float[] {target, 0.0f};
        }
        return new float[] {target + nx, nv};
    }

    /** In NotifCenter.paint, before a row is drawn (inside its own canvas save): lifts the pressed card. */
    static void pre(View nc, Canvas c, Object row, float y) {
        drawRow = null;
        if (nc != view || key == null || lift <= 0.0005f || row == null) {
            return;
        }
        try {
            if (!key.equals(field(row, "key"))) {
                return;
            }
            float left = ((Float) field(nc, "left")).floatValue();
            float right = ((Float) field(nc, "right")).floatValue();
            float h = ((Float) field(row, "h")).floatValue();
            float u = ((Float) field(nc, "u")).floatValue();
            float s = 1.0f + lift * (LIFT_PT * u) / Math.max(1.0f, right - left);
            c.scale(s, s, (left + right) / 2.0f, y + h / 2.0f);
            drawRow = row;
            drawY = y;
        } catch (Throwable th) {
            XLog.e("nc press pre", th);
        }
    }

    /** In NotifCenter.paint, after the row is drawn, before its restore: the glow under the finger. */
    static void post(View nc, Canvas c) {
        Object row = drawRow;
        drawRow = null;
        if (row == null) {
            return;
        }
        try {
            float left = ((Float) field(nc, "left")).floatValue();
            float cw = ((Float) field(nc, "cw")).floatValue();
            float u = ((Float) field(nc, "u")).floatValue();
            Float sy = (Float) field(nc, "scrollY");
            Object item = field(row, "item");
            float h = item != null ? ((Float) field(item, "h")).floatValue() : ((Float) field(row, "h")).floatValue();
            Method off = nc.getClass().getDeclaredMethod("offset", item.getClass());
            off.setAccessible(true);
            float x0 = left + ((Float) off.invoke(nc, item)).floatValue();
            float y0 = drawY;
            rect.set(x0, y0, x0 + cw, y0 + h);
            float r = 23.0f * u;
            clip.reset();
            clip.addRoundRect(rect, r, r, Path.Direction.CW);
            int save = c.save();
            c.clipPath(clip);
            // Whole-card lift: a faint brightening of the glass.
            wash.setColor(0xFFFFFFFF);
            wash.setAlpha(Math.round(255.0f * 0.10f * lift));
            c.drawRect(rect, wash);
            // The glow (canvas is already translated by -scrollY; the finger is in view coordinates).
            float cx = gx;
            float cy = gy + (sy != null ? sy.floatValue() : 0.0f);
            float rad = Math.max(1.0f, Math.min(h, 120.0f * u) * 0.75f * spread);
            float fade = upAt != 0L ? Math.max(0.0f, 1.0f - (spread - 1.0f) / 3.0f) : 1.0f;
            float a = 0.38f * lift * fade;
            if (a > 0.003f) {
                int ca = Math.round(255.0f * a);
                glow.setShader(new RadialGradient(cx, cy, rad,
                    new int[] {(ca << 24) | 0xFFFFFF, ((ca / 3) << 24) | 0xFFFFFF, 0x00FFFFFF},
                    new float[] {0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
                c.drawCircle(cx, cy, rad, glow);
                glow.setShader(null);
            }
            c.restoreToCount(save);
        } catch (Throwable th) {
            XLog.e("nc press post", th);
        }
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
