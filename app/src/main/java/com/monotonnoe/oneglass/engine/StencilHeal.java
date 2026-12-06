package com.monotonnoe.oneglass.engine;

import java.util.ArrayList;
import java.util.List;

/**
 * A stencil font's cuts healed along the glyph's own outline, so each clock digit is one body
 * of glass (9.11). One UI offers a clock font cut as a stencil (a Didone: its 0 in two halves,
 * its 1's flag, its 2's base and its 7's bar cut off their strokes). Drawn flat the cuts read
 * as the font's; in glass every piece got a rim of its own and the digits looked broken.
 * 9.10 closed the gaps with a square (dilated, then eroded): the cuts were filled, but the
 * fill kept a square's edges, not the glyph's, and every joint showed a step or a wall.
 *
 * <p>A knife leaves two straight faces, parallel, a knife's width apart, the stroke's outline
 * running on past their corners. Found from the outline (closed polylines: the font's own
 * path, or one traced from the pixels): a face is a straight piece of outline with corners at
 * both ends, and its cut is the face looking back at it, antiparallel, closer than 0.9 of a
 * stroke, with nothing between. The bridge is the strip between them, closed on each side as
 * the outline ran before the knife: from a face's corner to the other face's corner across a
 * stroke cut through (a chord, the outline's own course over a few pixels), or along the
 * outline's tangent until it meets the other face where that face runs on (a stroke cut off
 * where it joins another: the 1's flag, the 2's base, the 7's bar). The bridges are drawn into
 * the glyph's alpha with their own antialiasing, a pixel into each face, so no seam is left.
 */
final class StencilHeal {
    private StencilHeal() {
    }

    /** Faces at most this many strokes apart are a stencil's cut (9.16: was 0.9, which bridged the gap at the tail of a 5). */
    private static final float MAX_GAP = 0.5f;
    /** A face ends in corners: its outline turns by at least this much there (degrees). */
    private static final float CORNER = 35f;
    /** A bridge reaches this far (px) into each face, so it joins the glyph without a seam. */
    private static final float INTO = 1f;

    /** The cuts found: their bridges (polygons, x y pairs) and the knives' widths (px). */
    static final class Cuts {
        final List<float[]> bridges = new ArrayList<>();
        final List<Float> widths = new ArrayList<>();

        /** The median knife width (px; 0 when none). */
        float width() {
            if (widths.isEmpty()) return 0f;
            float[] w = new float[widths.size()];
            for (int i = 0; i < w.length; i++) w[i] = widths.get(i);
            java.util.Arrays.sort(w);
            return w[w.length / 2];
        }
    }

    /** One straight piece of outline: a face when it has corners at both ends. */
    private static final class Seg {
        int index;
        int contour;
        /** Its first and last vertex in the contour. */
        int first;
        int last;
        float ax;
        float ay;
        float bx;
        float by;
        /** Unit direction a to b, and the unit normal pointing out of the glyph. */
        float dx;
        float dy;
        float nx;
        float ny;
        float len;
        boolean cornerA;
        boolean cornerB;
    }

