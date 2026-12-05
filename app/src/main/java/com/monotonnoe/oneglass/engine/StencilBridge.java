package com.monotonnoe.oneglass.engine;

import java.util.Arrays;

/**
 * A stencil font's cuts filled, so each clock digit is one body of glass (9.10). One UI offers
 * a clock font cut as a stencil (a Didone whose 0 is two halves, whose 1, 6, 9, 2 and 7 are
 * cut where their strokes meet). Drawn flat the cuts read as the font's; in glass every piece
 * got a rim and a dark edge of its own, and the digits looked broken.
 *
 * <p>Found from the glyph alone. A digit in pieces closer than 0.9 of its stroke is a stencil,
 * and the narrowest gap between its pieces is the font's cut (15 to 18 px on a 300 px clock,
 * the same knife throughout). The glyph is closed (dilated, then eroded) by a square that
 * bridges gaps up to 1.3 cuts, and of what the closing adds only what bridges a cut is kept:
 * what touches two pieces, or two sides of one piece that lie far apart along it (a ring cut
 * once, as an 8's). What fills a corner of one piece (its two sides meet close by) is left
 * out, so serifs keep their shape; a gap wider than the cut (a 9's ball to its bowl) stays.
 */
final class StencilBridge {
    private StencilBridge() {
    }

    /** Pieces smaller than this share of a stroke squared are specks, not pieces. */
    private static final float PIECE = 0.2f;
    /** Pieces at most this many strokes apart are a stencil's. */
    private static final float STENCIL_GAP = 0.9f;
    /** Boundary points kept per piece to measure the gaps (subsampled past it). */
    private static final int POINTS = 1500;

