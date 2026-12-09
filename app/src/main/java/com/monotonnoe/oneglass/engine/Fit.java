package com.monotonnoe.oneglass.engine;

import android.view.View;

/**
 * Sizes on the lock screen that follow the screen: the cover, the unfolded screen in both
 * orientations and ordinary phones. One iOS point is min(short side / 393, long side / 852) px,
 * the iPhone frame fitted into this screen, kept between 0.9 and 1.15 dp so that things keep
 * their physical size. (The old fractions of the screen's width made everything about twice as
 * big on the unfolded Fold and ran the buttons into the text above them on the wide cover.)
 */
final class Fit {
    private Fit() {}

    /** Pixels per iOS point for the screen {@code v} is on. */
    static float unit(View v) {
        float d = v.getResources().getDisplayMetrics().density;
        View r = v.getRootView();
        int w = r.getWidth(), h = r.getHeight();
        if (w <= 0 || h <= 0) return d;
        float u = Math.min(Math.min(w, h) / 393f, Math.max(w, h) / 852f);
        return Math.max(0.9f * d, Math.min(1.15f * d, u));
    }

    /** The iPhone's 393 pt width on this screen: stands in for the screen's width in fractions. */
    static float width(View v) {
        return 393f * unit(v);
    }

    private static int[] barRect;
    private static long barAt;

    /**
     * The Now Bar's card (One UI's face widget plugin, nowbar_cardview_background) on the
     * window: {left, top, right, bottom}, or null when it is not shown. Looked up at most every
     * 300 ms.
     */
    static int[] nowBar(View any) {
        long now = android.os.SystemClock.uptimeMillis();
        if (now - barAt < 300) return barRect;
        barAt = now;
        View bar = find(any.getRootView(), "nowbar_cardview_background", 0);
        if (bar == null || !bar.isShown() || bar.getWidth() <= 0 || bar.getHeight() <= 0) {
            barRect = null;
            return null;
        }
        int[] at = new int[2];
        bar.getLocationInWindow(at);
        barRect = new int[]{at[0], at[1], at[0] + bar.getWidth(), at[1] + bar.getHeight()};
        return barRect;
    }

    private static View find(View v, String name, int depth) {
        if (depth > 30 || v.getVisibility() != View.VISIBLE) return null;
        if (v.getId() != View.NO_ID) {
            try {
                if (name.equals(v.getResources().getResourceEntryName(v.getId()))) return v;
            } catch (Throwable ignored) {
            }
        }
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View f = find(g.getChildAt(i), name, depth + 1);
                if (f != null) return f;
            }
        }
        return null;
    }

    /** Whether a digit's alpha mask is faint: its strongest pixel well below opaque. */
    static boolean faint(android.graphics.Bitmap mask) {
        try {
            if (mask == null || mask.getConfig() != android.graphics.Bitmap.Config.ALPHA_8) {
                return false;
            }
            java.nio.ByteBuffer b = java.nio.ByteBuffer.allocate(mask.getRowBytes() * mask.getHeight());
            mask.copyPixelsToBuffer(b);
            byte[] a = b.array();
            int max = 0;
            for (byte x : a) {
                int v = x & 0xFF;
                if (v > max) {
                    max = v;
                    if (max >= 240) return false;
                }
            }
            // Nothing drawn at all is an empty digit, handled as such: not faint.
            return max > 0;
        } catch (Throwable t) {
            return false;
        }
    }

    /** A notification's text size: 3.93 % of the card's width as before, at most 15.5 dp. */
    static float text(View card) {
        float d = card.getResources().getDisplayMetrics().density;
        float w = 0.0393f * card.getWidth();
        return w > 0f ? Math.min(w, 15.5f * d) : 15.5f * d;
    }

    /**
     * The right edge for a card's time: 16 dp in from the card's right, or 8 dp left of a
     * picture One UI shows on the right (android:id/right_icon), so it is not drawn under it.
     */
    static float timeRight(View card, float d) {
        float r = card.getWidth() - 16f * d;
        int id = card.getResources().getIdentifier("right_icon", "id", "android");
        View p = id != 0 ? card.findViewById(id) : null;
        if (p != null && p.isShown() && p.getWidth() > 0) {
            float x = 0f;
            for (View q = p; q != null && q != card; ) {
                x += q.getLeft() + q.getTranslationX();
                q = q.getParent() instanceof View ? (View) q.getParent() : null;
            }
            r = Math.min(r, x - 8f * d);
        }
        return r;
    }
}