    /**
     * The cuts of the glyph outlined by {@code contours} (closed polylines, x y pairs, in px;
     * the glyph is where they wind) and the bridges that fill them. {@code stroke}: the glyph's
     * average stroke (px). {@code traced}: an outline traced from pixels (corners rounded over
     * a pixel, edges within a quarter pixel), not the font's own.
     */
    static Cuts find(List<float[]> contours, float stroke, boolean traced) {
        Cuts out = new Cuts();
        if (contours.isEmpty() || stroke <= 0f) return out;
        float cosParallel = (float) Math.cos(Math.toRadians(traced ? 8 : 4));
        float minFace = traced ? 2f : 1f;
        // The outline's direction beside a corner: past its rounding, over a few pixels.
        float skip = traced ? 1f : 0f;
        float span = traced ? 2.5f : 0.75f;
        List<Seg> segs = new ArrayList<>();
        float[] p = new float[2];
        float[] q = new float[2];
        for (int k = 0; k < contours.size(); k++) {
            float[] c = contours.get(k);
            int n = c.length / 2;
            if (n < 3) continue;
            for (int i = 0; i < n; i++) {
                int j = (i + 1) % n;
                float ax = c[2 * i];
                float ay = c[2 * i + 1];
                float bx = c[2 * j];
                float by = c[2 * j + 1];
                float len = (float) Math.hypot(bx - ax, by - ay);
                if (len < minFace) continue;
                float dx = (bx - ax) / len;
                float dy = (by - ay) / len;
                // Out of the glyph: the side where nothing winds.
                float mx = (ax + bx) * 0.5f;
                float my = (ay + by) * 0.5f;
                boolean left = winding(contours, mx + 0.35f * dy, my - 0.35f * dx) != 0;
                boolean right = winding(contours, mx - 0.35f * dy, my + 0.35f * dx) != 0;
                if (left == right) continue;
                Seg s = new Seg();
                s.index = segs.size();
                s.contour = k;
                s.first = i;
                s.last = j;
                s.ax = ax;
                s.ay = ay;
                s.bx = bx;
                s.by = by;
                s.dx = dx;
                s.dy = dy;
                s.nx = left ? -dy : dy;
                s.ny = left ? dx : -dx;
                s.len = len;
                // The outline coming into a, and leaving b.
                walk(c, i, -1, skip, p);
                walk(c, i, -1, skip + span, q);
                s.cornerA = angle(p[0] - q[0], p[1] - q[1], dx, dy) >= CORNER;
                walk(c, j, 1, skip, p);
                walk(c, j, 1, skip + span, q);
                s.cornerB = angle(q[0] - p[0], q[1] - p[1], dx, dy) >= CORNER;
                segs.add(s);
            }
        }
        float maxGap = MAX_GAP * stroke;
        for (Seg s : segs) {
            if (!s.cornerA || !s.cornerB) continue;
            Seg best = null;
            float bestGap = Float.MAX_VALUE;
            for (Seg l : segs) {
                if (l == s || s.dx * l.dx + s.dy * l.dy > -cosParallel) continue;
                // A cut between two faces is bridged once, from the shorter (equal: by order).
                boolean lFace = l.cornerA && l.cornerB;
                if (lFace && (l.len < s.len || (l.len == s.len && l.index < s.index))) continue;
                float gap = facing(contours, s, l, maxGap);
                if (gap > 0f && gap < bestGap) {
                    bestGap = gap;
                    best = l;
                }
            }
            if (best == null) continue;
            float[] bridge = bridge(contours, s, best, bestGap, traced);
            if (bridge != null) {
                out.bridges.add(bridge);
                out.widths.add(bestGap);
            }
        }
        return out;
    }

    /**
     * The knife's width between face {@code s} and {@code l} when they are a cut's two faces
     * (antiparallel already): looking at each other, at most {@code maxGap} apart, beside each
     * other for half of {@code s} at least, with nothing between. Otherwise 0.
     */
    private static float facing(List<float[]> cs, Seg s, Seg l, float maxGap) {
        // Each looks at the other.
        float g1 = s.nx * (l.ax + l.bx - s.ax - s.bx) * 0.5f + s.ny * (l.ay + l.by - s.ay - s.by) * 0.5f;
        float g2 = l.nx * (s.ax + s.bx - l.ax - l.bx) * 0.5f + l.ny * (s.ay + s.by - l.ay - l.by) * 0.5f;
        if (g1 <= 0.3f || g2 <= 0.3f || s.nx * l.nx + s.ny * l.ny > 0f) return 0f;
        // Beside each other, along s.
        float sLo = s.dx * s.ax + s.dy * s.ay;
        float sHi = s.dx * s.bx + s.dy * s.by;
        float la = s.dx * l.ax + s.dy * l.ay;
        float lb = s.dx * l.bx + s.dy * l.by;
        float lo = Math.max(sLo, Math.min(la, lb));
        float hi = Math.min(sHi, Math.max(la, lb));
        if (hi - lo < Math.max(1f, 0.5f * s.len)) return 0f;
        // The gap all the way they are beside each other; its width in the middle.
        float mid = (lo + hi) * 0.5f;
        float gap = gapAt(s, l, mid);
        float gLo = gapAt(s, l, lo);
        float gHi = gapAt(s, l, hi);
        if (Math.min(gLo, gHi) < 0.3f || Math.max(gLo, gHi) > maxGap) return 0f;
        // Nothing between: no glyph halfway across, and no outline crossed on the way.
        for (float u : new float[]{lo + 0.2f * (hi - lo), mid, hi - 0.2f * (hi - lo)}) {
            float g = gapAt(s, l, u);
            float x = s.ax + s.dx * (u - sLo) + s.nx * g * 0.5f;
            float y = s.ay + s.dy * (u - sLo) + s.ny * g * 0.5f;
            if (winding(cs, x, y) != 0) return 0f;
        }
        float x0 = s.ax + s.dx * (mid - sLo) + s.nx * 0.05f;
        float y0 = s.ay + s.dy * (mid - sLo) + s.ny * 0.05f;
        float x1 = s.ax + s.dx * (mid - sLo) + s.nx * (gap - 0.05f);
        float y1 = s.ay + s.dy * (mid - sLo) + s.ny * (gap - 0.05f);
        if (crosses(cs, x0, y0, x1, y1)) return 0f;
        return gap;
    }