    /**
     * Fills the stencil cuts of the glyph in {@code a} (alpha 0 to 255, {@code w} x {@code h}
     * px, changed in place). {@code stroke}: the glyph's average stroke (px). {@code known}: the
     * font's cut as another digit showed it (0 when none did); a glyph in one piece is bridged
     * only with it. Returns the cut this glyph shows itself (0: one piece, or none close).
     */
    static float bridge(int[] a, int w, int h, float stroke, float known) {
        int n = w * h;
        if (n == 0 || stroke <= 0f) return 0f;
        int[] lab = new int[n];
        int[] stack = new int[n];
        int pieces = 0;
        int[] area = new int[16];
        for (int i = 0; i < n; i++) {
            if (a[i] < 128 || lab[i] != 0) continue;
            pieces++;
            if (pieces >= area.length) area = Arrays.copyOf(area, area.length * 2);
            area[pieces] = fill(a, lab, stack, w, h, i, pieces);
        }
        float minArea = Math.max(12f, PIECE * stroke * stroke);
        boolean[] big = new boolean[pieces + 1];
        int bigCount = 0;
        for (int p = 1; p <= pieces; p++) {
            big[p] = area[p] >= minArea;
            if (big[p]) bigCount++;
        }
        float found = 0f;
        if (bigCount >= 2) {
            float gap = narrowestGap(lab, w, h, big, pieces);
            if (gap <= STENCIL_GAP * stroke) found = gap;
        }
        float cut = found > 0f ? found : known;
        if (cut <= 0f) return 0f;
        int r = (int) Math.ceil(0.65f * cut) + 1;
        int[] closed = close(a, w, h, r);
        // What the closing adds, in pieces of its own; each kept only where it bridges a cut.
        int[] added = new int[n];
        int[] members = new int[n];
        int[] contact = new int[n];
        int[] seen = new int[n];
        int[] depth = new int[n];
        int stamp = 0;
        float maxArea = (2 * r + 1) * 2.5f * stroke;
        float minCutArea = 0.3f * cut * cut;
        int region = 0;
        for (int i = 0; i < n; i++) {
            if (added[i] != 0 || closed[i] - a[i] <= 8) continue;
            region++;
            // The region's pixels (flood fill over what the closing adds).
            int count = 0;
            int top = 0;
            stack[top++] = i;
            added[i] = region;
            while (top > 0) {
                int q = stack[--top];
                members[count++] = q;
                int x = q % w;
                int y = q / w;
                for (int dy = -1; dy <= 1; dy++) {
                    int yy = y + dy;
                    if (yy < 0 || yy >= h) continue;
                    for (int dx = -1; dx <= 1; dx++) {
                        int xx = x + dx;
                        if (xx < 0 || xx >= w) continue;
                        int o = yy * w + xx;
                        if (added[o] == 0 && closed[o] - a[o] > 8) {
                            added[o] = region;
                            stack[top++] = o;
                        }
                    }
                }
            }
            if (count > maxArea) continue;
            // The pieces it touches, and where.
            int first = 0;
            int second = 0;
            int contacts = 0;
            for (int m = 0; m < count; m++) {
                int q = members[m];
                int x = q % w;
                int y = q / w;
                for (int dy = -1; dy <= 1; dy++) {
                    int yy = y + dy;
                    if (yy < 0 || yy >= h) continue;
                    for (int dx = -1; dx <= 1; dx++) {
                        int xx = x + dx;
                        if (xx < 0 || xx >= w) continue;
                        int o = yy * w + xx;
                        int p = lab[o];
                        if (p == 0 || !big[p]) continue;
                        if (first == 0) {
                            first = p;
                        } else if (p != first && second == 0) {
                            second = p;
                        }
                        if (p == first && contacts < n) contact[contacts++] = o;
                    }
                }
            }
            boolean keep;
            if (first == 0) {
                keep = false;
            } else if (second != 0) {
                keep = true;
            } else if (count < minCutArea) {
                keep = false;
            } else {
                // One piece: a cut when its two sides lie far apart along the piece.
                stamp++;
                int limit = 8 * r;
                int head = 0;
                int tail = 0;
                int start = contact[0];
                stack[tail++] = start;
                seen[start] = stamp;
                depth[start] = 0;
                while (head < tail) {
                    int q = stack[head++];
                    int d = depth[q];
                    if (d >= limit) continue;
                    int x = q % w;
                    int y = q / w;
                    for (int dy = -1; dy <= 1; dy++) {
                        int yy = y + dy;
                        if (yy < 0 || yy >= h) continue;
                        for (int dx = -1; dx <= 1; dx++) {
                            int xx = x + dx;
                            if (xx < 0 || xx >= w) continue;
                            int o = yy * w + xx;
                            if (seen[o] != stamp && lab[o] == first) {
                                seen[o] = stamp;
                                depth[o] = d + 1;
                                stack[tail++] = o;
                            }
                        }
                    }
                }
                keep = false;
                for (int c = 0; c < contacts && !keep; c++) keep = seen[contact[c]] != stamp;
            }
            if (keep) {
                for (int m = 0; m < count; m++) {
                    int q = members[m];
                    a[q] = closed[q];
                }
            }
        }
        return found;
    }

    /** Labels the 8-connected piece holding {@code start}; returns its area. */
    private static int fill(int[] a, int[] lab, int[] stack, int w, int h, int start, int id) {
        int area = 0;
        int top = 0;
        stack[top++] = start;
        lab[start] = id;
        while (top > 0) {
            int q = stack[--top];
            area++;
            int x = q % w;
            int y = q / w;
            for (int dy = -1; dy <= 1; dy++) {
                int yy = y + dy;
                if (yy < 0 || yy >= h) continue;
                for (int dx = -1; dx <= 1; dx++) {
                    int xx = x + dx;
                    if (xx < 0 || xx >= w) continue;
                    int o = yy * w + xx;
                    if (lab[o] == 0 && a[o] >= 128) {
                        lab[o] = id;
                        stack[top++] = o;
                    }
                }
            }
        }
        return area;
    }

