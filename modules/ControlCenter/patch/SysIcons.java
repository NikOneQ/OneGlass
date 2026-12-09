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

 * 3.09 (from the 2.73 build, patches 14, 36, 50): the network (bars, carrier, type) only on the left, the Wi-Fi only on the right, the right icons with even 5.5 pt gaps.
 * The Control Center's and the notification center's status rows draw the real status bar's
 * right group (system_icons: speed, icons, network, battery, as the icon module styles them) instead of their own
 * icons, light on the dark panels (inverted when the status bar's icons are dark).
 */
final class SysIcons {
    private static WeakReference<View> icons = new WeakReference<>(null);
    private static WeakReference<View> clock = new WeakReference<>(null);
    /** 3.09: One UI's own expanded header icons (shade_header_system_icons): every icon One UI shows by its
     *  settings (alarm, Bluetooth, DND, rotation lock, screen recording, ...). The status bar's group drops the ones
     *  that don't fit next to the camera on a narrow screen (IndicatorGarden). Light icons on the dark shade. */
    private static WeakReference<View> header = new WeakReference<>(null);
    private static boolean fromHeader;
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
            View hv = header.get();
            View v = hv != null && hv.isAttachedToWindow() && hv.getWidth() > 0 && hv.getHeight() > 0 ? hv : icons.get();
            fromHeader = v != null && v == hv;
            if (v == null || !v.isAttachedToWindow()) {
                long now = android.os.SystemClock.uptimeMillis();
                if (now - lookedAt < 2000L) {
                    return right;
                }
                lookedAt = now;
                find();
                hv = header.get();
                v = hv != null && hv.isAttachedToWindow() && hv.getWidth() > 0 && hv.getHeight() > 0 ? hv : icons.get();
                fromHeader = v != null && v == hv;
            }
            if (v == null || v.getWidth() <= 0 || v.getHeight() <= 0 || !(v instanceof ViewGroup)) {
                return right;
            }
            float w = v.getWidth();
            float h = v.getHeight();
            float left = right - w;
            float top = cy - h / 2.0f;
            LAYER.setAlpha(Math.round(Math.max(0.0f, Math.min(1.0f, alpha)) * 255.0f));
            LAYER.setColorFilter(!fromHeader && darkIcons() ? new ColorMatrixColorFilter(INVERT) : null);
            int save = canvas.saveLayer(left - w * 0.6f, top - h * 0.2f, right + w * 0.1f, top + h * 1.2f, LAYER);
            canvas.translate(left, top);
            float inkLeft;
            try {
                inkLeft = drawEven(canvas, v, cc.pt());
            } catch (Throwable th) {
                XLog.e("sys icons: even gaps", th);
                canvas.restoreToCount(save);
                save = canvas.saveLayer(left - w * 0.6f, top - h * 0.2f, right + w * 0.1f, top + h * 1.2f, LAYER);
                canvas.translate(left, top);
                drawSkipping(canvas, v);
                inkLeft = 0.0f;
            }
            canvas.restoreToCount(save);
            ok = true;
            return left + inkLeft;
        } catch (Throwable th) {
            XLog.e("sys icons", th);
            return right;
        }
    }

    /** The Wi-Fi is in the right group (the real status bar's icons): the row's own one on the left is left out. */
    static boolean leftWifi(boolean wifi) {
        return wifi && !ok;
    }

    /** Ink gap between the icons, in the Control Center's points (its own row used 5.5). */
    private static final float GAP = 5.5f;
    private static final java.util.ArrayList<View> UNITS = new java.util.ArrayList<>();
    private static final java.util.ArrayList<android.graphics.Matrix> MATS = new java.util.ArrayList<>();
    private static final java.util.WeakHashMap<View, float[]> INK = new java.util.WeakHashMap<>();
    private static android.graphics.Bitmap probe;
    private static final android.graphics.Matrix M = new android.graphics.Matrix();

    /**
     * Draws the group's icons (no mobile signal) one by one, right to left from the last icon's place, with equal
     * gaps between their visible ink (the status bar's own spacing is uneven, and leaving the mobile signal out had
     * put the Wi-Fi against the battery). Returns the leftmost ink edge in the group's coordinates.
     */
    private static float drawEven(Canvas canvas, View group, float pt) {
        UNITS.clear();
        MATS.clear();
        units(group, new android.graphics.Matrix());
        if (UNITS.isEmpty()) {
            return 0.0f;
        }
        long now = android.os.SystemClock.uptimeMillis();
        float gap = GAP * pt;
        float edge = Float.NaN;
        float minInk = group.getWidth();
        for (int i = UNITS.size() - 1; i >= 0; i--) {
            View u = UNITS.get(i);
            android.graphics.Matrix m = MATS.get(i);
            float[] ink = ink(u, m, group, now);
            float dx = Float.isNaN(edge) ? 0.0f : edge - ink[1];
            int save = canvas.save();
            canvas.translate(dx, 0.0f);
            canvas.concat(m);
            u.draw(canvas);
            canvas.restoreToCount(save);
            edge = ink[0] + dx - gap;
            minInk = Math.min(minInk, ink[0] + dx);
        }
        return minInk;
    }

    /** Icons: visible views that aren't plain layout containers (a custom group such as the Wi-Fi view or the
     *  Compose battery is one icon). The matrix maps the icon's own coordinates to the group's. */
    private static void units(View v, android.graphics.Matrix at) {
        if (!(v instanceof ViewGroup)) {
            return;
        }
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c.getVisibility() != View.VISIBLE || c.getAlpha() <= 0.0f || c.getWidth() <= 0 || c.getHeight() <= 0 || mobile(c)) {
                continue;
            }
            android.graphics.Matrix m = new android.graphics.Matrix(at);
            m.preTranslate(c.getLeft(), c.getTop());
            m.preConcat(c.getMatrix());
            if (container(c)) {
                units(c, m);
            } else {
                UNITS.add(c);
                MATS.add(m);
            }
        }
    }

    private static boolean container(View c) {
        if (!(c instanceof ViewGroup)) {
            return false;
        }
        String n = c.getClass().getName();
        if (n.startsWith("android.widget.") || n.startsWith("androidx.constraintlayout.")) {
            return true;
        }
        String s = c.getClass().getSimpleName();
        return s.contains("Container") || s.endsWith("Layout") || s.contains("Group");
    }

    /** The icon's ink left and right in the group's coordinates, measured by drawing it (cached ~0.4 s; its view
     *  bounds where nothing is drawn in software). */
    private static float[] ink(View u, android.graphics.Matrix m, View group, long now) {
        float[] c = INK.get(u);
        if (c != null && now - (long) c[2] < 400L && c[3] == u.getWidth() && c[4] == u.getHeight()) {
            return c;
        }
        int bw = Math.max(1, group.getWidth() * 2);
        int bh = Math.max(1, group.getHeight() * 2);
        int ox = group.getWidth() / 2;
        int oy = group.getHeight() / 2;
        float l = Float.NaN;
        float r = Float.NaN;
        try {
            if (probe == null || probe.getWidth() != bw || probe.getHeight() != bh) {
                probe = android.graphics.Bitmap.createBitmap(bw, bh, android.graphics.Bitmap.Config.ALPHA_8);
            }
            probe.eraseColor(0);
            Canvas pc = new Canvas(probe);
            pc.translate(ox, oy);
            pc.concat(m);
            u.draw(pc);
            java.nio.ByteBuffer buf = java.nio.ByteBuffer.allocate(bw * bh);
            probe.copyPixelsToBuffer(buf);
            byte[] px = buf.array();
            int stride = probe.getRowBytes();
            int minX = bw;
            int maxX = -1;
            for (int y = 0; y < bh; y++) {
                int o = y * stride;
                for (int x = 0; x < minX; x++) {
                    if ((px[o + x] & 0xFF) > 40) {
                        minX = x;
                        break;
                    }
                }
                for (int x = bw - 1; x > maxX; x--) {
                    if ((px[o + x] & 0xFF) > 40) {
                        maxX = x;
                        break;
                    }
                }
            }
            if (maxX >= minX) {
                l = minX - ox;
                r = maxX + 1 - ox;
            }
        } catch (Throwable th) {
            // bounds below
        }
        if (Float.isNaN(l)) {
            android.graphics.RectF b = new android.graphics.RectF(0, 0, u.getWidth(), u.getHeight());
            m.mapRect(b);
            l = b.left;
            r = b.right;
        }
        c = new float[] {l, r, now, u.getWidth(), u.getHeight()};
        INK.put(u, c);
        return c;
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
            if (root != null && root.getClass().getName().endsWith("NotificationShadeWindowView")) {
                View hd = byId(root, "shade_header_system_icons");
                if (hd != null && header.get() != hd) {
                    header = new WeakReference<>(hd);
                    XLog.i("sys icons: One UI's header icons (all it shows by its settings) in the panels' status rows");
                }
            }
        }
        for (Object r : roots) {
            View root = (View) r.getClass().getMethod("getView").invoke(r);
            if (root == null || !root.getClass().getName().endsWith("StatusBarWindowView")) {
                continue;
            }
            View i = byId(root, "system_icons");
            if (i != null) {
                icons = new WeakReference<>(i);
                clock = new WeakReference<>(byId(root, "clock"));
                XLog.i("sys icons: the status bar's system_icons (fallback)");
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

    private static boolean mobile(View v) {
        if (v.getClass().getName().contains("Mobile")) {
            return true;
        }
        try {
            return v.getId() > 0 && v.getResources().getResourceEntryName(v.getId()).contains("mobile");
        } catch (Throwable th) {
            return false;
        }
    }

    private static boolean hasMobile(View v) {
        if (v.getVisibility() != View.VISIBLE) {
            return false;
        }
        if (mobile(v)) {
            return true;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                if (hasMobile(g.getChildAt(i))) {
                    return true;
                }
            }
        }
        return false;
    }

    private static final java.util.ArrayList<float[]> GONE = new java.util.ArrayList<>();

    /** v.draw(canvas) without the mobile signal views; whatever is left of a skipped view moves right by its width. */
    private static void drawSkipping(Canvas canvas, View v) {
        GONE.clear();
        collect(v, 0.0f);
        if (GONE.isEmpty()) {
            v.draw(canvas);
            return;
        }
        drawPart(canvas, v, 0.0f);
    }

    /** Remembers the mobile views' left edge (in the root group's coordinates) and width. */
    private static void collect(View v, float x) {
        if (v.getVisibility() != View.VISIBLE) {
            return;
        }
        if (mobile(v)) {
            GONE.add(new float[] {x, v.getWidth()});
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View c = g.getChildAt(i);
                collect(c, x + c.getLeft() + c.getTranslationX());
            }
        }
    }

    /** Draws v (its left edge at x in the root's coordinates; the canvas is at v's origin). */
    private static void drawPart(Canvas canvas, View v, float x) {
        if (!(v instanceof ViewGroup) || !hasMobile(v)) {
            float shift = 0.0f;
            for (float[] m : GONE) {
                if (m[0] > x) {
                    shift += m[1];
                }
            }
            int save = canvas.save();
            canvas.translate(shift, 0.0f);
            v.draw(canvas);
            canvas.restoreToCount(save);
            return;
        }
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c.getVisibility() != View.VISIBLE || mobile(c) || c.getAlpha() <= 0.0f) {
                continue;
            }
            float cl = c.getLeft() + c.getTranslationX();
            int save = c.getAlpha() < 1.0f
                ? canvas.saveLayerAlpha(null, Math.round(c.getAlpha() * 255.0f))
                : canvas.save();
            canvas.translate(cl, c.getTop() + c.getTranslationY());
            drawPart(canvas, c, x + cl);
            canvas.restoreToCount(save);
        }
    }
}
