package dev.flexy.controlcenter;

import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.util.SparseArray;
import java.io.File;
import java.util.Locale;

/* loaded from: classes.dex */
final class Style {
    static final int BLUE = -16742145;
    static final int BLUE_ON = -14772737;
    static final int BLUE_ON_WHITE = -11096322;
    static final int BOLD = 700;
    static final int DETAIL = 2013265919;
    static final int DISC_OFF = 922746879;
    static final int GREEN = -13318311;
    static final int GREEN_DARK = -13577896;
    static final int INDIGO = -10792971;
    static final int INNER_OFF = 536870911;
    static final float IOS_PER_PT = 1.0229008f;
    static final int MEDIUM = 500;
    static final int ON_FILL = -117440513;
    static final int ON_WHITE = -16777216;
    static final int ON_WHITE_SECONDARY = -7697778;
    static final int ORANGE = -92099;
    static final int PAGE_OTHER = 1476395007;
    static final int PAGE_RING = -1711276033;
    static final int PLACEHOLDER = 452984831;
    static final int RECORD_ON_WHITE = -50384;
    static final int RED = -51140;
    static final int RED_ON_WHITE = -371878;
    static final int REGULAR = 400;
    private static final String ROBOTO = "/system/fonts/Roboto-Regular.ttf";
    static final int ROW_PRESSED = 536870911;
    static final int SEMIBOLD = 600;
    static final int SEPARATOR = 654311423;
    static final int SLIDER_FILL = -395272;
    static final int SPEAKER = -16727833;
    static final int SUN = -14335;
    static final int TEAL = -16727088;
    static final int TEXT_DISABLED = 1392508927;
    static final int TEXT_SECONDARY = -1711276033;
    static final int TIMER_ORANGE = -24822;
    static final int WHITE = -1;
    static final int YELLOW = -13312;
    private static boolean robotoMissing;
    private static final SparseArray<Typeface> ROBOTO_CACHE = new SparseArray<>();
    private static final float[] TRACK_AT = {6.0f, 9.0f, 10.0f, 11.0f, 12.0f, 13.0f, 14.0f, 15.0f, 16.0f, 17.0f, 20.0f, 22.0f, 24.0f, 28.0f, 32.0f, 36.0f, 50.0f, 64.0f, 80.0f};
    private static final float[] TRACK_EM = {0.04f, 0.0186f, 0.0117f, 0.0059f, 0.0f, -0.0059f, -0.0107f, -0.0156f, -0.0195f, -0.0254f, -0.0225f, -0.0117f, 0.0029f, 0.0137f, 0.0127f, 0.0103f, 0.0068f, 0.0034f, 0.0f};

    static int onWhite(int i) {
        switch (i) {
            case BLUE /* -16742145 */:
                return BLUE_ON_WHITE;
            case GREEN /* -13318311 */:
                return GREEN_DARK;
            case RED /* -51140 */:
                return RED_ON_WHITE;
            default:
                return i;
        }
    }

    static int onWhite(int i, String str) {
        return (i == RED && str != null && str.startsWith("record")) ? RECORD_ON_WHITE : onWhite(i);
    }

    private Style() {
    }

    static Typeface font(int i) {
        return font(i, 17.0f);
    }

    static Typeface font(int i, float f) {
        Typeface text = Symbols.text(i, f);
        if (text == null && (text = ROBOTO_CACHE.get(i)) == null) {
            if (!robotoMissing) {
                try {
                    File file = new File(ROBOTO);
                    if (file.isFile()) {
                        text = new Typeface.Builder(file).setFontVariationSettings("'wght' " + i).build();
                    } else {
                        robotoMissing = true;
                    }
                } catch (Throwable th) {
                    robotoMissing = true;
                    XLog.e("roboto", th);
                }
            }
            if (text == null) {
                try {
                    text = Typeface.create(Typeface.DEFAULT, i, false);
                } catch (Throwable th2) {
                    text = i >= SEMIBOLD ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT;
                }
            }
            ROBOTO_CACHE.put(i, text);
        }
        return text;
    }

    static void fontsChanged() {
        ROBOTO_CACHE.clear();
    }

    static float tracking(float f) {
        if (f <= TRACK_AT[0]) {
            return TRACK_EM[0];
        }
        for (int i = 1; i < TRACK_AT.length; i++) {
            if (f <= TRACK_AT[i]) {
                float f2 = (f - TRACK_AT[i + WHITE]) / (TRACK_AT[i] - TRACK_AT[i + WHITE]);
                return ((TRACK_EM[i] - TRACK_EM[i + WHITE]) * f2) + TRACK_EM[i + WHITE];
            }
        }
        return TRACK_EM[TRACK_EM.length + WHITE];
    }

    static TextPaint text(TextPaint textPaint, float f, float f2, int i, int i2) {
        textPaint.setAntiAlias(true);
        float f3 = IOS_PER_PT * f2;
        textPaint.setTypeface(font(i, f3));
        textPaint.setTextSize(f);
        textPaint.setColor(i2);
        textPaint.setShader(null);
        textPaint.setLetterSpacing(tracking(f3));
        textPaint.setTextAlign(Paint.Align.LEFT);
        Locale locale = Lang.locale();
        if (!locale.equals(textPaint.getTextLocale())) {
            textPaint.setTextLocale(locale);
        }
        return textPaint;
    }

    static int alpha(int i, float f) {
        if (f < 1.0f) {
            return (16777215 & i) | (Math.round(Color.alpha(i) * Math.max(0.0f, f)) << 24);
        }
        return i;
    }

    static int mix(int i, int i2, float f) {
        if (f <= 0.0f) {
            return i;
        }
        if (f >= 1.0f) {
            return i2;
        }
        return (Math.round((((i2 >>> 24) - r0) * f) + (i >>> 24)) << 24) | (Math.round(((((i2 >> 16) & 255) - r1) * f) + ((i >> 16) & 255)) << 16) | (Math.round(((i >> 8) & 255) + ((((i2 >> 8) & 255) - r2) * f)) << 8) | Math.round((i & 255) + (((i2 & 255) - r3) * f));
    }

    static float clamp01(float f) {
        if (f < 0.0f) {
            return 0.0f;
        }
        if (f > 1.0f) {
            return 1.0f;
        }
        return f;
    }

    static float easeOut(float f) {
        float clamp01 = 1.0f - clamp01(f);
        return 1.0f - (clamp01 * (clamp01 * clamp01));
    }

    static float easeInOut(float f) {
        float clamp01 = clamp01(f);
        return clamp01 < 0.5f ? clamp01 * 4.0f * clamp01 * clamp01 : 1.0f - (((float) Math.pow((clamp01 * (-2.0f)) + 2.0f, 3.0d)) / 2.0f);
    }

    static float stiffness(float f) {
        float f2 = (float) (6.283185307179586d / f);
        return f2 * f2;
    }
}