    /** The distance from {@code s}'s line to {@code l}'s, at {@code u} along {@code s}. */
    private static float gapAt(Seg s, Seg l, float u) {
        // The point of s's line at u, then along s's normal to l's line.
        float sLo = s.dx * s.ax + s.dy * s.ay;
        float px = s.ax + s.dx * (u - sLo);
        float py = s.ay + s.dy * (u - sLo);
        float den = l.nx * s.nx + l.ny * s.ny;
        if (Math.abs(den) < 1e-3f) return Float.MAX_VALUE;
        return (l.nx * (l.ax - px) + l.ny * (l.ay - py)) / den;
    }

    /**
     * The bridge across the cut between face {@code s} and face {@code l} (null when it
     * cannot be closed): {@code s}'s face, then on each side across to {@code l}'s line as the
     * outline ran there, reaching {@link #INTO} px into both faces.
     */
    private static float[] bridge(List<float[]> cs, Seg s, Seg l, float gap, boolean traced) {
        float[] c = cs.get(s.contour);
        float tLo = s.dx * s.ax + s.dy * s.ay;
        // l's two ends: the one beside s's start (a) and the one beside its end (b).
        float la = s.dx * l.ax + s.dy * l.ay;
        float lb = s.dx * l.bx + s.dy * l.by;
        float loX = la < lb ? l.ax : l.bx;
        float loY = la < lb ? l.ay : l.by;
        float hiX = la < lb ? l.bx : l.ax;
        float hiY = la < lb ? l.by : l.ay;
        float[] q0 = across(cs, c, s, l, true, loX, loY, gap, traced);
        float[] q1 = across(cs, c, s, l, false, hiX, hiY, gap, traced);
        float t0 = s.dx * q0[0] + s.dy * q0[1];
        float t1 = s.dx * q1[0] + s.dy * q1[1];
        if (t1 - t0 < 0.5f) {
            // The two sides crossed (an outline carried too far): the corners' chords.
            q0 = new float[]{loX, loY};
            q1 = new float[]{hiX, hiY};
            if ((s.dx * hiX + s.dy * hiY) - (s.dx * loX + s.dy * loY) < 0.5f) return null;
        }
        // Each side carried a pixel on into both faces.
        float[] a = new float[]{s.ax, s.ay};
        float[] b = new float[]{s.bx, s.by};
        extend(a, q0, s.nx, s.ny);
        extend(b, q1, s.nx, s.ny);
        if (Float.isNaN(a[0]) || Float.isNaN(b[0])) return null;
        return new float[]{a[0], a[1], b[0], b[1], q1[0], q1[1], q0[0], q0[1]};
    }

    /**
     * The side's segment {@code from} (on the near face) to {@code to} (across), carried
     * {@link #INTO} px on into both faces, in place ({@code nx}, {@code ny}: the near face's
     * normal, toward the far face).
     */
    private static void extend(float[] from, float[] to, float nx, float ny) {
        float vx = from[0] - to[0];
        float vy = from[1] - to[1];
        float depth = -(nx * vx + ny * vy);
        if (depth <= 0f) {
            from[0] = Float.NaN;
            return;
        }
        // A side running nearly along the faces is left as it is (carried on, it would run
        // a long way past the corner).
        if (depth < 0.15f * (float) Math.hypot(vx, vy)) return;
        float k = INTO / depth;
        from[0] += vx * k;
        from[1] += vy * k;
        to[0] -= vx * k;
        to[1] -= vy * k;
    }

