package com.monotonnoe.oneglass.engine;

import android.graphics.Bitmap;

/**
 * A glyph's signed distance field, as the liquid glass clock of Kyant's catalog reads one
 * (AndroidLiquidGlass, clock_sdf): how far each pixel lies from the glyph's outline, negative
 * inside, and which way the outline faces. Here it is made from the digit as One UI draws it,
 * so it follows any clock font.
 *
 * <p>The distance comes from the glyph blurred by a gaussian: across a straight edge the
 * blurred coverage is the normal distribution of the distance, so its inverse (Acklam's)
 * gives the distance back to a small fraction of a pixel, smoothly, gentle curves included.
 * It holds to about 2.6 times the blur from the outline, past everything the glass draws.
 * A transform of whole pixels (tried first) stepped along every gently sloping edge, by up
 * to a third of a pixel where the coverage crossed a half, and broke the glass's thin lines
 * into little squares; it also took longer than all the rest.
 *
 * <p>Encoded as Kyant's texture is, opaque so nothing is premultiplied: red = 0.5 + distance
 * / (2 * range), clamped to {@code range} px either side, and green and blue the outline's
 * outward normal (0.5 + 0.5 * n), worked out here in floating point: from 8 bits of distance
 * a shader's own differences gave normals a few degrees off, which shows on the rim (its light
 * depends steeply on the edge's direction). Read as raw data
 * ({@code RuntimeShader#setInputBuffer}): no colour management may touch it.
 */
final class GlyphSdf {
    private GlyphSdf() {
    }

    /**
     * {@code mask}'s field, {@code range} px either side kept, read through a blur of
     * {@code sigma} px.
     */
    static Bitmap build(Bitmap mask, float range, float sigma) {
        int w = mask.getWidth();
        int h = mask.getHeight();
        int n = w * h;
        int[] px = new int[n];
        mask.getPixels(px, 0, w, 0, 0, w, h);
        float[] m = new float[n];
        for (int i = 0; i < n; i++) m[i] = (px[i] >>> 24) / 255f;
        gaussian(m, w, h, sigma);
        // The blur adds to the anti-aliasing's own (a pixel-wide box: a twelfth of a square px).
        float spread = (float) Math.sqrt(sigma * sigma + 1f / 12f);
        float[] s = new float[n];
        for (int i = 0; i < n; i++) {
            float q = m[i];
            if (q <= 1e-6f) {
                s[i] = range;
            } else if (q >= 1f - 1e-6f) {
                s[i] = -range;
            } else {
                s[i] = Math.max(-range, Math.min(range, -spread * (float) probit(q)));
            }
        }
        float k = 0.5f / range;
        int flat = 0xFF000000 | (code(0.5f) << 8) | code(0f);
        for (int y = 0; y < h; y++) {
            int row = y * w;
            int up = Math.max(0, y - 1) * w;
            int down = Math.min(h - 1, y + 1) * w;
            for (int x = 0; x < w; x++) {
                int i = row + x;
                float gx = s[row + Math.min(w - 1, x + 1)] - s[row + Math.max(0, x - 1)];
                float gy = s[down + x] - s[up + x];
                float len = (float) Math.sqrt(gx * gx + gy * gy);
                int dist = code(0.5f + s[i] * k) << 16;
                // No gradient (far from the outline, nothing drawn there): facing up.
                px[i] = len > 1e-3f ? 0xFF000000 | dist | (code(0.5f + 0.5f * gx / len) << 8)
                        | code(0.5f + 0.5f * gy / len) : flat | dist;
            }
        }
        Bitmap sdf = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        sdf.setPixels(px, 0, w, 0, 0, w, h);
        return sdf;
    }

