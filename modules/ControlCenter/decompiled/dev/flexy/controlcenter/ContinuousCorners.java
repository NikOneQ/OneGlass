package dev.flexy.controlcenter;

import android.graphics.Path;
import android.graphics.RectF;
import java.lang.reflect.Array;

/* loaded from: classes.dex */
final class ContinuousCorners {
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

    static Path path(Path path, RectF rectF, float f) {
        path.rewind();
        float width = rectF.width();
        float height = rectF.height();
        float min = Math.min(width, height) * 0.5f;
        float max = Math.max(0.0f, Math.min(f, min));
        if (max == 0.0f) {
            path.addRect(rectF, Path.Direction.CW);
        } else if (width == height && max >= min) {
            path.addRoundRect(rectF, max, max, Path.Direction.CW);
        } else {
            double d = max;
            double[] points = points(clamp01(((width * ARC) - d) / d), clamp01(((height * ARC) - d) / d));
            double d2 = width;
            double d3 = height;
            double d4 = rectF.left;
            double d5 = rectF.top;
            double d6 = d2 - d;
            path.moveTo(f(d4 + d6 + (points[0] * d)), f(d5 + 0.0d + (points[1] * d)));
            cubic(path, d4, d5, d6, 0.0d, d, points, 2, 4, 6, 1, 1);
            cubic(path, d4, d5, d6, 0.0d, d, points, 8, 10, 12, 1, 1);
            cubic(path, d4, d5, d6, 0.0d, d, points, 14, 16, 18, 1, 1);
            double d7 = d2 - d;
            path.lineTo(f(d4 + d7 + (points[18] * d)), f((d5 + d3) - (points[19] * d)));
            cubic(path, d4, d5, d7, d3, d, points, 16, 14, 12, 1, -1);
            cubic(path, d4, d5, d7, d3, d, points, 10, 8, 6, 1, -1);
            cubic(path, d4, d5, d7, d3, d, points, 4, 2, 0, 1, -1);
            path.lineTo(f((d4 + d) - (points[0] * d)), f((d5 + d3) - (points[1] * d)));
            cubic(path, d4, d5, d, d3, d, points, 2, 4, 6, -1, -1);
            cubic(path, d4, d5, d, d3, d, points, 8, 10, 12, -1, -1);
            cubic(path, d4, d5, d, d3, d, points, 14, 16, 18, -1, -1);
            path.lineTo(f((d4 + d) - (points[18] * d)), f(d5 + 0.0d + (points[19] * d)));
            cubic(path, d4, d5, d, 0.0d, d, points, 16, 14, 12, -1, 1);
            cubic(path, d4, d5, d, 0.0d, d, points, 10, 8, 6, -1, 1);
            cubic(path, d4, d5, d, 0.0d, d, points, 4, 2, 0, -1, 1);
            path.close();
        }
        return path;
    }

    private static void cubic(Path path, double d, double d2, double d3, double d4, double d5, double[] dArr, int i, int i2, int i3, int i4, int i5) {
        path.cubicTo(f(d + d3 + (i4 * dArr[i] * d5)), f(d2 + d4 + (i5 * dArr[i + 1] * d5)), f(d + d3 + (i4 * dArr[i2] * d5)), f(d2 + d4 + (i5 * dArr[i2 + 1] * d5)), f(d + d3 + (i4 * dArr[i3] * d5)), f(d2 + d4 + (i5 * dArr[i3 + 1] * d5)));
    }

    private static float f(double d) {
        return (float) d;
    }

    private static double clamp01(double d) {
        return Math.max(0.0d, Math.min(1.0d, d));
    }

    private static double[] points(double d, double d2) {
        char c = d == 0.0d ? (char) 0 : d == 1.0d ? (char) 1 : (char) 65535;
        char c2 = d2 != 0.0d ? d2 == 1.0d ? (char) 1 : (char) 65535 : (char) 0;
        return (c < 0 || c2 < 0) ? d == d2 ? even(d) : uneven(d, d2) : CACHE[c][c2];
    }

    private static double[] even(double d) {
        double d2 = EXTENDED * d;
        double d3 = SIN * SIN * SIN;
        double solveCubic = solveCubic(K3, K2, K1 + (8.0d * (-d2) * d3 * SIN), K0);
        double d4 = FRAC_1_SQRT_2 + (((-0.7071067811865476d) + SIN) / solveCubic);
        double d5 = 0.2928932188134524d + ((FRAC_1_SQRT_2 - COS) / solveCubic);
        double d6 = d4 - (COT * d5);
        double d7 = d6 - ((((1.5d * solveCubic) * d5) * d5) / d3);
        double d8 = -d2;
        double d9 = 1.0d - d5;
        double d10 = 1.0d - d4;
        double d11 = solveCubic * 1.5d;
        double d12 = (COS * COS) - (SIN * SIN);
        double sqrt = (Math.sqrt((d12 * d12) - ((-(((d10 - d5) * COS) - ((d9 - d4) * SIN))) * (4.0d * d11))) + (-d12)) / (d11 * 2.0d);
        return new double[]{d8, 0.0d, d7, 0.0d, d6, 0.0d, d4, d5, (COS * sqrt) + d4, (SIN * sqrt) + d5, d9 - (SIN * sqrt), d10 - (sqrt * COS), d9, d10, 1.0d, 1.0d - d6, 1.0d, 1.0d - d7, 1.0d, 1.0d - d8};
    }