    /**
     * Where the outline beside {@code s}'s start ({@code start}) or end corner meets the far
     * face {@code l}. A stroke cut through: the far face ends beside this corner, in a corner
     * of its own ({@code endX}, {@code endY}), and the outline ran straight from one to the
     * other (a chord). A stroke cut off where it joins another: the far face runs on past this
     * corner (the other stroke's side), and the outline met it where its tangent, carried
     * across, does. A far face ending well short of this corner (a rounded end): the outline
     * the tangent meets beyond it.
     */
    private static float[] across(List<float[]> cs, float[] c, Seg s, Seg l, boolean start,
            float endX, float endY, float gap, boolean traced) {
        float cx = start ? s.ax : s.bx;
        float cy = start ? s.ay : s.by;
        float[] chord = {endX, endY};
        float tol = Math.max(1f, 0.35f * gap);
        // Along s, outward on this side: this corner, and how far past it the far face ends.
        float sign = start ? -1f : 1f;
        float corner = sign * (s.dx * cx + s.dy * cy);
        float past = sign * (s.dx * endX + s.dy * endY) - corner;
        // The outline's tangent at the corner, running away from the face, carried back
        // across the cut toward the far face.
        float[] t = tangent(c, start ? s.first : s.last, start ? -1 : 1, traced);
        float px = Float.NaN;
        float py = Float.NaN;
        float lambda = 0f;
        float ex = 0f;
        float ey = 0f;
        if (t != null) {
            ex = -t[0];
            ey = -t[1];
            float den = l.nx * ex + l.ny * ey;
            if (ex * s.nx + ey * s.ny >= 0.25f && Math.abs(den) > 1e-3f) {
                lambda = (l.nx * (l.ax - cx) + l.ny * (l.ay - cy)) / den;
                if (lambda > 0f) {
                    px = cx + ex * lambda;
                    py = cy + ey * lambda;
                }
            }
        }
        boolean carried = !Float.isNaN(px);
        // The tangent reaches the far face's corner (a straight stroke, cut at a slant).
        if (carried && Math.abs(sign * (s.dx * px + s.dy * py) - corner - past) <= tol) return chord;
        if (past <= tol) {
            // The far face ends beside this corner: a stroke cut through, its outline curving.
            if (past >= -tol || !carried) return chord;
            // ... or well short of it: the outline the tangent meets beyond it, if near.
            float[] hit = ray(cs, cx, cy, ex, ey, lambda * 1.5f + 2f);
            if (hit != null && s.nx * (hit[0] - cx) + s.ny * (hit[1] - cy) >= 0.6f * gap) return hit;
            return chord;
        }
        // The far face runs on past this corner: a stroke cut off where it joins another.
        if (carried) {
            float along = sign * (s.dx * px + s.dy * py) - corner;
            if (along >= -tol && along <= past + tol) return new float[]{px, py};
            float[] hit = ray(cs, cx, cy, ex, ey, lambda * 1.5f + 2f);
            if (hit != null && s.nx * (hit[0] - cx) + s.ny * (hit[1] - cy) >= 0.6f * gap) return hit;
        }
        // Square across onto the far face's line.
        float d = l.nx * (l.ax - cx) + l.ny * (l.ay - cy);
        return new float[]{cx + l.nx * d, cy + l.ny * d};
    }

    /**
     * The outline's unit tangent at vertex {@code v} of {@code c}, running away from it in
     * {@code dir} (+1 forward, -1 back): its direction a little way along, extrapolated back
     * to the corner from two spans (a curve's turn taken out). Null for a contour too short.
     */
    private static float[] tangent(float[] c, int v, int dir, boolean traced) {
        float skip = traced ? 1f : 0f;
        float span = traced ? 2.5f : 0.75f;
        float[] p0 = new float[2];
        float[] p1 = new float[2];
        float[] p2 = new float[2];
        walk(c, v, dir, skip, p0);
        walk(c, v, dir, skip + span, p1);
        walk(c, v, dir, skip + 2f * span, p2);
        double a1 = Math.atan2(p1[1] - p0[1], p1[0] - p0[0]);
        double a2 = Math.atan2(p2[1] - p1[1], p2[0] - p1[0]);
        if (Math.hypot(p1[0] - p0[0], p1[1] - p0[1]) < 0.25 * span) return null;
        double turn = a2 - a1;
        while (turn > Math.PI) turn -= 2 * Math.PI;
        while (turn < -Math.PI) turn += 2 * Math.PI;
        // The first span's direction holds at its middle: back to the corner from there.
        double at = a1 - turn * (skip + 0.5 * span) / span;
        // A corner beyond (the outline turns hard again) is not this side's course.
        if (Math.abs(turn) > Math.toRadians(30)) at = a1;
        return new float[]{(float) Math.cos(at), (float) Math.sin(at)};
    }

