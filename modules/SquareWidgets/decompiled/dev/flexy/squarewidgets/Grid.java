package dev.flexy.squarewidgets;

import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* loaded from: classes.dex */
final class Grid {
    private static final float DEFAULT_MARGIN = 0.04f;
    private static final int MAX_DEPTH = 3;
    private static final Map<ViewGroup, Boolean> PAGES = new WeakHashMap();
    private static final long RESET_MS = 2000;
    private static final int RESET_SAMPLES = 6;
    private static final Tally SMALLER;
    private static final Tally TALLY;
    private static float[] best;
    private static long bestSeenAt;

    static {
        TALLY = new Tally();
        SMALLER = new Tally();
    }

    private Grid() {
    }

    static float[] metrics(ViewGroup viewGroup, View view) {
        float[] iconMetrics;
        float[] fArr = best;
        if (fArr != null) {
            return fArr;
        }
        iconMetrics = Entry.iconMetrics(viewGroup, view);
        return iconMetrics;
    }

    static float[] child(View view, float[] fArr) {
        float[] picture;
        ViewParent parent = view.getParent();
        if (parent instanceof ViewGroup) {
            PAGES.put((ViewGroup) parent, Boolean.TRUE);
        }
        if (fArr != null && fArr.length >= 2 && fArr[1] > 0.0f && (picture = picture(view, 0.0f, 0)) != null) {
            sample(Math.round(picture[0]), picture[1], fArr[0]);
        }
        float[] fArr2 = best;
        return fArr2 != null ? fArr2 : fArr;
    }

    private static void sample(int i, float f, float f2) {
        if (i <= 0) {
            return;
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        int max = Math.max(0, Math.round(f2 - f));
        if (i > TALLY.tile) {
            TALLY.restart(i);
            SMALLER.restart(-1);
        }
        if (i == TALLY.tile) {
            TALLY.add(max, f);
            bestSeenAt = uptimeMillis;
            SMALLER.restart(-1);
        } else {
            if (i > SMALLER.tile) {
                SMALLER.restart(i);
            }
            if (i == SMALLER.tile) {
                SMALLER.add(max, f);
            }
            if (SMALLER.count >= RESET_SAMPLES && uptimeMillis - bestSeenAt > RESET_MS) {
                TALLY.copy(SMALLER);
                SMALLER.restart(-1);
                bestSeenAt = uptimeMillis;
            }
        }
        float[] fArr = best;
        float[] icon = TALLY.icon();
        if (icon == null) {
            return;
        }
        if (fArr == null || Math.abs(fArr[0] - icon[0]) > 0.5f || Math.abs(fArr[1] - icon[1]) > 0.5f) {
            best = icon;
            Entry.log("1.31: icon for every page: top " + Math.round(icon[0]) + ", size " + Math.round(icon[1]) + " (picture " + TALLY.tile + " px, margin " + TALLY.margin() + (fArr == null ? "" : "; was top " + Math.round(fArr[0]) + ", size " + Math.round(fArr[1])) + ")", null);
            layOutAgain();
        }
    }

    private static final class Tally {
        int count;
        final Map<Integer, int[]> margins;
        int tile;
        float top;

        private Tally() {
            this.tile = -1;
            this.margins = new HashMap();
        }

        void restart(int i) {
            this.tile = i;
            this.count = 0;
            this.margins.clear();
        }

        void add(int i, float f) {
            this.count++;
            this.top = f;
            int[] iArr = this.margins.get(Integer.valueOf(i));
            if (iArr != null) {
                iArr[0] = iArr[0] + 1;
            } else {
                this.margins.put(Integer.valueOf(i), new int[]{1});
            }
        }

        void copy(Tally tally) {
            this.tile = tally.tile;
            this.count = tally.count;
            this.top = tally.top;
            this.margins.clear();
            for (Map.Entry<Integer, int[]> entry : tally.margins.entrySet()) {
                this.margins.put(entry.getKey(), new int[]{entry.getValue()[0]});
            }
        }

        int margin() {
            int i = -1;
            int i2 = 0;
            for (Map.Entry<Integer, int[]> entry : this.margins.entrySet()) {
                int intValue = entry.getKey().intValue();
                int i3 = entry.getValue()[0];
                if (intValue > 1 && (i3 > i2 || (i3 == i2 && intValue < i))) {
                    i2 = i3;
                    i = intValue;
                }
            }
            return i >= 0 ? i : Math.round(this.tile * Grid.DEFAULT_MARGIN);
        }

        float[] icon() {
            if (this.tile <= 0 || this.count == 0) {
                return null;
            }
            float min = Math.min(margin(), this.tile / Grid.MAX_DEPTH);
            return new float[]{this.top + min, this.tile - (min * 2.0f)};
        }
    }

    private static float[] picture(View view, float f, int i) {
        if (view.getVisibility() != 0) {
            return null;
        }
        if (view instanceof TextView) {
            Drawable drawable = ((TextView) view).getCompoundDrawables()[1];
            if (drawable == null || drawable.getBounds().isEmpty()) {
                return null;
            }
            return new float[]{drawable.getBounds().height(), view.getPaddingTop() + f};
        }
        if (i >= MAX_DEPTH || !(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
            float[] picture = picture(viewGroup.getChildAt(i2), r0.getTop() + f, i + 1);
            if (picture != null) {
                return picture;
            }
        }
        return null;
    }

    private static void layOutAgain() {
        Iterator it = new ArrayList(Entry.FRAME.keySet()).iterator();
        while (it.hasNext()) {
            View view = (View) it.next();
            if (view != null) {
                view.post(new Relayout(view));
            }
        }
        Iterator it2 = new ArrayList(PAGES.keySet()).iterator();
        while (it2.hasNext()) {
            ViewGroup viewGroup = (ViewGroup) it2.next();
            if (viewGroup != null) {
                viewGroup.post(new Relayout(viewGroup));
            }
        }
    }

    private static final class Relayout implements Runnable {
        private final View view;

        Relayout(View view) {
            this.view = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.view.requestLayout();
        }
    }
}
