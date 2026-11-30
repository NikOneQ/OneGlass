package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes.dex */
final class Glyphs {
    private static final Path CHEVRON;
    static final float CHEVRON_H = 10.3f;
    private static final Paint CHEVRON_PAINT;
    static final float CHEVRON_STROKE = 1.35f;
    static final float CHEVRON_W = 7.0f;
    static final float CONTROL_AREA_PT = 29.0f;
    static final float CONTROL_H_PT = 30.5f;
    private static final HashMap<String, float[]> CONTROL_INK;
    static final float CONTROL_W_PT = 33.0f;
    static final float DISC = 0.71428573f;
    private static final Set<String> FAILED;
    private static final HashMap<String, Fx> FX;
    private static final Paint FX_BAR;
    private static final Paint FX_CUT;
    private static final RectF FX_R;
    private static final Paint FX_XOR;
    private static final HashMap<String, float[]> INK;
    private static final RectF LAYER_INK;
    private static final Path LAYER_PATH;
    private static final RectF LAYER_R;
    private static final Set<String> LEGACY;
    private static final int MODE_CONTROL = 3;
    private static final int MODE_DRAW = 0;
    private static final int MODE_INK = 2;
    private static final float[] NO_INK;
    private static final HashMap<String, Layer> OWN_LAYERS;
    static final float SECONDARY = 0.45f;
    private static final HashMap<String, Layer> SF_LAYERS;
    static final float SLASH_GAP = 0.05f;
    static final float SLASH_SPAN = 0.8f;
    static final float SLASH_W = 0.1f;
    private static float ownCx;
    private static float ownCy;
    private static float ownSize;
    private static final Path P = new Path();
    private static final RectF R = new RectF();
    private static final int MODE_FIT = 1;
    private static final Paint F = new Paint(MODE_FIT);
    private static final Paint S = new Paint(MODE_FIT);
    private static final Paint HOLE = new Paint(MODE_FIT);
    private static final Paint DATA = new Paint(MODE_FIT);