    /** The first outline a ray from (x, y) along unit (dx, dy) meets within {@code max} px. */
    private static float[] ray(List<float[]> cs, float x, float y, float dx, float dy, float max) {
        float best = max;
        float[] hit = null;
        for (float[] c : cs) {
            int n = c.length / 2;
            for (int i = 0; i < n; i++) {
                int j = (i + 1) % n;
                float ax = c[2 * i];
                float ay = c[2 * i + 1];
                float ex = c[2 * j] - ax;
                float ey = c[2 * j + 1] - ay;
                float den = dx * ey - dy * ex;
                if (Math.abs(den) < 1e-6f) continue;
                float wx = ax - x;
                float wy = ay - y;
                float t = (wx * ey - wy * ex) / den;
                float u = (wx * dy - wy * dx) / den;
                if (t > 0.3f && t < best && u >= 0f && u <= 1f) {
                    best = t;
                    hit = new float[]{x + dx * t, y + dy * t};
                }
            }
        }
        return hit;
    }

    /** Whether the segment (x0, y0) to (x1, y1) crosses any of the outline. */
    private static boolean crosses(List<float[]> cs, float x0, float y0, float x1, float y1) {
        float dx = x1 - x0;
        float dy = y1 - y0;
        for (float[] c : cs) {
            int n = c.length / 2;
            for (int i = 0; i < n; i++) {
                int j = (i + 1) % n;
                float ax = c[2 * i];
                float ay = c[2 * i + 1];
                float ex = c[2 * j] - ax;
                float ey = c[2 * j + 1] - ay;
                float den = dx * ey - dy * ex;
                if (Math.abs(den) < 1e-9f) continue;
                float wx = ax - x0;
                float wy = ay - y0;
                float t = (wx * ey - wy * ex) / den;
                float u = (wx * dy - wy * dx) / den;
                if (t >= 0f && t <= 1f && u >= 0f && u <= 1f) return true;
            }
        }
        return false;
    }

    /** The angle (degrees) between direction (ax, ay) and unit (bx, by). */
    private static float angle(float ax, float ay, float bx, float by) {
        float len = (float) Math.hypot(ax, ay);
        if (len < 1e-4f) return 0f;
        float cos = (ax * bx + ay * by) / len;
        return (float) Math.toDegrees(Math.acos(Math.max(-1f, Math.min(1f, cos))));
    }

    /**
     * The point {@code dist} px along closed polyline {@code c} from vertex {@code v}, forward
     * ({@code dir} 1) or back (-1), into {@code out}.
     */
    private static void walk(float[] c, int v, int dir, float dist, float[] out) {
        int n = c.length / 2;
        float x = c[2 * v];
        float y = c[2 * v + 1];
        float left = dist;
        int cur = v;
        for (int guard = 0; guard < n && left > 0f; guard++) {
            int next = ((cur + dir) % n + n) % n;
            float nx = c[2 * next];
            float ny = c[2 * next + 1];
            float seg = (float) Math.hypot(nx - x, ny - y);
            if (seg >= left) {
                float t = left / seg;
                x += (nx - x) * t;
                y += (ny - y) * t;
                left = 0f;
                break;
            }
            left -= seg;
            x = nx;
            y = ny;
            cur = next;
        }
        out[0] = x;
        out[1] = y;
    }

    /** How many times the outline winds round (x, y): not 0 inside the glyph. */
    static int winding(List<float[]> cs, float x, float y) {
        int wn = 0;
        for (float[] c : cs) {
            int n = c.length / 2;
            for (int i = 0; i < n; i++) {
                int j = (i + 1) % n;
                float x0 = c[2 * i];
                float y0 = c[2 * i + 1];
                float x1 = c[2 * j];
                float y1 = c[2 * j + 1];
                float side = (x1 - x0) * (y - y0) - (x - x0) * (y1 - y0);
                if (y0 <= y) {
                    if (y1 > y && side > 0f) wn++;
                } else if (y1 <= y && side < 0f) {
                    wn--;
                }
            }
        }
        return wn;
    }

