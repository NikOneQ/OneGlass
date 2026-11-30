package dev.flexy.controlcenter;

import android.graphics.Path;

/* loaded from: classes.dex */
final class SvgPath {
    private int i;
    private final int n;
    private final String s;

    private SvgPath(String str) {
        this.s = str;
        this.n = str.length();
    }

    static Path parse(String str) {
        Path path = new Path();
        parse(str, path);
        return path;
    }

    static void parse(String str, Path path) {
        if (str != null) {
            try {
                new SvgPath(str).run(path);
            } catch (RuntimeException e) {
            }
        }
    }

    private void run(Path path) {
        float f;
        float f2;
        float f3;
        float f4;
        float f5;
        float f6;
        float f7;
        float f8 = 0.0f;
        float f9 = 0.0f;
        char c = ' ';
        char c2 = ' ';
        float f10 = 0.0f;
        float f11 = 0.0f;
        float f12 = 0.0f;
        float f13 = 0.0f;
        float f14 = 0.0f;
        float f15 = 0.0f;
        while (true) {
            skipSeparators();
            if (this.i < this.n) {
                char charAt = this.s.charAt(this.i);
                if (isCommand(charAt)) {
                    this.i++;
                } else if (c2 != ' ' && startsNumber(charAt)) {
                    if (c2 == 'M') {
                        charAt = 'L';
                    } else if (c2 == 'm') {
                        charAt = 'l';
                    } else if (c2 == 'Z' || c2 == 'z') {
                        return;
                    } else {
                        charAt = c2;
                    }
                } else {
                    return;
                }
                boolean isLowerCase = Character.isLowerCase(charAt);
                char upperCase = Character.toUpperCase(charAt);
                float f16 = isLowerCase ? f8 : 0.0f;
                float f17 = isLowerCase ? f9 : 0.0f;
                switch (upperCase) {
                    case 'A':
                        float num = num();
                        float num2 = num();
                        float num3 = num();
                        boolean flag = flag();
                        boolean flag2 = flag();
                        float num4 = num() + f16;
                        float num5 = num() + f17;
                        arc(path, f8, f9, num4, num5, num, num2, num3, flag, flag2);
                        f = f10;
                        f2 = f11;
                        f3 = f12;
                        f4 = f14;
                        f5 = f15;
                        f9 = num5;
                        f8 = num4;
                        break;
                    case 'C':
                        float num6 = num() + f16;
                        float num7 = num() + f17;
                        float num8 = num() + f16;
                        float num9 = num() + f17;
                        float num10 = num() + f16;
                        float num11 = num() + f17;
                        path.cubicTo(num6, num7, num8, num9, num10, num11);
                        f = num9;
                        f2 = num8;
                        f3 = f12;
                        f4 = f14;
                        f5 = f15;
                        f9 = num11;
                        f8 = num10;
                        break;
                    case 'H':
                        f8 = num() + f16;
                        path.lineTo(f8, f9);
                        f = f10;
                        f2 = f11;
                        f3 = f12;
                        f4 = f14;
                        f5 = f15;
                        break;
                    case 'L':
                        f8 = num() + f16;
                        f9 = num() + f17;
                        path.lineTo(f8, f9);
                        f = f10;
                        f2 = f11;
                        f3 = f12;
                        f4 = f14;
                        f5 = f15;
                        break;
                    case 'M':
                        float num12 = num() + f16;
                        float num13 = num() + f17;
                        path.moveTo(num12, num13);
                        f = f10;
                        f2 = f11;
                        f3 = f12;
                        f4 = num13;
                        f5 = num12;
                        f9 = num13;
                        f8 = num12;
                        break;
                    case 'Q':
                        f13 = num() + f16;
                        float num14 = num() + f17;
                        f8 = num() + f16;
                        f9 = num() + f17;
                        path.quadTo(f13, num14, f8, f9);
                        f = f10;
                        f2 = f11;
                        f3 = num14;
                        f4 = f14;
                        f5 = f15;
                        break;
                    case 'S':
                        if (c == 'C' || c == 'S') {
                            f8 = (2.0f * f8) - f11;
                            f9 = (2.0f * f9) - f10;
                        }
                        float num15 = num() + f16;
                        float num16 = num() + f17;
                        float num17 = num() + f16;
                        float num18 = num() + f17;
                        path.cubicTo(f8, f9, num15, num16, num17, num18);
                        f = num16;
                        f2 = num15;
                        f3 = f12;
                        f4 = f14;
                        f5 = f15;
                        f9 = num18;
                        f8 = num17;
                        break;
                    case 'T':
                        if (c == 'Q' || c == 'T') {
                            f6 = (2.0f * f9) - f12;
                            f7 = (2.0f * f8) - f13;
                        } else {
                            f6 = f9;
                            f7 = f8;
                        }
                        f8 = num() + f16;
                        f9 = num() + f17;
                        path.quadTo(f7, f6, f8, f9);
                        f = f10;
                        f2 = f11;
                        f3 = f6;
                        f13 = f7;
                        f4 = f14;
                        f5 = f15;
                        break;
                    case 'V':
                        float num19 = num();
                        if (!isLowerCase) {
                            f9 = 0.0f;
                        }
                        f9 += num19;
                        path.lineTo(f8, f9);
                        f = f10;
                        f2 = f11;
                        f3 = f12;
                        f4 = f14;
                        f5 = f15;
                        break;
                    case 'Z':
                        path.close();
                        f = f10;
                        f2 = f11;
                        f3 = f12;
                        f4 = f14;
                        f5 = f15;
                        f9 = f14;
                        f8 = f15;
                        break;
                    default:
                        return;
                }
                c2 = charAt;
                c = upperCase;
                f10 = f;
                f11 = f2;
                f12 = f3;
                f14 = f4;
                f15 = f5;
            } else {
                return;
            }
        }
    }

