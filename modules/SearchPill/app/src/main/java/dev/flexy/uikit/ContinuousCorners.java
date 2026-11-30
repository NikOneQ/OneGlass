package dev.flexy.uikit;

import android.graphics.Path;
import android.graphics.RectF;
import java.lang.reflect.Array;

public final class ContinuousCorners {
    private static final double ARC = 0.5d;
    private static final double[][][] CACHE = (double[][][]) Array.newInstance((Class<?>) double[].class, 2, 2);
    private static final double COS;
    private static final double COT;
    private static final double EXTENDED = 0.6666666666666666d;
    private static final double FRAC_1_SQRT_2 = 0.7071067811865476d;
    private static final double FRAC_PI_4 = 0.7853981633974483d;
    private static final double K0;
    private static final double K1;
    private static final double K2;
    private static final double K3;
    private static final double SIN;
    private static final double SQRT_2 = 1.4142135623730951d;

    static {
        double cos = Math.cos(0.39269908169872414d);
        double sin = Math.sin(0.39269908169872414d);
        double tan = 1.0d / Math.tan(0.39269908169872414d);
        double d = cos * cos;
        double d2 = sin * sin;
        double d3 = d2 * sin;
        SIN = sin;
        COS = cos;
        COT = tan;
        K0 = ((((SQRT_2 - (6.0d * cos)) + (8.485281374238571d * d)) - ((d * cos) * 4.0d)) * 27.0d * tan) + (2.0d * sin * ((((-9.0d) + ((2.0d * (SQRT_2 - (2.0d * sin))) * d3)) + ((2.8284271247461903d * cos) * (9.0d + d2))) - ((2.0d * d) * (9.0d + (2.0d * d2)))));
        K1 = ((((d * (-1.1715728752538097d)) + ((-0.5857864376269049d) + (1.6568542494923806d * cos))) * (-81.0d)) * tan) - ((((d2 + 9.0d) * ((-0.5857864376269049d) * cos)) + ((d3 * SQRT_2) + 3.727922061357857d)) * (4.0d * sin));
        K2 = ((((cos * (-0.3431457505076194d)) + 0.24264068711928566d) * 9.0d * tan) + (sin * (-0.3431457505076194d))) * 9.0d;
        K3 = tan * 2.7136367114850355d;
        CACHE[0][0] = even(0.0d);
        CACHE[0][1] = uneven(0.0d, 1.0d);
        CACHE[1][0] = uneven(1.0d, 0.0d);
        CACHE[1][1] = even(1.0d);
    }

    private ContinuousCorners() {
    }

    public static Path path(Path out, RectF r, float radius) {
        out.rewind();
        float width = r.width();
        float height = r.height();
        float max = Math.min(width, height) * 0.5f;
        float rad = Math.max(0f, Math.min(radius, max));
        if (rad == 0f) {
            out.addRect(r, Path.Direction.CW);
            return out;
        }
        if (width == height && rad >= max) {
            out.addRoundRect(r, rad, rad, Path.Direction.CW);
            return out;
        }
        double rr = rad;
        double tW = clamp01((width * 0.5 - rr) / rr);
        double tH = clamp01((height * 0.5 - rr) / rr);
        double[] p = points(tW, tH);
        double w = width;
        double h = height;
        double ox = r.left;
        double oy = r.top;

        double x = w - rr;
        double y = 0.0;
        out.moveTo(f(ox + x + p[0] * rr), f(oy + y + p[1] * rr));
        cubic(out, ox, oy, x, y, rr, p, 2, 4, 6, 1, 1);
        cubic(out, ox, oy, x, y, rr, p, 8, 10, 12, 1, 1);
        cubic(out, ox, oy, x, y, rr, p, 14, 16, 18, 1, 1);

        x = w - rr;
        y = h;
        out.lineTo(f(ox + x + p[18] * rr), f(oy + y - p[19] * rr));
        cubic(out, ox, oy, x, y, rr, p, 16, 14, 12, 1, -1);
        cubic(out, ox, oy, x, y, rr, p, 10, 8, 6, 1, -1);
        cubic(out, ox, oy, x, y, rr, p, 4, 2, 0, 1, -1);

        x = rr;
        y = h;
        out.lineTo(f(ox + x - p[0] * rr), f(oy + y - p[1] * rr));
        cubic(out, ox, oy, x, y, rr, p, 2, 4, 6, -1, -1);
        cubic(out, ox, oy, x, y, rr, p, 8, 10, 12, -1, -1);
        cubic(out, ox, oy, x, y, rr, p, 14, 16, 18, -1, -1);

        x = rr;
        y = 0.0;
        out.lineTo(f(ox + x - p[18] * rr), f(oy + y + p[19] * rr));
        cubic(out, ox, oy, x, y, rr, p, 16, 14, 12, -1, 1);
        cubic(out, ox, oy, x, y, rr, p, 10, 8, 6, -1, 1);
        cubic(out, ox, oy, x, y, rr, p, 4, 2, 0, -1, 1);
        out.close();
        return out;
    }

    private static void cubic(Path out, double ox, double oy, double x, double y, double r,
                              double[] p, int i1, int i2, int i3, int sx, int sy) {
        out.cubicTo(f(ox + x + sx * p[i1] * r), f(oy + y + sy * p[i1 + 1] * r),
                f(ox + x + sx * p[i2] * r), f(oy + y + sy * p[i2 + 1] * r),
                f(ox + x + sx * p[i3] * r), f(oy + y + sy * p[i3 + 1] * r));
    }

    private static float f(double v) {
        return (float) v;
    }

    private static double clamp01(double v) {
        return Math.max(0.0, Math.min(1.0, v));
    }