    /**
     * The glyph as a dome of glass (9.05), for its lens: {@code mask} shrunk {@code f} times,
     * blurred by {@code sigma} of those pixels. Red is the height (the blurred coverage: 1 deep
     * inside, 0.5 at the outline), green and blue its slope (towards the inside), as a share
     * of the steepest a blurred straight edge has (0.5 + 0.5 * slope). Read raw, as the field.
     */
    static Bitmap height(Bitmap mask, int f, float sigma) {
        int w = Math.max(1, (mask.getWidth() + f - 1) / f);
        int h = Math.max(1, (mask.getHeight() + f - 1) / f);
        Bitmap small = f == 1 ? mask : Bitmap.createScaledBitmap(mask, w, h, true);
        int n = w * h;
        int[] px = new int[n];
        small.getPixels(px, 0, w, 0, 0, w, h);
        if (small != mask) small.recycle();
        float[] m = new float[n];
        for (int i = 0; i < n; i++) m[i] = (px[i] >>> 24) / 255f;
        gaussian(m, w, h, sigma);
        // The steepest slope of a blurred edge: 1 / (sigma sqrt(2 pi)) per pixel.
        float k = sigma * 2.5066f;
        for (int y = 0; y < h; y++) {
            int row = y * w;
            int up = Math.max(0, y - 1) * w;
            int down = Math.min(h - 1, y + 1) * w;
            for (int x = 0; x < w; x++) {
                int i = row + x;
                float gx = 0.5f * (m[row + Math.min(w - 1, x + 1)] - m[row + Math.max(0, x - 1)]);
                float gy = 0.5f * (m[down + x] - m[up + x]);
                px[i] = 0xFF000000 | (code(m[i]) << 16) | (code(0.5f + 0.5f * gx * k) << 8)
                        | code(0.5f + 0.5f * gy * k);
            }
        }
        Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        out.setPixels(px, 0, w, 0, 0, w, h);
        return out;
    }

    /**
     * A true gaussian (3.5 sigma each side), the edges repeated, in place: each line copied
     * with its margins first, so the inner loop is a plain symmetric dot product.
     */
    private static void gaussian(float[] a, int w, int h, float sigma) {
        int r = Math.max(1, (int) Math.ceil(3.5f * sigma));
        float[] k = new float[r + 1];
        float sum = 0f;
        for (int i = 0; i <= r; i++) {
            k[i] = (float) Math.exp(-0.5 * i * i / (sigma * sigma));
            sum += i == 0 ? k[i] : 2f * k[i];
        }
        for (int i = 0; i <= r; i++) k[i] /= sum;
        float[] t = new float[a.length];
        float[] line = new float[Math.max(w, h) + 2 * r];
        for (int y = 0; y < h; y++) {
            int row = y * w;
            for (int x = -r; x < w + r; x++) {
                line[x + r] = a[row + Math.max(0, Math.min(w - 1, x))];
            }
            for (int x = 0; x < w; x++) {
                int c = x + r;
                float v = k[0] * line[c];
                for (int j = 1; j <= r; j++) v += k[j] * (line[c - j] + line[c + j]);
                t[row + x] = v;
            }
        }
        for (int x = 0; x < w; x++) {
            for (int y = -r; y < h + r; y++) {
                line[y + r] = t[Math.max(0, Math.min(h - 1, y)) * w + x];
            }
            for (int y = 0; y < h; y++) {
                int c = y + r;
                float v = k[0] * line[c];
                for (int j = 1; j <= r; j++) v += k[j] * (line[c - j] + line[c + j]);
                a[y * w + x] = v;
            }
        }
    }

    /** The standard normal distribution's inverse (Acklam's, relative error under 1.2e-9). */
    private static double probit(double p) {
        final double a0 = -3.969683028665376e+01;
        final double a1 = 2.209460984245205e+02;
        final double a2 = -2.759285104469687e+02;
        final double a3 = 1.383577518672690e+02;
        final double a4 = -3.066479806614716e+01;
        final double a5 = 2.506628277459239e+00;
        final double b0 = -5.447609879822406e+01;
        final double b1 = 1.615858368580409e+02;
        final double b2 = -1.556989798598866e+02;
        final double b3 = 6.680131188771972e+01;
        final double b4 = -1.328068155288572e+01;
        final double c0 = -7.784894002430293e-03;
        final double c1 = -3.223964580411365e-01;
        final double c2 = -2.400758277161838e+00;
        final double c3 = -2.549732539343734e+00;
        final double c4 = 4.374664141464968e+00;
        final double c5 = 2.938163982698783e+00;
        final double d0 = 7.784695709041462e-03;
        final double d1 = 3.224671290700398e-01;
        final double d2 = 2.445134137142996e+00;
        final double d3 = 3.754408661907416e+00;
        double lo = 0.02425;
        if (p < lo || p > 1 - lo) {
            double q = Math.sqrt(-2 * Math.log(p < lo ? p : 1 - p));
            double v = (((((c0 * q + c1) * q + c2) * q + c3) * q + c4) * q + c5)
                    / ((((d0 * q + d1) * q + d2) * q + d3) * q + 1);
            return p < lo ? v : -v;
        }
        double q = p - 0.5;
        double r = q * q;
        return (((((a0 * r + a1) * r + a2) * r + a3) * r + a4) * r + a5) * q
                / (((((b0 * r + b1) * r + b2) * r + b3) * r + b4) * r + 1);
    }

    private static int code(float v) {
        int c = (int) (v * 255f + 0.5f);
        return c < 0 ? 0 : Math.min(255, c);
    }
}
