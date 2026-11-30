package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;
import android.os.SystemClock;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
class ConnPageModule extends ConnectivityModule {
    private static long lastDraw;
    private static int lastOpen = -1;
    private static final String[] BOX_IDS = {"airplane", "share", "wifi", "cellular", "bluetooth", "hotspot", "vpn", "nfc"};
    private static final float[] BOX = new float[BOX_IDS.length];
    private static final RectF BOUNDS = new RectF();

    ConnPageModule(Modules.Info info) {
        super(info);
    }

    @Override // dev.flexy.controlcenter.ConnectivityModule, dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        long uptimeMillis = SystemClock.uptimeMillis();
        int openCount = Features.openCount();
        if (openCount != lastOpen || uptimeMillis - lastDraw > 1500) {
            ConnState.changed();
        }
        lastOpen = openCount;
        lastDraw = uptimeMillis;
        super.drawContent(canvas, cCView, f);
    }

    @Override // dev.flexy.controlcenter.Module
    boolean longPressable(String str) {
        return (list() && str == null) ? false : true;
    }

    private static float target(String str) {
        switch (str) {
            case "airplane":
                return 22.6f;
            case "share":
                return 23.6f;
            case "cellular":
                return 24.0f;
            case "bluetooth":
                return 23.3f;
            case "vpn":
            case "nfc":
                return 22.5f;
            default:
                return 23.0f;
        }
    }

    private static String sizing(String str) {
        switch (str) {
            case "share":
                return "airdrop";
            default:
                return str;
        }
    }

    static float boxPt(String str) {
        for (int i = 0; i < BOX_IDS.length; i++) {
            if (BOX_IDS[i].equals(str)) {
                if (BOX[i] > 0.0f) {
                    return BOX[i];
                }
                float f = 22.08f;
                try {
                    Path full = GlyphData.full(sizing(str));
                    if (full != null) {
                        full.computeBounds(BOUNDS, true);
                        float max = Math.max(BOUNDS.width(), BOUNDS.height());
                        if (max > 1.0f) {
                            f = (target(str) * 24.0f) / max;
                        }
                    }
                } catch (Throwable th) {
                    ConnRefl.once("conn: glyph bounds " + str, th);
                }
                BOX[i] = f;
                return f;
            }
        }
        return 22.0f;
    }

    static void drawGlyph(Canvas canvas, CCView cCView, String str, float f, float f2, float f3, float f4, float f5) {
        float boxPt = boxPt(str) * cCView.pt() * f3;
        float target = target(str) * cCView.pt() * f3;
        if ("wifi".equals(str) || "cellular".equals(str)) {
            boolean equals = "wifi".equals(str);
            if (f4 < 1.0f) {
                float f6 = 0.8f + (0.2f * (1.0f - f4));
                Glyphs.drawInk(canvas, equals ? "wifi.slash" : "cellular", f, f2, target * f6, target * f6, boxPt * f6, Style.alpha(-1, (1.0f - f4) * f5));
            }
            if (f4 > 0.0f) {
                float f7 = 0.8f + (0.2f * f4);
                if (equals) {
                    Glyphs.drawInk(canvas, "wifi", f, f2, target * f7, target * f7, boxPt * f7, Style.alpha(-1, f5 * f4));
                    return;
                } else {
                    drawBars(canvas, cCView, f, f2, target * f7, Controls.now.cellLevel, f5 * f4);
                    return;
                }
            }
            return;
        }
        Glyphs.drawInk(canvas, glyph(str), f, f2, target, target, boxPt, Style.alpha(-1, f5));
    }
}
