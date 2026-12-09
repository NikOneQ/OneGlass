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

    private static final java.util.Set<String> DUMPED = new java.util.HashSet<>();

    /** Temporary: a card's views once per layout kind (names, places, sizes), to the log. */
    static void dumpOnce(View content) {
        try {
            StringBuilder sb = new StringBuilder();
            dump(content, sb, 0);
            String key = sb.toString().replaceAll("\\[[^\\]]*\\]|\"[^\"]*\"", "");
            if (DUMPED.size() > 20 || !DUMPED.add(key)) return;
            XLog.i("fit card " + content.getHeight() + "px: " + sb);
        } catch (Throwable t) {
            XLog.e("fit dump", t);
        }
    }

    private static void dump(View v, StringBuilder sb, int depth) {
        if (depth > 9 || sb.length() > 3500) return;
        if (v.getVisibility() != View.VISIBLE) return;
        String name = "";
        try {
            if (v.getId() != View.NO_ID) name = v.getResources().getResourceEntryName(v.getId());
        } catch (Throwable ignored) {
        }
        sb.append(" {").append(v.getClass().getSimpleName()).append(' ').append(name)
                .append(" [").append(v.getLeft()).append(',').append(v.getTop()).append(' ')
                .append(v.getWidth()).append('x').append(v.getHeight()).append(" ty")
                .append(Math.round(v.getTranslationY())).append(" a")
                .append(Math.round(v.getAlpha() * 100)).append(']');
        if (v instanceof android.widget.TextView) {
            CharSequence t = ((android.widget.TextView) v).getText();
            sb.append(" \"").append(t == null ? "" : t.length() > 12 ? t.subSequence(0, 12) : t)
                    .append("\" lines").append(((android.widget.TextView) v).getLineCount());
        }
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) dump(g.getChildAt(i), sb, depth + 1);
        }
        sb.append('}');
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