    private static boolean isCommand(char c) {
        switch (c) {
            case 'A':
            case 'C':
            case 'H':
            case 'L':
            case 'M':
            case 'Q':
            case 'S':
            case 'T':
            case 'V':
            case 'Z':
            case 'a':
            case 'c':
            case 'h':
            case 'l':
            case 'm':
            case 'q':
            case 's':
            case 't':
            case 'v':
            case 'z':
                return true;
            default:
                return false;
        }
    }

    private static boolean startsNumber(char c) {
        return (c >= '0' && c <= '9') || c == '-' || c == '+' || c == '.';
    }

    private void skipSeparators() {
        while (this.i < this.n) {
            char charAt = this.s.charAt(this.i);
            if (charAt == ' ' || charAt == ',' || charAt == '\n' || charAt == '\r' || charAt == '\t' || charAt == '\f') {
                this.i++;
            } else {
                return;
            }
        }
    }

    private boolean flag() {
        skipSeparators();
        String str = this.s;
        int i = this.i;
        this.i = i + 1;
        char charAt = str.charAt(i);
        if (charAt == '0') {
            return false;
        }
        if (charAt == '1') {
            return true;
        }
        throw new IllegalArgumentException("arc flag");
    }

    private float num() {
        skipSeparators();
        int i = this.i;
        if (this.i < this.n && (this.s.charAt(this.i) == '-' || this.s.charAt(this.i) == '+')) {
            this.i++;
        }
        boolean z = false;
        while (this.i < this.n && Character.isDigit(this.s.charAt(this.i))) {
            this.i++;
            z = true;
        }
        if (this.i < this.n && this.s.charAt(this.i) == '.') {
            this.i++;
            while (this.i < this.n && Character.isDigit(this.s.charAt(this.i))) {
                this.i++;
                z = true;
            }
        }
        if (!z) {
            throw new IllegalArgumentException("number at " + i);
        }
        if (this.i < this.n && (this.s.charAt(this.i) == 'e' || this.s.charAt(this.i) == 'E')) {
            int i2 = this.i;
            this.i = i2 + 1;
            if (this.i < this.n && (this.s.charAt(this.i) == '-' || this.s.charAt(this.i) == '+')) {
                this.i++;
            }
            if (this.i < this.n && Character.isDigit(this.s.charAt(this.i))) {
                while (this.i < this.n && Character.isDigit(this.s.charAt(this.i))) {
                    this.i++;
                }
            } else {
                this.i = i2;
            }
        }
        return Float.parseFloat(this.s.substring(i, this.i));
    }