    /**
     * The narrowest gap between two of the big pieces (px between their outlines' pixel
     * centres), from their outlines' pixels (subsampled to {@link #POINTS} a piece).
     */
    private static float narrowestGap(int[] lab, int w, int h, boolean[] big, int pieces) {
        int[] count = new int[pieces + 1];
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int p = lab[y * w + x];
                if (p != 0 && big[p] && outline(lab, w, h, x, y, p)) count[p]++;
            }
        }
        int[][] xs = new int[pieces + 1][];
        int[][] ys = new int[pieces + 1][];
        int[] stride = new int[pieces + 1];
        int[] seen = new int[pieces + 1];
        int[] kept = new int[pieces + 1];
        for (int p = 1; p <= pieces; p++) {
            if (!big[p]) continue;
            stride[p] = Math.max(1, (count[p] + POINTS - 1) / POINTS);
            int size = (count[p] + stride[p] - 1) / stride[p];
            xs[p] = new int[size];
            ys[p] = new int[size];
        }
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int p = lab[y * w + x];
                if (p == 0 || !big[p] || !outline(lab, w, h, x, y, p)) continue;
                if (seen[p]++ % stride[p] == 0 && kept[p] < xs[p].length) {
                    xs[p][kept[p]] = x;
                    ys[p][kept[p]] = y;
                    kept[p]++;
                }
            }
        }
        long best = Long.MAX_VALUE;
        for (int p = 1; p <= pieces; p++) {
            if (!big[p]) continue;
            for (int q = p + 1; q <= pieces; q++) {
                if (!big[q]) continue;
                for (int i = 0; i < kept[p]; i++) {
                    int px = xs[p][i];
                    int py = ys[p][i];
                    for (int j = 0; j < kept[q]; j++) {
                        long dx = px - xs[q][j];
                        long dy = py - ys[q][j];
                        long d = dx * dx + dy * dy;
                        if (d < best) best = d;
                    }
                }
            }
        }
        return best == Long.MAX_VALUE ? Float.MAX_VALUE : (float) Math.sqrt(best);
    }

    /** Whether ({@code x}, {@code y}) of piece {@code p} lies on its outline (4 neighbours). */
    private static boolean outline(int[] lab, int w, int h, int x, int y, int p) {
        int i = y * w + x;
        return x == 0 || y == 0 || x == w - 1 || y == h - 1 || lab[i - 1] != p
                || lab[i + 1] != p || lab[i - w] != p || lab[i + w] != p;
    }

    /**
     * {@code a} closed by a square of {@code 2r + 1} px (its dilation eroded), as if the
     * glyph lay on an endless empty ground: worked on a canvas {@code r} px larger each way.
     */
    private static int[] close(int[] a, int w, int h, int r) {
        int ew = w + 2 * r;
        int eh = h + 2 * r;
        int[] e = new int[ew * eh];
        for (int y = 0; y < h; y++) System.arraycopy(a, y * w, e, (y + r) * ew + r, w);
        slide(e, ew, eh, r, true, true);
        slide(e, ew, eh, r, false, true);
        slide(e, ew, eh, r, true, false);
        slide(e, ew, eh, r, false, false);
        int[] out = new int[w * h];
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int i = y * w + x;
                out[i] = Math.max(a[i], e[(y + r) * ew + x + r]);
            }
        }
        return out;
    }

    /**
     * The largest (or smallest) value within {@code r} px along each row (or column), in
     * place; nothing lies past the canvas (0). A monotonic queue: linear in the canvas.
     */
    private static void slide(int[] img, int w, int h, int r, boolean rows, boolean max) {
        int lines = rows ? h : w;
        int len = rows ? w : h;
        int step = rows ? 1 : w;
        int span = 2 * r + 1;
        int[] e = new int[len + 2 * r];
        int[] queue = new int[len + 2 * r];
        for (int l = 0; l < lines; l++) {
            int base = rows ? l * w : l;
            for (int j = 0; j < e.length; j++) {
                int i = j - r;
                e[j] = i < 0 || i >= len ? 0 : img[base + i * step];
            }
            int head = 0;
            int tail = 0;
            for (int j = 0; j < e.length; j++) {
                int v = e[j];
                if (max) {
                    while (tail > head && e[queue[tail - 1]] <= v) tail--;
                } else {
                    while (tail > head && e[queue[tail - 1]] >= v) tail--;
                }
                queue[tail++] = j;
                if (queue[head] <= j - span) head++;
                if (j >= span - 1) img[base + (j - span + 1) * step] = e[queue[head]];
            }
        }
    }
}