    private static double[] points(double tH, double tV) {
        int i = tH == 0.0 ? 0 : tH == 1.0 ? 1 : -1;
        int j = tV == 0.0 ? 0 : tV == 1.0 ? 1 : -1;
        if (i >= 0 && j >= 0) return CACHE[i][j];
        return tH == tV ? even(tH) : uneven(tH, tV);
    }

    private static double[] even(double t) {
        double k = EXTENDED * t;
        double sin3 = SIN * SIN * SIN;
        double kappa = solveCubic(K3, K2, K1 + 8.0 * (-k) * sin3 * SIN, K0);
        double x3 = FRAC_1_SQRT_2 + (-FRAC_1_SQRT_2 + SIN) / kappa;
        double y3 = 1.0 - FRAC_1_SQRT_2 + (FRAC_1_SQRT_2 - COS) / kappa;
        double x2 = x3 - y3 * COT;
        double x1 = x2 - 1.5 * kappa * y3 * y3 / sin3;
        double x0 = -k;
        double x6 = 1.0 - y3;
        double y6 = 1.0 - x3;
        double y7 = 1.0 - x2;
        double y8 = 1.0 - x1;
        double y9 = 1.0 - x0;
        double a = 1.5 * kappa;
        double g = COS * COS - SIN * SIN;
        double x36 = x6 - x3;
        double y36 = y6 - y3;
        double c = -(COS * y36 - SIN * x36);
        double lambda = (-g + Math.sqrt(g * g - 4.0 * a * c)) / (2.0 * a);
        double x4 = x3 + lambda * COS;
        double y4 = y3 + lambda * SIN;
        double x5 = x6 - lambda * SIN;
        double y5 = y6 - lambda * COS;
        return new double[]{x0, 0.0, x1, 0.0, x2, 0.0, x3, y3, x4, y4, x5, y5, x6, y6,
                1.0, y7, 1.0, y8, 1.0, y9};
    }

    private static double[] uneven(double tH, double tV) {
        double kH = EXTENDED * tH;
        double kV = EXTENDED * tV;
        double sin3 = SIN * SIN * SIN;
        double kappa3 = solveCubic(K3, K2, K1 + 8.0 * (-kH) * sin3 * SIN, K0);
        double kappa6 = solveCubic(K3, K2, K1 + 8.0 * (-kV) * sin3 * SIN, K0);
        double x3 = FRAC_1_SQRT_2 + (-FRAC_1_SQRT_2 + SIN) / kappa3;
        double y3 = 1.0 - FRAC_1_SQRT_2 + (FRAC_1_SQRT_2 - COS) / kappa3;
        double x2 = x3 - y3 * COT;
        double x1 = x2 - 1.5 * kappa3 * y3 * y3 / sin3;
        double x0 = -kH;
        double x3p = FRAC_1_SQRT_2 + (-FRAC_1_SQRT_2 + SIN) / kappa6;
        double y3p = 1.0 - FRAC_1_SQRT_2 + (FRAC_1_SQRT_2 - COS) / kappa6;
        double x2p = x3p - y3p * COT;
        double x1p = x2p - 1.5 * kappa6 * y3p * y3p / sin3;
        double x0p = -kV;
        double x6 = 1.0 - y3p;
        double y6 = 1.0 - x3p;
        double y7 = 1.0 - x2p;
        double y8 = 1.0 - x1p;
        double y9 = 1.0 - x0p;
        double a = 1.5 * kappa3;
        double b = 1.5 * kappa6;
        double g = COS * COS - SIN * SIN;
        double x36 = x6 - x3;
        double y36 = y6 - y3;
        double c = -(COS * y36 - SIN * x36);
        double d = SIN * y36 - COS * x36;
        double p = 2.0 * (d / b);
        double q = g * g * g / (a * b * b);
        double r = (a * d * d + c * g * g) / (a * b * b);
        double lambda6 = solveDepressedQuartic(p, q, r);
        double lambda3 = (-d - b * lambda6 * lambda6) / g;
        double x4 = x3 + lambda3 * COS;
        double y4 = y3 + lambda3 * SIN;
        double x5 = x6 - lambda6 * SIN;
        double y5 = y6 - lambda6 * COS;
        return new double[]{x0, 0.0, x1, 0.0, x2, 0.0, x3, y3, x4, y4, x5, y5, x6, y6,
                1.0, y7, 1.0, y8, 1.0, y9};
    }

    private static double solveCubic(double a, double b, double c, double d) {
        double f = ((3.0 * c / a) - (b * b) / (a * a)) / 3.0;
        double g = ((2.0 * b * b * b) / (a * a * a) - (9.0 * b * c) / (a * a) + (27.0 * d) / a)
                / 27.0;
        double h = g * g / 4.0 + f * f * f / 27.0;
        double sqrtH = Math.sqrt(h);
        return Math.cbrt(-g / 2.0 + sqrtH) + Math.cbrt(-g / 2.0 - sqrtH) - b / (3.0 * a);
    }

    private static double solveDepressedQuartic(double p, double q, double r) {
        double b = -p / 2.0;
        double c = -r;
        double d = r * p / 2.0 - q * q / 8.0;
        double f = ((3.0 * c) - (b * b)) / 3.0;
        double g = ((2.0 * b * b * b) - (9.0 * b * c) + (27.0 * d)) / 27.0;
        double rr = Math.sqrt(-f * f * f / 27.0);
        double phi = Math.acos(-g / (2.0 * rr));
        double y = 2.0 * Math.sqrt(-f / 3.0) * Math.cos(phi / 3.0);
        double z = y - b / 3.0;
        double u = Math.sqrt(2.0 * z - p);
        return (u - Math.sqrt(u * u - 4.0 * (z + q / (2.0 * u)))) / 2.0;
    }
}
