package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.List;

/**
 * Added by a local patch. The Control Center's and the notification center's status rows draw the real status bar's
 * right group (system_icons: speed, icons, network, battery, as the icon module styles them) instead of their own
 * icons, light on the dark panels (inverted when the status bar's icons are dark).
 */
final class SysIcons {
    private static WeakReference<View> icons = new WeakReference<>(null);
    private static WeakReference<View> clock = new WeakReference<>(null);
    private static boolean ok;
    private static long lookedAt;
    private static final Paint LAYER = new Paint();
    private static final ColorMatrix INVERT = new ColorMatrix(new float[] {
        -1, 0, 0, 0, 255, 0, -1, 0, 0, 255, 0, 0, -1, 0, 255, 0, 0, 0, 1, 0});

    private SysIcons() {
    }

    static boolean ok() {
        return ok;
    }

    /** Draws the group with its right edge at right and its middle at cy; returns its left edge (ok() tells if drawn). */
    static float drawRight(Canvas canvas, CCView cc, float right, float cy, float alpha) {
        ok = false;
        try {
            View v = icons.get();
            if (v == null || !v.isAttachedToWindow()) {
                long now = android.os.SystemClock.uptimeMillis();
                if (now - lookedAt < 2000L) {
                    return right;
                }
                lookedAt = now;
                find();
                v = icons.get();
            }
            if (v == null || v.getWidth() <= 0 || v.getHeight() <= 0 || !(v instanceof ViewGroup)) {
                return right;
            }
            ViewGroup g = (ViewGroup) v;
            float minLeft = v.getWidth();
            for (int i = 0; i < g.getChildCount(); i++) {
                View c = g.getChildAt(i);
                if (c.getVisibility() == View.VISIBLE && c.getWidth() > 0) {
                    minLeft = Math.min(minLeft, c.getLeft() + c.getTranslationX());
                }
            }
            float w = v.getWidth();
            float h = v.getHeight();
            float left = right - w;
            float top = cy - h / 2.0f;
            LAYER.setAlpha(Math.round(Math.max(0.0f, Math.min(1.0f, alpha)) * 255.0f));
            LAYER.setColorFilter(darkIcons() ? new ColorMatrixColorFilter(INVERT) : null);
            int save = canvas.saveLayer(left - w * 0.1f, top - h * 0.2f, right + w * 0.1f, top + h * 1.2f, LAYER);
            canvas.translate(left, top);
            v.draw(canvas);
            canvas.restoreToCount(save);
            ok = true;
            return left + minLeft;
        } catch (Throwable th) {
            XLog.e("sys icons", th);
            return right;
        }
    }

    private static boolean darkIcons() {
        View c = clock.get();
        if (c instanceof TextView) {
            int color = ((TextView) c).getCurrentTextColor();
            float lum = (0.299f * Color.red(color) + 0.587f * Color.green(color) + 0.114f * Color.blue(color)) / 255.0f;
            return lum < 0.5f;
        }
        return false;
    }

    private static void find() throws Exception {
        Class<?> g = Class.forName("android.view.WindowManagerGlobal");
        Object wmg = g.getMethod("getInstance").invoke(null);
        java.lang.reflect.Field f = g.getDeclaredField("mRoots");
        f.setAccessible(true);
        List<?> roots = (List<?>) f.get(wmg);
        for (Object r : roots) {
            View root = (View) r.getClass().getMethod("getView").invoke(r);
            if (root == null || !root.getClass().getName().endsWith("StatusBarWindowView")) {
                continue;
            }
            View i = byId(root, "system_icons");
            if (i != null) {
                icons = new WeakReference<>(i);
                clock = new WeakReference<>(byId(root, "clock"));
                XLog.i("sys icons: the status bar's system_icons drawn in the panels' status rows");
                return;
            }
        }
    }

    private static View byId(View v, String name) {
        try {
            if (v.getId() > 0 && name.equals(v.getResources().getResourceEntryName(v.getId()))) {
                return v;
            }
        } catch (Throwable ignored) {
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View r = byId(g.getChildAt(i), name);
                if (r != null) {
                    return r;
                }
            }
        }
        return null;
    }
}