    /**
     * The bridges drawn into the glyph's alpha {@code a} ({@code w} x {@code h}, its full
     * strength {@code peak}), each pixel the larger of the glyph's and the bridge's cover
     * (8x8 samples a pixel). A speck of ground the bridges closed in (a rounded slit's end)
     * is filled as well. Returns whether anything changed.
     */
    static boolean draw(int[] a, int w, int h, Cuts cuts, int peak) {
        if (cuts.bridges.isEmpty()) return false;
        int half = Math.max(1, peak / 2);
        boolean[] outside = outside(a, w, h, half);
        boolean changed = false;
        int x0 = w;
        int y0 = h;
        int x1 = -1;
        int y1 = -1;
        for (float[] poly : cuts.bridges) {
            float minX = Float.MAX_VALUE;
            float minY = Float.MAX_VALUE;
            float maxX = -Float.MAX_VALUE;
            float maxY = -Float.MAX_VALUE;
            for (int i = 0; i < poly.length; i += 2) {
                minX = Math.min(minX, poly[i]);
                maxX = Math.max(maxX, poly[i]);
                minY = Math.min(minY, poly[i + 1]);
                maxY = Math.max(maxY, poly[i + 1]);
            }
            int bx0 = Math.max(0, (int) Math.floor(minX));
            int by0 = Math.max(0, (int) Math.floor(minY));
            int bx1 = Math.min(w - 1, (int) Math.ceil(maxX));
            int by1 = Math.min(h - 1, (int) Math.ceil(maxY));
            x0 = Math.min(x0, bx0);
            y0 = Math.min(y0, by0);
            x1 = Math.max(x1, bx1);
            y1 = Math.max(y1, by1);
            for (int y = by0; y <= by1; y++) {
                for (int x = bx0; x <= bx1; x++) {
                    int in = 0;
                    for (int sy = 0; sy < 8; sy++) {
                        float py = y + (sy + 0.5f) / 8f;
                        for (int sx = 0; sx < 8; sx++) {
                            if (inside(poly, x + (sx + 0.5f) / 8f, py)) in++;
                        }
                    }
                    if (in == 0) continue;
                    int v = (in * peak + 32) / 64;
                    int i = y * w + x;
                    if (v > a[i]) {
                        a[i] = v;
                        changed = true;
                    }
                }
            }
        }
        // Ground the bridges closed in: no longer reached from the bitmap's edge.
        if (changed && x1 >= 0) {
            boolean[] still = outside(a, w, h, half);
            float width = cuts.width();
            int limit = Math.max(4, Math.round(2f * width * width));
            int[] stack = new int[w * h];
            boolean[] seen = new boolean[w * h];
            int[] members = new int[w * h];
            int pad = Math.round(width) + 2;
            for (int y = Math.max(0, y0 - pad); y <= Math.min(h - 1, y1 + pad); y++) {
                for (int x = Math.max(0, x0 - pad); x <= Math.min(w - 1, x1 + pad); x++) {
                    int i = y * w + x;
                    if (seen[i] || still[i] || !outside[i] || a[i] >= half) continue;
                    int count = 0;
                    int top = 0;
                    stack[top++] = i;
                    seen[i] = true;
                    while (top > 0) {
                        int k = stack[--top];
                        if (count < members.length) members[count++] = k;
                        int kx = k % w;
                        int ky = k / w;
                        for (int d = 0; d < 4; d++) {
                            int xx = kx + (d == 0 ? 1 : d == 1 ? -1 : 0);
                            int yy = ky + (d == 2 ? 1 : d == 3 ? -1 : 0);
                            if (xx < 0 || yy < 0 || xx >= w || yy >= h) continue;
                            int o = yy * w + xx;
                            if (!seen[o] && a[o] < half && !still[o]) {
                                seen[o] = true;
                                stack[top++] = o;
                            }
                        }
                    }
                    if (count > limit) continue;
                    // The speck and the pixels round it the glyph only partly covers.
                    for (int m = 0; m < count; m++) {
                        int k = members[m];
                        int kx = k % w;
                        int ky = k / w;
                        for (int dy = -1; dy <= 1; dy++) {
                            for (int dx = -1; dx <= 1; dx++) {
                                int xx = kx + dx;
                                int yy = ky + dy;
                                if (xx < 0 || yy < 0 || xx >= w || yy >= h) continue;
                                int o = yy * w + xx;
                                if (a[o] < peak) a[o] = peak;
                            }
                        }
                    }
                }
            }
        }
        return changed;
    }