    private static void arc(Path path, float f, float f2, float f3, float f4, float f5, float f6, float f7, boolean z, boolean z2) {
        double d;
        double d2;
        float f8;
        float f9;
        if (f != f3 || f2 != f4) {
            double abs = Math.abs(f5);
            double abs2 = Math.abs(f6);
            if (abs == 0.0d || abs2 == 0.0d) {
                path.lineTo(f3, f4);
                return;
            }
            double radians = Math.toRadians(f7 % 360.0d);
            double cos = Math.cos(radians);
            double sin = Math.sin(radians);
            double d3 = (f - f3) / 2.0d;
            double d4 = (f2 - f4) / 2.0d;
            double d5 = (cos * d3) + (sin * d4);
            double d6 = (d3 * (-sin)) + (d4 * cos);
            double d7 = ((d5 * d5) / (abs * abs)) + ((d6 * d6) / (abs2 * abs2));
            if (d7 > 1.0d) {
                double sqrt = Math.sqrt(d7);
                d = abs2 * sqrt;
                d2 = abs * sqrt;
            } else {
                d = abs2;
                d2 = abs;
            }
            double d8 = d2 * d2;
            double d9 = d * d;
            double d10 = ((d8 * d9) - ((d8 * d6) * d6)) - ((d9 * d5) * d5);
            double d11 = (d8 * d6 * d6) + (d9 * d5 * d5);
            double sqrt2 = d11 == 0.0d ? 0.0d : Math.sqrt(Math.max(0.0d, d10 / d11));
            if (z == z2) {
                sqrt2 = -sqrt2;
            }
            double d12 = ((d2 * d6) / d) * sqrt2;
            double d13 = sqrt2 * (-((d * d5) / d2));
            double d14 = ((cos * d12) - (sin * d13)) + ((f + f3) / 2.0d);
            double d15 = (sin * d12) + (cos * d13) + ((f2 + f4) / 2.0d);
            double d16 = (d5 - d12) / d2;
            double d17 = (d6 - d13) / d;
            double d18 = ((-d5) - d12) / d2;
            double d19 = ((-d6) - d13) / d;
            double atan2 = Math.atan2(d17, d16);
            double atan22 = Math.atan2((d16 * d19) - (d17 * d18), (d19 * d17) + (d18 * d16));
            if (!z2 && atan22 > 0.0d) {
                atan22 -= 6.283185307179586d;
            } else if (z2 && atan22 < 0.0d) {
                atan22 += 6.283185307179586d;
            }
            int ceil = (int) Math.ceil((Math.abs(atan22) / 1.5707963267948966d) - 1.0E-7d);
            int i = ceil < 1 ? 1 : ceil;
            double d20 = atan22 / i;
            double tan = 1.3333333333333333d * Math.tan(d20 / 4.0d);
            double cos2 = Math.cos(atan2);
            double sin2 = Math.sin(atan2);
            int i2 = 0;
            double d21 = atan2;
            while (i2 < i) {
                d21 += d20;
                double cos3 = Math.cos(d21);
                double sin3 = Math.sin(d21);
                double d22 = cos2 - (tan * sin2);
                double d23 = sin2 + (tan * cos2);
                double d24 = cos3 + (tan * sin3);
                double d25 = sin3 - (tan * cos3);
                float f10 = (float) ((((d2 * d22) * cos) + d14) - ((d * d23) * sin));
                float f11 = (float) ((d23 * d * cos) + (d22 * d2 * sin) + d15);
                float f12 = (float) ((((d2 * d24) * cos) + d14) - ((d * d25) * sin));
                float f13 = (float) ((d24 * d2 * sin) + d15 + (d * d25 * cos));
                if (i2 == i - 1) {
                    f9 = f4;
                    f8 = f3;
                } else {
                    f8 = (float) ((((d2 * cos3) * cos) + d14) - ((d * sin3) * sin));
                    f9 = (float) ((d2 * cos3 * sin) + d15 + (d * sin3 * cos));
                }
                path.cubicTo(f10, f11, f12, f13, f8, f9);
                i2++;
                sin2 = sin3;
                cos2 = cos3;
            }
        }
    }
}
