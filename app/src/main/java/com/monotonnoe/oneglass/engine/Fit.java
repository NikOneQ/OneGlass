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

    private static boolean bottomDumped;

    /** Temporary: the views in the bottom third of the lock screen, once, to the log. */
    static void dumpBottom(View any) {
        if (bottomDumped) return;
        View root = any.getRootView();
        if (root.getHeight() <= 0) return;
        bottomDumped = true;
        StringBuilder sb = new StringBuilder();
        bottom(root, sb, root.getHeight() * 0.66f, 0);
        XLog.i("fit bottom: " + sb);
    }

    private static void bottom(View v, StringBuilder sb, float fromY, int depth) {
        if (depth > 25 || sb.length() > 3800 || v.getVisibility() != View.VISIBLE) return;
        int[] at = new int[2];
        v.getLocationInWindow(at);
        if (at[1] + v.getHeight() >= fromY && v.getWidth() > 0 && v.getHeight() > 0
                && v.getHeight() < v.getRootView().getHeight() / 3) {
            String name = "";
            try {
                if (v.getId() != View.NO_ID) name = v.getResources().getResourceEntryName(v.getId());
            } catch (Throwable ignored) {
            }
            sb.append(" {").append(v.getClass().getName()).append(' ').append(name).append(" @")
                    .append(at[0]).append(',').append(at[1]).append(' ').append(v.getWidth())
                    .append('x').append(v.getHeight()).append('}');
        }
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) bottom(g.getChildAt(i), sb, fromY, depth + 1);
        }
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