    /** The ground (alpha below {@code half}) reached from the bitmap's edge (4 neighbours). */
    private static boolean[] outside(int[] a, int w, int h, int half) {
        boolean[] out = new boolean[w * h];
        int[] stack = new int[w * h];
        int top = 0;
        for (int x = 0; x < w; x++) {
            top = seed(a, out, stack, top, x, half);
            top = seed(a, out, stack, top, (h - 1) * w + x, half);
        }
        for (int y = 0; y < h; y++) {
            top = seed(a, out, stack, top, y * w, half);
            top = seed(a, out, stack, top, y * w + w - 1, half);
        }
        while (top > 0) {
            int k = stack[--top];
            int kx = k % w;
            int ky = k / w;
            if (kx > 0) top = seed(a, out, stack, top, k - 1, half);
            if (kx < w - 1) top = seed(a, out, stack, top, k + 1, half);
            if (ky > 0) top = seed(a, out, stack, top, k - w, half);
            if (ky < h - 1) top = seed(a, out, stack, top, k + w, half);
        }
        return out;
    }

    private static int seed(int[] a, boolean[] out, int[] stack, int top, int i, int half) {
        if (out[i] || a[i] >= half) return top;
        out[i] = true;
        stack[top] = i;
        return top + 1;
    }

    /** Whether (x, y) lies in polygon {@code poly} (x y pairs; crossings, even-odd). */
    private static boolean inside(float[] poly, float x, float y) {
        boolean in = false;
        int n = poly.length / 2;
        for (int i = 0, j = n - 1; i < n; j = i++) {
            float xi = poly[2 * i];
            float yi = poly[2 * i + 1];
            float xj = poly[2 * j];
            float yj = poly[2 * j + 1];
            if ((yi > y) != (yj > y) && x < (xj - xi) * (y - yi) / (yj - yi) + xi) in = !in;
        }
        return in;
    }

    /**
     * The outline of the glyph in {@code a} ({@code w} x {@code h}) where its alpha crosses
     * {@code level}: closed polylines (x y pairs; pixel (x, y) covers x to x + 1), the glyph on
     * their right, straightened within {@code tol} px (marching squares, then Douglas-Peucker).
     */
    static List<float[]> trace(int[] a, int w, int h, float level, float tol) {
        int gw = w + 2;
        int gh = h + 2;
        int edges = gw * gh;
        // A crossing on each edge between two samples (pixel centres, one of nothing round):
        // horizontal edges first (id y * gw + x), vertical ones after (edges + id).
        int[] next = new int[2 * edges];
        java.util.Arrays.fill(next, -1);
        for (int cy = 0; cy < gh - 1; cy++) {
            for (int cx = 0; cx < gw - 1; cx++) {
                boolean tl = sample(a, w, h, cx, cy) >= level;
                boolean tr = sample(a, w, h, cx + 1, cy) >= level;
                boolean br = sample(a, w, h, cx + 1, cy + 1) >= level;
                boolean bl = sample(a, w, h, cx, cy + 1) >= level;
                int top = cy * gw + cx;
                int bottom = (cy + 1) * gw + cx;
                int leftE = edges + cy * gw + cx;
                int rightE = edges + cy * gw + cx + 1;
                int index = (tl ? 8 : 0) | (tr ? 4 : 0) | (br ? 2 : 0) | (bl ? 1 : 0);
                switch (index) {
                    case 8: next[top] = leftE; break;
                    case 4: next[rightE] = top; break;
                    case 2: next[bottom] = rightE; break;
                    case 1: next[leftE] = bottom; break;
                    case 12: next[rightE] = leftE; break;
                    case 6: next[bottom] = top; break;
                    case 3: next[leftE] = rightE; break;
                    case 9: next[top] = bottom; break;
                    case 7: next[leftE] = top; break;
                    case 11: next[top] = rightE; break;
                    case 13: next[rightE] = bottom; break;
                    case 14: next[bottom] = leftE; break;
                    case 10: {
                        // tl and br: joined through the middle, or apart.
                        float mid = (sample(a, w, h, cx, cy) + sample(a, w, h, cx + 1, cy)
                                + sample(a, w, h, cx + 1, cy + 1) + sample(a, w, h, cx, cy + 1)) / 4f;
                        if (mid >= level) {
                            next[top] = rightE;
                            next[bottom] = leftE;
                        } else {
                            next[top] = leftE;
                            next[bottom] = rightE;
                        }
                        break;
                    }
                    case 5: {
                        float mid = (sample(a, w, h, cx, cy) + sample(a, w, h, cx + 1, cy)
                                + sample(a, w, h, cx + 1, cy + 1) + sample(a, w, h, cx, cy + 1)) / 4f;
                        if (mid >= level) {
                            next[leftE] = top;
                            next[rightE] = bottom;
                        } else {
                            next[rightE] = top;
                            next[leftE] = bottom;
                        }
                        break;
                    }
                    default:
                        break;
                }
            }
        }
        List<float[]> out = new ArrayList<>();
        boolean[] used = new boolean[2 * edges];
        float[] buf = new float[4096];
        for (int e0 = 0; e0 < next.length; e0++) {
            if (next[e0] < 0 || used[e0]) continue;
            int count = 0;
            int e = e0;
            while (e >= 0 && !used[e]) {
                used[e] = true;
                if (2 * count + 2 > buf.length) buf = java.util.Arrays.copyOf(buf, buf.length * 2);
                point(a, w, h, gw, edges, e, level, buf, 2 * count);
                count++;
                e = next[e];
            }
            if (count >= 3) out.add(simplify(java.util.Arrays.copyOf(buf, 2 * count), tol));
        }
        return out;
    }