    static {
        F.setStyle(Paint.Style.FILL);
        S.setStyle(Paint.Style.STROKE);
        S.setStrokeCap(Paint.Cap.ROUND);
        S.setStrokeJoin(Paint.Join.ROUND);
        HOLE.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        DATA.setStyle(Paint.Style.FILL);
        CONTROL_INK = new HashMap<>();
        controlInk(12.39f, 29.33f, "flashlight", "flashlight.on");
        controlInk(31.61f, 31.61f, "qrcode", "scanner");
        controlInk(36.49f, 32.59f, "rotation", "rotation.locked", "rotation.open");
        controlInk(25.74f, 28.67f, "bell");
        controlInk(26.83f, 28.67f, "bell.slash");
        controlInk(32.59f, 32.59f, "record", "record.on");
        controlInk(38.45f, 18.9f, "lowpower");
        controlInk(37.8f, 24.44f, "hotspot");
        controlInk(27.7f, 20.53f, "wifi");
        controlInk(27.7f, 23.33f, "wifi.slash");
        controlInk(35.85f, 23.79f, "cellular");
        controlInk(15.96f, 26.07f, "bluetooth");
        controlInk(27.37f, 25.74f, "airdrop");
        controlInk(35.2f, 35.2f, "timer");
        controlInk(33.3f, 26.6f, "camera");
        controlInk(33.4f, 28.2f, "mirroring");
        controlInk(32.6f, 32.6f, "darkmode");
        controlInk(25.11f, 35.79f, "calculator");
        SF_LAYERS = new HashMap<>();
        OWN_LAYERS = new HashMap<>();
        Layer layer = new Layer(MODE_DRAW, true, 0.275f, 0.22f, 0.64f, 0.765f);
        SF_LAYERS.put("rotation", layer);
        SF_LAYERS.put("rotation.open", layer);
        SF_LAYERS.put("rotation.locked", layer);
        Layer layer2 = new Layer(MODE_INK, true, 0.5f, 0.5f, 0.29f);
        SF_LAYERS.put("record", layer2);
        SF_LAYERS.put("record.on", layer2);
        Layer layer3 = new Layer(MODE_DRAW, true, 0.2f, 0.2f, SLASH_SPAN, SLASH_SPAN);
        SF_LAYERS.put("qrcode", layer3);
        SF_LAYERS.put("scanner", layer3);
        SF_LAYERS.put("lowpower", new Layer(MODE_FIT, true, SLASH_W, 0.22f, 0.31f, 0.78f, 0.04f));
        SF_LAYERS.put("mirroring", new Layer(MODE_DRAW, true, 0.2f, 0.232f, 1.5f, 1.5f));
        SF_LAYERS.put("bell.slash", new Layer(MODE_CONTROL, false, -0.053f, 0.072f, 0.958f, 1.017f, 1.056f, 0.925f, 0.045f, -0.02f));
        SF_LAYERS.put("timer", new Layer(MODE_CONTROL, true, 0.226f, 0.295f, 0.567f, 0.751f, 0.751f, 0.567f, 0.297f, 0.224f));
        Layer layer4 = new Layer(MODE_INK, true, 0.5f, 0.5f, 0.31f);
        OWN_LAYERS.put("record", layer4);
        OWN_LAYERS.put("record.on", layer4);
        OWN_LAYERS.put("lowpower", new Layer(MODE_FIT, true, 0.093f, 0.175f, 0.31f, 0.825f, 0.04f));
        OWN_LAYERS.put("bell.slash", new Layer(MODE_CONTROL, false, -0.058f, 0.027f, 0.938f, 1.052f, 1.051f, 0.97f, 0.055f, -0.055f));
        LAYER_PATH = new Path();
        LAYER_R = new RectF();
        LAYER_INK = new RectF();
        INK = new HashMap<>();
        NO_INK = new float[MODE_DRAW];
        FX = new HashMap<>();
        FX_R = new RectF();
        FX_CUT = new Paint(MODE_FIT);
        FX_BAR = new Paint(MODE_FIT);
        FX_XOR = new Paint(MODE_FIT);
        FX_CUT.setStyle(Paint.Style.STROKE);
        FX_CUT.setStrokeCap(Paint.Cap.ROUND);
        FX_CUT.setColor(-16777216);
        FX_CUT.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        FX_BAR.setStyle(Paint.Style.STROKE);
        FX_BAR.setStrokeCap(Paint.Cap.ROUND);
        FX_XOR.setStyle(Paint.Style.FILL);
        FX_XOR.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.XOR));
        LEGACY = new HashSet(Arrays.asList("airplane", "share", "wifi", "cellular", "bluetooth", "hotspot", "vpn", "rotation", "bell", "bell.slash", "moon", "flashlight", "flashlight.on", "timer", "calculator", "camera", "mirroring", "scanner", "sun", "speaker", "play", "pause", "next", "previous", "airplay", "plus", "power", "music", "heart", "antenna"));
        CHEVRON = new Path();
        CHEVRON_PAINT = new Paint(MODE_FIT);
        CHEVRON_PAINT.setStyle(Paint.Style.STROKE);
        CHEVRON_PAINT.setStrokeCap(Paint.Cap.ROUND);
        CHEVRON_PAINT.setStrokeJoin(Paint.Join.ROUND);
        FAILED = new HashSet();
    }

    private Glyphs() {
    }

    static float boxPt(String str, float f) {
        float boxPt = GlyphData.boxPt(str);
        return boxPt > 0.0f ? boxPt : f;
    }

    static void drawPt(Canvas canvas, String str, float f, float f2, float f3, float f4, int i) {
        draw(canvas, str, f, f2, boxPt(str, f4) * f3, i);
    }

    static void drawSplit(Canvas canvas, String str, float f, float f2, float f3, int i, int i2, float f4) {
        if (f4 >= f2 + f3) {
            drawFit(canvas, str, f, f2, f3, i2);
            return;
        }
        if (f4 <= f2 - f3) {
            drawFit(canvas, str, f, f2, f3, i);
            return;
        }
        int save = canvas.save();
        canvas.clipRect(f - f3, f4, f + f3, f2 + f3);
        drawFit(canvas, str, f, f2, f3, i);
        canvas.restoreToCount(save);
        int save2 = canvas.save();
        canvas.clipRect(f - f3, f2 - f3, f + f3, f4);
        drawFit(canvas, str, f, f2, f3, i2);
        canvas.restoreToCount(save2);
    }

    static float controlScale(float f, float f2) {
        if (f <= 0.0f || f2 <= 0.0f) {
            return 0.0f;
        }
        return Math.min(Math.min(CONTROL_W_PT / f, CONTROL_H_PT / f2), CONTROL_AREA_PT / ((float) Math.sqrt(f * f2)));
    }

    private static void controlInk(float f, float f2, String... strArr) {
        int length = strArr.length;
        for (int i = MODE_DRAW; i < length; i += MODE_FIT) {
            CONTROL_INK.put(strArr[i], new float[]{f, f2});
        }
    }

    static float[] controlInk(String str) {
        return CONTROL_INK.get(str);
    }

    static float fitScale(float f, float f2, float f3, float f4) {
        if (f3 <= 0.0f || f4 <= 0.0f) {
            return 0.0f;
        }
        return Math.min((float) Math.sqrt(r0 * r1), Math.min(f / f3, f2 / f4) * 1.06f);
    }

    static float controlDx(String str) {
        if (str == null) {
            return 0.0f;
        }
        switch (str) {
        }
        return 0.0f;
    }

    static final class Layer {
        static final int CIRCLE = 2;
        static final int POLY = 3;
        static final int RECT = 0;
        static final int RRECT = 1;
        final int kind;
        final boolean primaryInside;
        final float[] v;

        Layer(int i, boolean z, float... fArr) {
            this.kind = i;
            this.primaryInside = z;
            this.v = fArr;
        }
    }

    static Layer sfLayer(String str) {
        return SF_LAYERS.get(str);
    }

    static int clipLayer(Canvas canvas, Layer layer, RectF rectF, boolean z) {
        int save = canvas.save();
        float width = rectF.width();
        float height = rectF.height();
        float max = Math.max(width, height);
        float[] fArr = layer.v;
        boolean z2 = z == layer.primaryInside;
        if (layer.kind == 0) {
            LAYER_R.set(rectF.left + (fArr[MODE_DRAW] * width), rectF.top + (fArr[MODE_FIT] * height), (width * fArr[MODE_INK]) + rectF.left, (height * fArr[MODE_CONTROL]) + rectF.top);
            if (z2) {
                canvas.clipRect(LAYER_R);
            } else {
                canvas.clipOutRect(LAYER_R);
            }
            return save;
        }
        Path path = LAYER_PATH;
        path.rewind();
        if (layer.kind == MODE_FIT) {
            LAYER_R.set(rectF.left + (fArr[MODE_DRAW] * width), rectF.top + (fArr[MODE_FIT] * height), (width * fArr[MODE_INK]) + rectF.left, (height * fArr[MODE_CONTROL]) + rectF.top);
            path.addRoundRect(LAYER_R, fArr[4] * max, max * fArr[4], Path.Direction.CW);
        } else if (layer.kind == MODE_INK) {
            path.addCircle((width * fArr[MODE_DRAW]) + rectF.left, (height * fArr[MODE_FIT]) + rectF.top, max * fArr[MODE_INK], Path.Direction.CW);
        } else {
            path.moveTo(rectF.left + (fArr[MODE_DRAW] * width), rectF.top + (fArr[MODE_FIT] * height));
            for (int i = MODE_INK; i + MODE_FIT < fArr.length; i += MODE_INK) {
                path.lineTo(rectF.left + (fArr[i] * width), rectF.top + (fArr[i + MODE_FIT] * height));
            }
            path.close();
        }
        if (z2) {
            canvas.clipPath(path);
        } else {
            canvas.clipOutPath(path);
        }
        return save;
    }

    static void drawControl(Canvas canvas, String str, float f, float f2, float f3, int i) {
        if (str != null && f3 > 0.0f) {
            Fx fx = fx(str);
            if (fx != null) {
                drawFx(canvas, fx, MODE_CONTROL, f, f2, f3, 0.0f, 0.0f, i);
            } else {
                plainControl(canvas, str, f, f2, f3, i);
            }
        }
    }

    private static boolean plainControl(Canvas canvas, String str, float f, float f2, float f3, int i) {
        float controlDx = f + (controlDx(str) * f3);
        if (Symbols.drawControl(canvas, str, controlDx, f2, f3, i)) {
            return true;
        }
        float[] ownInk = ownInk(str);
        float[] fArr = CONTROL_INK.get(str);
        if (ownInk != null && fArr != null) {
            ownControl(canvas, str, controlDx, f2, ownInk, fitScale(fArr[MODE_DRAW], fArr[MODE_FIT], ownInk[MODE_INK], ownInk[MODE_CONTROL]) * f3, i);
            return false;
        }
        if (ownInk == null) {
            drawOwn(canvas, str, controlDx, f2, 36.0f * f3, i);
            return false;
        }
        ownControl(canvas, str, controlDx, f2, ownInk, controlScale(ownInk[MODE_INK], ownInk[MODE_CONTROL]) * f3, i);
        return false;
    }

    private static void ownControl(Canvas canvas, String str, float f, float f2, float[] fArr, float f3, int i) {
        Path path;
        Path path2;
        float f4 = f - ((fArr[MODE_DRAW] - 12.0f) * f3);
        float f5 = f2 - ((fArr[MODE_FIT] - 12.0f) * f3);
        float f6 = 24.0f * f3;
        if (failed(str)) {
            path = null;
            path2 = null;
        } else {
            try {
                Path path3 = GlyphData.path(str);
                path = path3 != null ? GlyphData.secondary(str) : null;
                path2 = path3;
            } catch (Throwable th) {
                path = null;
                path2 = null;
            }
        }
        Layer layer = (path2 == null || path != null) ? null : OWN_LAYERS.get(str);
        if (path2 == null || (path == null && layer == null)) {
            drawOwn(canvas, str, f4, f5, f6, i);
            return;
        }
        ownCx = f4;
        ownCy = f5;
        ownSize = f6;
        int alpha = Style.alpha(i, SECONDARY);
        if (path != null) {
            canvas.save();
            canvas.translate(f4 - (f6 / 2.0f), f5 - (f6 / 2.0f));
            canvas.scale(f3, f3);
            DATA.setColor(alpha);
            canvas.drawPath(path, DATA);
            DATA.setColor(i);
            canvas.drawPath(path2, DATA);
            canvas.restore();
            return;
        }
        RectF rectF = LAYER_INK;
        rectF.set(f - ((fArr[MODE_INK] * f3) / 2.0f), f2 - ((fArr[MODE_CONTROL] * f3) / 2.0f), ((fArr[MODE_INK] * f3) / 2.0f) + f, ((fArr[MODE_CONTROL] * f3) / 2.0f) + f2);
        int i2 = MODE_DRAW;
        while (true) {
            int i3 = i2;
            if (i3 < MODE_INK) {
                boolean z = i3 == MODE_FIT;
                int clipLayer = clipLayer(canvas, layer, rectF, z);
                canvas.translate(f4 - (f6 / 2.0f), f5 - (f6 / 2.0f));
                canvas.scale(f3, f3);
                DATA.setColor(z ? i : alpha);
                canvas.drawPath(path2, DATA);
                canvas.restoreToCount(clipLayer);
                i2 = i3 + MODE_FIT;
            } else {
                return;
            }
        }
    }

    static void drawSplitControl(Canvas canvas, String str, float f, float f2, float f3, int i, int i2, float f4) {
        float f5 = 24.0f * f3;
        if (f4 >= f2 + f5) {
            drawControl(canvas, str, f, f2, f3, i2);
            return;
        }
        if (f4 <= f2 - f5) {
            drawControl(canvas, str, f, f2, f3, i);
            return;
        }
        int save = canvas.save();
        canvas.clipRect(f - f5, f4, f + f5, f2 + f5);
        drawControl(canvas, str, f, f2, f3, i);
        canvas.restoreToCount(save);
        int save2 = canvas.save();
        canvas.clipRect(f - f5, f2 - f5, f5 + f, f4);
        drawControl(canvas, str, f, f2, f3, i2);
        canvas.restoreToCount(save2);
    }

    private static float[] ownInk(String str) {
        Path full;
        float[] fArr = INK.get(str);
        if (fArr == null) {
            float[] fArr2 = NO_INK;
            try {
                full = GlyphData.full(str);
            } catch (Throwable th) {
                XLog.e("glyph ink " + str, th);
            }
            if (full != null) {
                full.computeBounds(R, true);
                if (R.width() > 0.5f && R.height() > 0.5f) {
                    fArr = new float[]{R.centerX(), R.centerY(), R.width(), R.height()};
                    INK.put(str, fArr);
                }
            }
            fArr = fArr2;
            INK.put(str, fArr);
        }
        if (fArr.length == 4) {
            return fArr;
        }
        return null;
    }

    private static final class Fx {
        final String base;
        boolean failed;
        final float k;
        final boolean slash;

        Fx(String str, boolean z, float f) {
            this.base = str;
            this.slash = z;
            this.k = f;
        }
    }

    static void slashed(String str, String str2, float f) {
        if (str == null || str2 == null) {
            return;
        }
        FX.put(str, new Fx(str2, true, f));
    }

    static void inverted(String str, String str2, float f) {
        if (str == null || str2 == null) {
            return;
        }
        FX.put(str, new Fx(str2, false, f));
    }

    private static Fx fx(String str) {
        if (FX.isEmpty()) {
            return null;
        }
        return FX.get(str);
    }

    private static boolean plain(Canvas canvas, int i, String str, float f, float f2, float f3, float f4, float f5, int i2) {
        switch (i) {
            case MODE_FIT /* 1 */:
                if (Symbols.drawFit(canvas, str, f, f2, f3, i2)) {
                    return true;
                }
                break;
            case MODE_INK /* 2 */:
                if (Symbols.drawInk(canvas, str, f, f2, f4, f5, i2)) {
                    return true;
                }
                break;
            case MODE_CONTROL /* 3 */:
                return plainControl(canvas, str, f, f2, f3, i2);
            default:
                if (Symbols.draw(canvas, str, f, f2, f3, i2)) {
                    return true;
                }
                break;
        }
        drawOwn(canvas, str, f, f2, f3, i2);
        return false;
    }

    private static void drawFx(Canvas canvas, Fx fx, int i, float f, float f2, float f3, float f4, float f5, int i2) {
        float sqrt;
        int i3 = i2 >>> 24;
        if (i3 == 0) {
            return;
        }
        if (fx.failed || !(fx.slash || Symbols.has(fx.base))) {
            plain(canvas, i, fx.base, f, f2, f3, f4, f5, i2);
            return;
        }
        float max = ((i == MODE_CONTROL ? 36.0f * f3 : Math.max(f3, Math.max(f4, f5))) * 0.75f) + 2.0f;
        int i4 = i2 | (-16777216);
        int saveLayerAlpha = canvas.saveLayerAlpha(f - max, f2 - max, f + max, f2 + max, i3);
        try {
            boolean plain = plain(canvas, i, fx.base, f, f2, f3, f4, f5, i4);
            RectF rectF = FX_R;
            if (plain) {
                sqrt = Symbols.lastInk(rectF);
            } else {
                if (!fx.slash) {
                    return;
                }
                float[] ownInk = ownInk(fx.base);
                float f6 = ownSize / 24.0f;
                if (ownInk == null) {
                    float f7 = ownSize * 0.4f;
                    rectF.set(ownCx - f7, ownCy - f7, ownCx + f7, f7 + ownCy);
                } else {
                    float f8 = ownCx + ((ownInk[MODE_DRAW] - 12.0f) * f6);
                    float f9 = ownCy + ((ownInk[MODE_FIT] - 12.0f) * f6);
                    rectF.set(f8 - ((ownInk[MODE_INK] * f6) / 2.0f), f9 - ((ownInk[MODE_CONTROL] * f6) / 2.0f), f8 + ((ownInk[MODE_INK] * f6) / 2.0f), ((ownInk[MODE_CONTROL] * f6) / 2.0f) + f9);
                }
                sqrt = ((float) Math.sqrt(rectF.width() * rectF.height())) / 1.05f;
            }
            float width = rectF.width();
            float height = rectF.height();
            if (width <= 0.0f || height <= 0.0f || sqrt <= 0.0f) {
                return;
            }
            float centerX = rectF.centerX();
            float centerY = rectF.centerY();
            if (fx.slash) {
                float f10 = SLASH_W * sqrt;
                float f11 = sqrt * SLASH_GAP;
                float max2 = Math.max(0.0f, (Math.max(Math.min(width, height), Math.max(width, height) * SLASH_SPAN) - f10) / 2.0f);
                FX_CUT.setStrokeWidth((f11 * 2.0f) + f10);
                canvas.drawLine(centerX - max2, centerY - max2, centerX + max2, centerY + max2, FX_CUT);
                FX_BAR.setColor(i4);
                FX_BAR.setAlpha(Math.max(MODE_DRAW, Math.min(255, Math.round(255.0f * fx.k))));
                FX_BAR.setStrokeWidth(f10);
                canvas.drawLine(centerX - max2, centerY - max2, centerX + max2, centerY + max2, FX_BAR);
            } else {
                FX_XOR.setColor(i4);
                canvas.drawCircle(centerX, centerY, (fx.k * Math.min(width, height)) / 2.0f, FX_XOR);
            }
        } catch (Throwable th) {
            fx.failed = true;
            XLog.e("glyph effect " + fx.base, th);
        } finally {
            canvas.restoreToCount(saveLayerAlpha);
        }
    }

    static boolean has(String str) {
        return GlyphData.has(str) || LEGACY.contains(str) || FX.containsKey(str);
    }

    static void draw(Canvas canvas, String str, float f, float f2, float f3, int i) {
        if (str != null && f3 > 0.0f) {
            Fx fx = fx(str);
            if (fx != null) {
                drawFx(canvas, fx, MODE_DRAW, f, f2, f3, 0.0f, 0.0f, i);
            } else if (!Symbols.draw(canvas, str, f, f2, f3, i)) {
                drawOwn(canvas, str, f, f2, f3, i);
            }
        }
    }

    static void drawFit(Canvas canvas, String str, float f, float f2, float f3, int i) {
        if (str != null && f3 > 0.0f) {
            Fx fx = fx(str);
            if (fx != null) {
                drawFx(canvas, fx, MODE_FIT, f, f2, f3, 0.0f, 0.0f, i);
            } else if (!Symbols.drawFit(canvas, str, f, f2, f3, i)) {
                drawOwn(canvas, str, f, f2, f3, i);
            }
        }
    }

    static void drawInk(Canvas canvas, String str, float f, float f2, float f3, float f4, float f5, int i) {
        if (str != null && f5 > 0.0f) {
            Fx fx = fx(str);
            if (fx != null) {
                drawFx(canvas, fx, MODE_INK, f, f2, f5, f3, f4, i);
            } else if (!Symbols.drawInk(canvas, str, f, f2, f3, f4, i)) {
                drawOwn(canvas, str, f, f2, f5, i);
            }
        }
    }

    static void drawInkFit(Canvas canvas, String str, float f, float f2, float f3, float f4, int i) {
        if (str != null && f3 > 0.0f && f4 > 0.0f) {
            if (fx(str) != null) {
                drawInk(canvas, str, f, f2, f3, f4, Math.max(f3, f4) * 1.2f, i);
                return;
            }
            if (!Symbols.drawInk(canvas, str, f, f2, f3, f4, i)) {
                float[] ownInk = ownInk(str);
                if (ownInk == null) {
                    drawOwn(canvas, str, f, f2, Math.max(f3, f4) * 1.2f, i);
                } else {
                    float min = Math.min(f3 / ownInk[MODE_INK], f4 / ownInk[MODE_CONTROL]);
                    drawOwn(canvas, str, f - ((ownInk[MODE_DRAW] - 12.0f) * min), f2 - ((ownInk[MODE_FIT] - 12.0f) * min), 24.0f * min, i);
                }
            }
        }
    }

    static void chevronUpDown(Canvas canvas, float f, float f2, float f3, int i) {
        float f4 = CHEVRON_STROKE * f3;
        float f5 = (3.5f * f3) - (f4 / 2.0f);
        float f6 = (5.15f * f3) - (f4 / 2.0f);
        float f7 = f6 - f5;
        Path path = CHEVRON;
        path.rewind();
        path.moveTo(f - f5, f2 - f7);
        path.lineTo(f, f2 - f6);
        path.lineTo(f + f5, f2 - f7);
        path.moveTo(f - f5, f2 + f7);
        path.lineTo(f, f6 + f2);
        path.lineTo(f5 + f, f2 + f7);
        CHEVRON_PAINT.setStrokeWidth(f4);
        CHEVRON_PAINT.setColor(i);
        canvas.drawPath(path, CHEVRON_PAINT);
    }

    private static void drawOwn(Canvas canvas, String str, float f, float f2, float f3, int i) {
        ownCx = f;
        ownCy = f2;
        ownSize = f3;
        DATA.setColor(i);
        if (!failed(str)) {
            try {
                if (GlyphData.draw(canvas, str, f, f2, f3, DATA)) {
                    return;
                }
            } catch (Throwable th) {
                synchronized (FAILED) {
                    if (FAILED.add(str)) {
                        XLog.e("glyph " + str, th);
                    }
                }
            }
        }
        legacy(canvas, str, f, f2, f3, i);
    }

    private static boolean failed(String str) {
        boolean z;
        synchronized (FAILED) {
            z = !FAILED.isEmpty() && FAILED.contains(str);
        }
        return z;
    }

    private static void legacy(Canvas canvas, String str, float f, float f2, float f3, int i) {
        Paint paint;
        Paint paint2;
        if (str.equals("flashlight.on")) {
            str = "flashlight";
        }
        paint = F;
        paint.setColor(i);
        paint2 = S;
        paint2.setColor(i);
        paint2.setStrokeWidth(2.0f);
        canvas.save();
        canvas.translate(f - (f3 / 2.0f), f2 - (f3 / 2.0f));
        canvas.scale(f3 / 24.0f, f3 / 24.0f);
        P.reset();
        switch (str) {
            case "airplane":
                P.moveTo(21.5f, 3.2f);
                P.cubicTo(20.6f, 2.3f, 19.2f, 2.5f, 18.3f, 3.4f);
                P.lineTo(14.6f, 7.1f);
                P.lineTo(5.0f, 4.4f);
                P.lineTo(3.4f, 6.0f);
                P.lineTo(11.4f, 10.4f);
                P.lineTo(8.0f, 13.8f);
                P.lineTo(5.0f, 13.3f);
                P.lineTo(3.8f, 14.5f);
                P.lineTo(7.4f, 16.6f);
                P.lineTo(9.5f, 20.2f);
                P.lineTo(10.7f, 19.0f);
                P.lineTo(10.2f, 16.0f);
                P.lineTo(13.6f, 12.6f);
                P.lineTo(18.0f, 20.6f);
                P.lineTo(19.6f, 19.0f);
                P.lineTo(16.9f, 9.4f);
                P.lineTo(20.6f, 5.7f);
                P.cubicTo(21.5f, 4.8f, 21.7f, 3.4f, 21.5f, 3.2f);
                P.close();
                canvas.drawPath(P, paint);
                break;
            case "share":
                paint2.setStrokeWidth(1.9f);
                canvas.drawCircle(12.0f, 12.0f, 2.2f, paint);
                R.set(6.5f, 6.5f, 17.5f, 17.5f);
                canvas.drawArc(R, 135.0f, 270.0f, false, paint2);
                R.set(2.5f, 2.5f, 21.5f, 21.5f);
                canvas.drawArc(R, 135.0f, 270.0f, false, paint2);
                break;
            case "wifi":
                paint2.setStrokeWidth(2.4f);
                canvas.drawCircle(12.0f, 18.6f, 1.9f, paint);
                R.set(7.6f, 11.6f, 16.4f, 20.4f);
                canvas.drawArc(R, 225.0f, 90.0f, false, paint2);
                R.set(4.2f, 8.2f, 19.8f, 23.8f);
                canvas.drawArc(R, 225.0f, 90.0f, false, paint2);
                R.set(SLASH_SPAN, 4.8f, 23.2f, 27.2f);
                canvas.drawArc(R, 225.0f, 90.0f, false, paint2);
                break;
            case "cellular":
                for (int i2 = MODE_DRAW; i2 < 4; i2 += MODE_FIT) {
                    float f4 = 4.0f + (i2 * 4.6f);
                    R.set(f4, 17.0f - (i2 * 3.6f), 3.0f + f4, 19.5f);
                    canvas.drawRoundRect(R, 1.0f, 1.0f, paint);
                }
                break;
            case "bluetooth":
                paint2.setStrokeWidth(1.9f);
                P.moveTo(CHEVRON_W, 7.5f);
                P.lineTo(16.5f, 16.0f);
                P.lineTo(12.0f, 20.0f);
                P.lineTo(12.0f, 4.0f);
                P.lineTo(16.5f, 8.0f);
                P.lineTo(CHEVRON_W, 16.5f);
                canvas.drawPath(P, paint2);
                break;
            case "hotspot":
                paint2.setStrokeWidth(1.9f);
                P.moveTo(9.5f, 14.5f);
                P.lineTo(14.5f, 9.5f);
                canvas.drawPath(P, paint2);
                R.set(3.5f, 11.5f, 12.5f, 20.5f);
                canvas.drawRoundRect(R, 4.5f, 4.5f, paint2);
                R.set(11.5f, 3.5f, 20.5f, 12.5f);
                canvas.drawRoundRect(R, 4.5f, 4.5f, paint2);
                break;
            case "vpn":
                paint2.setStrokeWidth(1.8f);
                P.moveTo(12.0f, 3.0f);
                P.lineTo(19.0f, 6.0f);
                P.lineTo(19.0f, 11.5f);
                P.cubicTo(19.0f, 16.0f, 16.0f, 19.5f, 12.0f, 21.0f);
                P.cubicTo(8.0f, 19.5f, 5.0f, 16.0f, 5.0f, 11.5f);
                P.lineTo(5.0f, 6.0f);
                P.close();
                canvas.drawPath(P, paint2);
                break;
            case "rotation":
                paint2.setStrokeWidth(1.9f);
                R.set(3.0f, 3.0f, 21.0f, 21.0f);
                canvas.drawArc(R, 300.0f, 300.0f, false, paint2);
                P.moveTo(17.2f, 2.8f);
                P.lineTo(20.2f, 4.8f);
                P.lineTo(17.6f, 7.4f);
                canvas.drawPath(P, paint2);
                R.set(8.5f, 11.0f, 15.5f, 16.5f);
                canvas.drawRoundRect(R, 1.4f, 1.4f, paint);
                paint2.setStrokeWidth(1.6f);
                R.set(9.8f, 7.6f, 14.2f, 12.4f);
                canvas.drawArc(R, 180.0f, 180.0f, false, paint2);
                canvas.drawLine(9.8f, 10.0f, 9.8f, 11.4f, paint2);
                canvas.drawLine(14.2f, 10.0f, 14.2f, 11.4f, paint2);
                break;
            case "bell":
            case "bell.slash":
                P.moveTo(12.0f, 3.0f);
                P.cubicTo(8.4f, 3.0f, 6.2f, 5.6f, 6.2f, 9.0f);
                P.lineTo(6.2f, 13.2f);
                P.lineTo(4.2f, 16.4f);
                P.lineTo(19.8f, 16.4f);
                P.lineTo(17.8f, 13.2f);
                P.lineTo(17.8f, 9.0f);
                P.cubicTo(17.8f, 5.6f, 15.6f, 3.0f, 12.0f, 3.0f);
                P.close();
                canvas.drawPath(P, paint);
                R.set(9.6f, 17.4f, 14.4f, 21.2f);
                canvas.drawArc(R, 0.0f, 180.0f, true, paint);
                if (str.equals("bell.slash")) {
                    paint2.setStrokeWidth(2.2f);
                    canvas.drawLine(4.0f, 3.5f, 20.0f, 20.5f, paint2);
                    break;
                }
                break;
            case "moon":
                P.moveTo(14.5f, 3.2f);
                P.cubicTo(9.6f, 3.4f, 5.6f, 7.4f, 5.6f, 12.4f);
                P.cubicTo(5.6f, 17.4f, 9.7f, 21.4f, 14.7f, 21.4f);
                P.cubicTo(16.9f, 21.4f, 18.9f, 20.6f, 20.4f, 19.3f);
                P.cubicTo(15.1f, 19.1f, 11.6f, 15.2f, 11.6f, 10.6f);
                P.cubicTo(11.6f, 7.6f, 12.7f, 5.0f, 14.5f, 3.2f);
                P.close();
                canvas.drawPath(P, paint);
                break;
            case "flashlight":
                P.moveTo(8.0f, 2.5f);
                P.lineTo(16.0f, 2.5f);
                P.lineTo(16.0f, CHEVRON_W);
                P.lineTo(14.3f, 10.2f);
                P.lineTo(14.3f, 20.2f);
                P.cubicTo(14.3f, 21.0f, 13.7f, 21.6f, 12.9f, 21.6f);
                P.lineTo(11.1f, 21.6f);
                P.cubicTo(CHEVRON_H, 21.6f, 9.7f, 21.0f, 9.7f, 20.2f);
                P.lineTo(9.7f, 10.2f);
                P.lineTo(8.0f, CHEVRON_W);
                P.close();
                canvas.drawPath(P, paint);
                break;
            case "timer":
                paint2.setStrokeWidth(1.9f);
                canvas.drawCircle(12.0f, 12.5f, 8.6f, paint2);
                canvas.drawLine(12.0f, 12.5f, 15.6f, 8.4f, paint2);
                canvas.drawLine(12.0f, 2.4f, 12.0f, 3.9f, paint2);
                canvas.drawCircle(12.0f, 12.5f, 1.4f, paint);
                break;
            case "calculator":
                Paint paint3 = HOLE;
                canvas.saveLayer(0.0f, 0.0f, 24.0f, 24.0f, null);
                R.set(5.0f, 2.5f, 19.0f, 21.5f);
                canvas.drawRoundRect(R, 3.0f, 3.0f, paint);
                R.set(7.2f, 4.6f, 16.8f, 8.2f);
                canvas.drawRoundRect(R, 1.0f, 1.0f, paint3);
                int i3 = MODE_DRAW;
                while (true) {
                    int i4 = i3;
                    if (i4 < MODE_CONTROL) {
                        for (int i5 = MODE_DRAW; i5 < MODE_CONTROL; i5 += MODE_FIT) {
                            canvas.drawCircle(8.6f + (i5 * 3.4f), 11.4f + (i4 * 3.4f), 1.15f, paint3);
                        }
                        i3 = i4 + MODE_FIT;
                    } else {
                        canvas.restore();
                        break;
                    }
                }
            case "camera":
                P.moveTo(8.4f, 5.5f);
                P.lineTo(9.6f, 3.8f);
                P.lineTo(14.4f, 3.8f);
                P.lineTo(15.6f, 5.5f);
                P.lineTo(19.0f, 5.5f);
                P.cubicTo(20.4f, 5.5f, 21.5f, 6.6f, 21.5f, 8.0f);
                P.lineTo(21.5f, 17.5f);
                P.cubicTo(21.5f, 18.9f, 20.4f, 20.0f, 19.0f, 20.0f);
                P.lineTo(5.0f, 20.0f);
                P.cubicTo(3.6f, 20.0f, 2.5f, 18.9f, 2.5f, 17.5f);
                P.lineTo(2.5f, 8.0f);
                P.cubicTo(2.5f, 6.6f, 3.6f, 5.5f, 5.0f, 5.5f);
                P.close();
                P.addCircle(12.0f, 12.6f, 4.4f, Path.Direction.CCW);
                P.setFillType(Path.FillType.EVEN_ODD);
                canvas.drawPath(P, paint);
                canvas.drawCircle(12.0f, 12.6f, 2.6f, paint);
                break;
            case "mirroring":
                paint2.setStrokeWidth(1.8f);
                R.set(2.8f, 4.0f, 16.6f, 14.4f);
                canvas.drawRoundRect(R, 2.2f, 2.2f, paint2);
                R.set(7.4f, 9.6f, 21.2f, 20.0f);
                canvas.drawRoundRect(R, 2.2f, 2.2f, paint2);
                break;
            case "scanner":
                paint2.setStrokeWidth(1.9f);
                P.moveTo(3.0f, 8.0f);
                P.lineTo(3.0f, 5.0f);
                P.quadTo(3.0f, 3.0f, 5.0f, 3.0f);
                P.lineTo(8.0f, 3.0f);
                P.moveTo(16.0f, 3.0f);
                P.lineTo(19.0f, 3.0f);
                P.quadTo(21.0f, 3.0f, 21.0f, 5.0f);
                P.lineTo(21.0f, 8.0f);
                P.moveTo(21.0f, 16.0f);
                P.lineTo(21.0f, 19.0f);
                P.quadTo(21.0f, 21.0f, 19.0f, 21.0f);
                P.lineTo(16.0f, 21.0f);
                P.moveTo(8.0f, 21.0f);
                P.lineTo(5.0f, 21.0f);
                P.quadTo(3.0f, 21.0f, 3.0f, 19.0f);
                P.lineTo(3.0f, 16.0f);
                canvas.drawPath(P, paint2);
                R.set(7.5f, 7.5f, 11.0f, 11.0f);
                canvas.drawRoundRect(R, 0.6f, 0.6f, paint);
                R.set(13.0f, 7.5f, 16.5f, 11.0f);
                canvas.drawRoundRect(R, 0.6f, 0.6f, paint);
                R.set(7.5f, 13.0f, 11.0f, 16.5f);
                canvas.drawRoundRect(R, 0.6f, 0.6f, paint);
                R.set(13.6f, 13.6f, 16.5f, 16.5f);
                canvas.drawRoundRect(R, 0.6f, 0.6f, paint);
                break;
            case "sun":
                canvas.drawCircle(12.0f, 12.0f, 4.4f, paint);
                paint2.setStrokeWidth(2.0f);
                int i6 = MODE_DRAW;
                while (true) {
                    int i7 = i6;
                    if (i7 >= 8) {
                        break;
                    } else {
                        double d = (3.141592653589793d * i7) / 4.0d;
                        canvas.drawLine((((float) Math.cos(d)) * 7.2f) + 12.0f, (((float) Math.sin(d)) * 7.2f) + 12.0f, (((float) Math.cos(d)) * 9.4f) + 12.0f, (((float) Math.sin(d)) * 9.4f) + 12.0f, paint2);
                        i6 = i7 + MODE_FIT;
                    }
                }
            case "speaker":
                P.moveTo(3.0f, 9.0f);
                P.lineTo(CHEVRON_W, 9.0f);
                P.lineTo(12.0f, 4.5f);
                P.lineTo(12.0f, 19.5f);
                P.lineTo(CHEVRON_W, 15.0f);
                P.lineTo(3.0f, 15.0f);
                P.close();
                canvas.drawPath(P, paint);
                paint2.setStrokeWidth(1.9f);
                R.set(10.0f, 8.0f, 18.0f, 16.0f);
                canvas.drawArc(R, -50.0f, 100.0f, false, paint2);
                R.set(9.0f, 4.5f, 22.0f, 19.5f);
                canvas.drawArc(R, -50.0f, 100.0f, false, paint2);
                break;
            case "play":
                P.moveTo(CHEVRON_W, 4.5f);
                P.lineTo(20.0f, 12.0f);
                P.lineTo(CHEVRON_W, 19.5f);
                P.close();
                canvas.drawPath(P, paint);
                break;
            case "pause":
                R.set(6.0f, 4.5f, 10.0f, 19.5f);
                canvas.drawRoundRect(R, 1.2f, 1.2f, paint);
                R.set(14.0f, 4.5f, 18.0f, 19.5f);
                canvas.drawRoundRect(R, 1.2f, 1.2f, paint);
                break;
            case "next":
            case "previous":
                if (str.equals("previous")) {
                    canvas.scale(-1.0f, 1.0f, 12.0f, 12.0f);
                }
                P.moveTo(2.5f, 6.5f);
                P.lineTo(11.5f, 12.0f);
                P.lineTo(2.5f, 17.5f);
                P.close();
                P.moveTo(11.5f, 6.5f);
                P.lineTo(20.5f, 12.0f);
                P.lineTo(11.5f, 17.5f);
                P.close();
                canvas.drawPath(P, paint);
                break;
            case "airplay":
                paint2.setStrokeWidth(1.8f);
                R.set(3.5f, 3.0f, 20.5f, 16.0f);
                canvas.drawArc(R, 150.0f, 240.0f, false, paint2);
                R.set(CHEVRON_W, 6.4f, 17.0f, 13.6f);
                canvas.drawArc(R, 160.0f, 220.0f, false, paint2);
                P.moveTo(12.0f, 13.0f);
                P.lineTo(17.0f, 21.0f);
                P.lineTo(CHEVRON_W, 21.0f);
                P.close();
                canvas.drawPath(P, paint);
                break;
            case "plus":
                paint2.setStrokeWidth(2.0f);
                canvas.drawLine(12.0f, 6.0f, 12.0f, 18.0f, paint2);
                canvas.drawLine(6.0f, 12.0f, 18.0f, 12.0f, paint2);
                break;
            case "power":
                paint2.setStrokeWidth(2.0f);
                R.set(5.0f, 5.5f, 19.0f, 19.5f);
                canvas.drawArc(R, -60.0f, 300.0f, false, paint2);
                canvas.drawLine(12.0f, 3.5f, 12.0f, 11.5f, paint2);
                break;
            case "music":
                P.moveTo(9.0f, 17.0f);
                P.lineTo(9.0f, 5.0f);
                P.lineTo(19.0f, 3.0f);
                P.lineTo(19.0f, 15.0f);
                paint2.setStrokeWidth(1.8f);
                canvas.drawPath(P, paint2);
                canvas.drawCircle(CHEVRON_W, 17.5f, 2.4f, paint);
                canvas.drawCircle(17.0f, 15.5f, 2.4f, paint);
                break;
            case "heart":
                P.moveTo(12.0f, 20.5f);
                P.cubicTo(4.5f, 15.5f, 2.5f, 12.0f, 2.5f, 8.6f);
                P.cubicTo(2.5f, 5.7f, 4.7f, 3.5f, 7.4f, 3.5f);
                P.cubicTo(9.4f, 3.5f, 11.0f, 4.6f, 12.0f, 6.4f);
                P.cubicTo(13.0f, 4.6f, 14.6f, 3.5f, 16.6f, 3.5f);
                P.cubicTo(19.3f, 3.5f, 21.5f, 5.7f, 21.5f, 8.6f);
                P.cubicTo(21.5f, 12.0f, 19.5f, 15.5f, 12.0f, 20.5f);
                P.close();
                canvas.drawPath(P, paint);
                break;
            case "antenna":
                paint2.setStrokeWidth(1.8f);
                canvas.drawCircle(12.0f, 9.5f, 1.8f, paint);
                canvas.drawLine(12.0f, 11.0f, 12.0f, 21.0f, paint2);
                R.set(CHEVRON_W, 4.5f, 17.0f, 14.5f);
                canvas.drawArc(R, 135.0f, 90.0f, false, paint2);
                canvas.drawArc(R, -45.0f, 90.0f, false, paint2);
                R.set(3.0f, 0.5f, 21.0f, 18.5f);
                canvas.drawArc(R, 140.0f, 80.0f, false, paint2);
                canvas.drawArc(R, -40.0f, 80.0f, false, paint2);
                break;
            default:
                canvas.drawCircle(12.0f, 12.0f, 3.0f, paint);
                break;
        }
        canvas.restore();
    }
}
