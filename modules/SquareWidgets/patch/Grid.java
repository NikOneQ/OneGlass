package dev.flexy.squarewidgets;

import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * One icon for every Home screen page (SquareWidgets 1.29 - 1.31).
 *
 * <p>1.28 measured "the icon" on each page: the first child with an icon, by the opaque rows
 * of its picture. That could be a folder, whose translucent background counts as empty (its
 * "icon" was the small previews inside, about 96 px high and lower down, against 209), so the
 * page's widgets came out small and the folder sat higher than the apps; and a page without
 * icons centred its widgets in One UI's cells. 1.30 took the largest icon instead, which could
 * be a square picture filling its whole box (226 px), a little larger than the icons.
 *
 * <p>1.31: the icon is the usual app icon: among the icons with the largest picture, the
 * opaque margin above the squircle that most of them have (a badge below it changes nothing;
 * a glyph, a folder's previews or a picture that cannot be read are fewer), the squircle
 * centred in its picture. Every widget is sized and placed by it and every child of a page
 * (apps, folders, widgets) is lined up in its row by it. When it changes, the widgets and the
 * pages are laid out again. When all icons get a smaller picture (another grid), it starts
 * again from them.
 */
final class Grid {
    /** A smaller picture for this long, in this many icons: the icons changed size. */
    private static final long RESET_MS = 2000;
    private static final int RESET_SAMPLES = 6;
    private static final int MAX_DEPTH = 3;
    /** Where no picture can be read: One UI's squircle fills 92 % of its picture's height. */
    private static final float DEFAULT_MARGIN = 0.04f;

    /** {top of the icon in its cell, its height}: the icon every page is laid out by. */
    private static float[] best;
    private static final Tally TALLY = new Tally();
    private static final Tally SMALLER = new Tally();
    private static long bestSeenAt;
    private static final Map<ViewGroup, Boolean> PAGES = new WeakHashMap<>();

    private Grid() {
    }

    /** Entry.square(): the icon to size and place a widget by. */
    static float[] metrics(ViewGroup cellLayout, View cellChild) {
        float[] b = best;
        return b != null ? b : Entry.access$1200(cellLayout, cellChild);
    }

    /**
     * Entry.evenRows(), for each child of a page as it is laid out ({@code own}: its own icon,
     * null when it has none): the icon it is lined up by.
     */
    static float[] child(View view, float[] own) {
        ViewParent parent = view.getParent();
        if (parent instanceof ViewGroup) PAGES.put((ViewGroup) parent, Boolean.TRUE);
        if (own != null && own.length >= 2 && own[1] > 0f) {
            float[] p = picture(view, 0f, 0);
            if (p != null) sample(Math.round(p[0]), p[1], own[0]);
        }
        float[] b = best;
        return b != null ? b : own;
    }

    /** One icon: the height of its picture, the picture's top and its opaque top in its cell. */
    private static void sample(int tile, float top, float opaqueTop) {
        if (tile <= 0) return;
        long now = SystemClock.uptimeMillis();
        int margin = Math.max(0, Math.round(opaqueTop - top));
        if (tile > TALLY.tile) {
            TALLY.restart(tile);
            SMALLER.restart(-1);
        }
        if (tile == TALLY.tile) {
            TALLY.add(margin, top);
            bestSeenAt = now;
            SMALLER.restart(-1);
        } else {
            if (tile > SMALLER.tile) SMALLER.restart(tile);
            if (tile == SMALLER.tile) SMALLER.add(margin, top);
            if (SMALLER.count >= RESET_SAMPLES && now - bestSeenAt > RESET_MS) {
                TALLY.copy(SMALLER);
                SMALLER.restart(-1);
                bestSeenAt = now;
            }
        }
        float[] was = best;
        float[] icon = TALLY.icon();
        if (icon == null) return;
        if (was == null || Math.abs(was[0] - icon[0]) > 0.5f || Math.abs(was[1] - icon[1]) > 0.5f) {
            best = icon;
            Entry.access$100("1.31: icon for every page: top " + Math.round(icon[0]) + ", size "
                    + Math.round(icon[1]) + " (picture " + TALLY.tile + " px, margin "
                    + TALLY.margin() + (was == null ? "" : "; was top " + Math.round(was[0])
                    + ", size " + Math.round(was[1])) + ")", null);
            layOutAgain();
        }
    }

    /** The icons with one picture size: how often each margin was seen. */
    private static final class Tally {
        int tile = -1;
        int count;
        float top;
        final Map<Integer, int[]> margins = new HashMap<>();

        void restart(int t) {
            tile = t;
            count = 0;
            margins.clear();
        }

        void add(int margin, float pictureTop) {
            count++;
            top = pictureTop;
            int[] n = margins.get(margin);
            if (n == null) margins.put(margin, new int[]{1});
            else n[0]++;
        }

        void copy(Tally o) {
            tile = o.tile;
            count = o.count;
            top = o.top;
            margins.clear();
            for (Map.Entry<Integer, int[]> e : o.margins.entrySet()) {
                margins.put(e.getKey(), new int[]{e.getValue()[0]});
            }
        }

        /** The margin most icons have (a picture that could not be read counts last). */
        int margin() {
            int bestMargin = -1;
            int bestCount = 0;
            for (Map.Entry<Integer, int[]> e : margins.entrySet()) {
                int m = e.getKey();
                int n = e.getValue()[0];
                if (m <= 1) continue;
                if (n > bestCount || (n == bestCount && m < bestMargin)) {
                    bestMargin = m;
                    bestCount = n;
                }
            }
            return bestMargin >= 0 ? bestMargin : Math.round(DEFAULT_MARGIN * tile);
        }

        /** {top, height} of the squircle in its cell: centred in its picture. */
        float[] icon() {
            if (tile <= 0 || count == 0) return null;
            int m = Math.min(margin(), tile / 3);
            return new float[]{top + m, tile - 2f * m};
        }
    }

    /** The icon's picture in this child, found as Entry.findIcon finds it: {height, top}. */
    private static float[] picture(View v, float offset, int depth) {
        if (v.getVisibility() != View.VISIBLE) return null;
        if (v instanceof TextView) {
            Drawable d = ((TextView) v).getCompoundDrawables()[1];
            if (d == null || d.getBounds().isEmpty()) return null;
            return new float[]{d.getBounds().height(), v.getPaddingTop() + offset};
        }
        if (depth >= MAX_DEPTH || !(v instanceof ViewGroup)) return null;
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            float[] p = picture(c, c.getTop() + offset, depth + 1);
            if (p != null) return p;
        }
        return null;
    }

    /** The icon changed: the widgets measured again and the pages laid out again. */
    private static void layOutAgain() {
        Map<View, int[]> frames = Entry.access$700();
        for (View v : new ArrayList<>(frames.keySet())) {
            if (v != null) v.post(new Relayout(v));
        }
        for (ViewGroup g : new ArrayList<>(PAGES.keySet())) {
            if (g != null) g.post(new Relayout(g));
        }
    }

    private static final class Relayout implements Runnable {
        private final View view;

        Relayout(View view) {
            this.view = view;
        }

        @Override
        public void run() {
            view.requestLayout();
        }
    }
}