    /** The sample at grid (gx, gy): pixel (gx - 1, gy - 1)'s alpha, nothing round the bitmap. */
    private static float sample(int[] a, int w, int h, int gx, int gy) {
        int x = gx - 1;
        int y = gy - 1;
        return x < 0 || y < 0 || x >= w || y >= h ? 0f : a[y * w + x];
    }

    /** Where the outline crosses edge {@code e}, into {@code out} at {@code at}. */
    private static void point(int[] a, int w, int h, int gw, int edges, int e, float level,
            float[] out, int at) {
        boolean vertical = e >= edges;
        int id = vertical ? e - edges : e;
        int gx = id % gw;
        int gy = id / gw;
        float v0 = sample(a, w, h, gx, gy);
        float v1 = vertical ? sample(a, w, h, gx, gy + 1) : sample(a, w, h, gx + 1, gy);
        float t = v1 == v0 ? 0.5f : (level - v0) / (v1 - v0);
        t = Math.max(0f, Math.min(1f, t));
        // Sample (gx, gy) sits at the centre of pixel (gx - 1, gy - 1).
        out[at] = gx - 0.5f + (vertical ? 0f : t);
        out[at + 1] = gy - 0.5f + (vertical ? t : 0f);
    }

    /** Closed polyline {@code c} with the points within {@code tol} px of a straight run left out. */
    static float[] simplify(float[] c, float tol) {
        int n = c.length / 2;
        if (n < 4 || tol <= 0f) return c;
        // Split at the point farthest from the first: two open runs.
        int far = 0;
        float best = -1f;
        for (int i = 1; i < n; i++) {
            float d = (c[2 * i] - c[0]) * (c[2 * i] - c[0]) + (c[2 * i + 1] - c[1]) * (c[2 * i + 1] - c[1]);
            if (d > best) {
                best = d;
                far = i;
            }
        }
        boolean[] keep = new boolean[n];
        keep[0] = true;
        keep[far] = true;
        int[] stack = new int[4 * n + 8];
        int top = 0;
        stack[top++] = 0;
        stack[top++] = far;
        stack[top++] = far;
        stack[top++] = n;
        while (top > 0) {
            int j = stack[--top];
            int i = stack[--top];
            if (j - i < 2) continue;
            int jj = j % n;
            float ax = c[2 * i];
            float ay = c[2 * i + 1];
            float bx = c[2 * jj];
            float by = c[2 * jj + 1];
            float dx = bx - ax;
            float dy = by - ay;
            float len = (float) Math.hypot(dx, dy);
            int worst = -1;
            float worstD = tol;
            for (int k = i + 1; k < j; k++) {
                float px = c[2 * k] - ax;
                float py = c[2 * k + 1] - ay;
                float d = len < 1e-6f ? (float) Math.hypot(px, py) : Math.abs(px * dy - py * dx) / len;
                if (d > worstD) {
                    worstD = d;
                    worst = k;
                }
            }
            if (worst < 0) continue;
            keep[worst] = true;
            stack[top++] = i;
            stack[top++] = worst;
            stack[top++] = worst;
            stack[top++] = j;
        }
        int m = 0;
        for (boolean k : keep) if (k) m++;
        float[] out = new float[2 * m];
        int o = 0;
        for (int i = 0; i < n; i++) {
            if (!keep[i]) continue;
            out[o++] = c[2 * i];
            out[o++] = c[2 * i + 1];
        }
        return out;
    }
}