    private static double[] uneven(double d, double d2) {
        double d3 = EXTENDED * d;
        double d4 = EXTENDED * d2;
        double d5 = SIN * SIN * SIN;
        double solveCubic = solveCubic(K3, K2, K1 + (8.0d * (-d3) * d5 * SIN), K0);
        double solveCubic2 = solveCubic(K3, K2, K1 + (8.0d * (-d4) * d5 * SIN), K0);
        double d6 = FRAC_1_SQRT_2 + (((-0.7071067811865476d) + SIN) / solveCubic);
        double d7 = 0.2928932188134524d + ((FRAC_1_SQRT_2 - COS) / solveCubic);
        double d8 = d6 - (COT * d7);
        double d9 = d8 - ((((1.5d * solveCubic) * d7) * d7) / d5);
        double d10 = FRAC_1_SQRT_2 + (((-0.7071067811865476d) + SIN) / solveCubic2);
        double d11 = 0.2928932188134524d + ((FRAC_1_SQRT_2 - COS) / solveCubic2);
        double d12 = d10 - (COT * d11);
        double d13 = d12 - ((((1.5d * solveCubic2) * d11) * d11) / d5);
        double d14 = 1.0d - d11;
        double d15 = 1.0d - d10;
        double d16 = 1.5d * solveCubic;
        double d17 = 1.5d * solveCubic2;
        double d18 = (COS * COS) - (SIN * SIN);
        double d19 = d14 - d6;
        double d20 = d15 - d7;
        double d21 = -((COS * d20) - (SIN * d19));
        double d22 = (d20 * SIN) - (d19 * COS);
        double solveDepressedQuartic = solveDepressedQuartic(2.0d * (d22 / d17), ((d18 * d18) * d18) / ((d16 * d17) * d17), (((d21 * d18) * d18) + ((d16 * d22) * d22)) / ((d16 * d17) * d17));
        double d23 = ((-d22) - ((d17 * solveDepressedQuartic) * solveDepressedQuartic)) / d18;
        return new double[]{-d3, 0.0d, d9, 0.0d, d8, 0.0d, d6, d7, (COS * d23) + d6, (d23 * SIN) + d7, d14 - (SIN * solveDepressedQuartic), d15 - (solveDepressedQuartic * COS), d14, d15, 1.0d, 1.0d - d12, 1.0d, 1.0d - d13, 1.0d, 1.0d - (-d4)};
    }

    private static double solveCubic(double d, double d2, double d3, double d4) {
        double d5 = (((3.0d * d3) / d) - ((d2 * d2) / (d * d))) / 3.0d;
        double d6 = ((((((2.0d * d2) * d2) * d2) / ((d * d) * d)) - (((9.0d * d2) * d3) / (d * d))) + ((27.0d * d4) / d)) / 27.0d;
        double sqrt = Math.sqrt(((d5 * (d5 * d5)) / 27.0d) + ((d6 * d6) / 4.0d));
        return (Math.cbrt(((-d6) / 2.0d) - sqrt) + Math.cbrt(((-d6) / 2.0d) + sqrt)) - (d2 / (3.0d * d));
    }

    private static double solveDepressedQuartic(double d, double d2, double d3) {
        double d4 = (-d) / 2.0d;
        double d5 = -d3;
        double d6 = ((3.0d * d5) - (d4 * d4)) / 3.0d;
        double acos = Math.acos((-((((((2.0d * d4) * d4) * d4) - (d5 * (9.0d * d4))) + ((((d3 * d) / 2.0d) - ((d2 * d2) / 8.0d)) * 27.0d)) / 27.0d)) / (Math.sqrt((((-d6) * d6) * d6) / 27.0d) * 2.0d));
        double cos = (Math.cos(acos / 3.0d) * (2.0d * Math.sqrt((-d6) / 3.0d))) - (d4 / 3.0d);
        double sqrt = Math.sqrt((2.0d * cos) - d);
        return (sqrt - Math.sqrt((sqrt * sqrt) - ((cos + (d2 / (2.0d * sqrt))) * 4.0d))) / 2.0d;
    }
}
