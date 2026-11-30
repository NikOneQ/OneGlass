package dev.flexy.controlcenter;

import android.graphics.BlendMode;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RecordingCanvas;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;
import android.os.SystemClock;
import android.text.TextPaint;

/* loaded from: classes.dex */
final class Marquee {
    static final float BLUR = 4.0f;
    static final float EDGE = 26.0f;
    static final float GAP = 40.0f;
    static final long HOLD_MS = 2500;
    static final float SPEED = 30.0f;
    private Shader blurL;
    private Shader blurR;
    private boolean failed;
    private Shader sharpL;
    private Shader sharpR;
    private long t0;
    private String text;
    private float textSize;
    private float textW;
    private int textWeight;
    private final RenderNode sharp = new RenderNode("marquee");
    private final RenderNode blurred = new RenderNode("marquee-blur");
    private final Paint cut = new Paint(1);
    private final Paint layer = new Paint();
    private int openSeen = -1;
    private float shW = -1.0f;
    private float shEdge = -1.0f;
    private float blurPx = -1.0f;

    Marquee() {
    }

    float draw(Canvas canvas, CCView cCView, String str, float f, float f2, float f3, int i, int i2, float f4) {
        if (str == null || str.isEmpty()) {
            return 0.0f;
        }
        TextPaint text = cCView.text(f3, i, i2);
        if (!str.equals(this.text) || f3 != this.textSize || i != this.textWeight) {
            this.text = str;
            this.textSize = f3;
            this.textWeight = i;
            this.textW = text.measureText(str);
            this.t0 = SystemClock.uptimeMillis();
        }
        if (this.textW <= f4 || f4 <= 0.0f || this.failed || !canvas.isHardwareAccelerated()) {
            return cCView.drawText(canvas, str, f, f2, f3, i, i2, f4, true);
        }
        try {
            drawRunning(canvas, cCView, text, str, f, f2, f4);
            return f4;
        } catch (Throwable th) {
            this.failed = true;
            XLog.e("marquee: the fade-out from now on", th);
            return cCView.drawText(canvas, str, f, f2, f3, i, i2, f4, true);
        }
    }

    private void drawRunning(Canvas canvas, CCView cCView, TextPaint textPaint, String str, float f, float f2, float f3) {
        float pt = cCView.pt();
        int openCount = Features.openCount();
        if (openCount != this.openSeen) {
            this.openSeen = openCount;
            this.t0 = SystemClock.uptimeMillis();
        }
        float f4 = this.textW + (GAP * pt);
        float f5 = SPEED * pt;
        long uptimeMillis = (SystemClock.uptimeMillis() - this.t0) % (Math.max(1L, (long) ((f4 / f5) * 1000.0f)) + HOLD_MS);
        float min = uptimeMillis < HOLD_MS ? 0.0f : Math.min(f4, f5 * ((uptimeMillis - HOLD_MS) / 1000.0f));
        if (cCView.shown()) {
            if (uptimeMillis < HOLD_MS) {
                cCView.postInvalidateDelayed(Math.max(16L, HOLD_MS - uptimeMillis));
            } else {
                cCView.invalidateSoon();
            }
        }
        float textSize = textPaint.getTextSize();
        float f6 = BLUR * pt * 2.0f;
        float f7 = (f2 - (1.2f * textSize)) - f6;
        float f8 = (f6 * 2.0f) + (textSize * 1.6f);
        float floor = (float) Math.floor(f3);
        float round = Math.round(f);
        int max = Math.max(1, (int) Math.ceil(floor));
        int max2 = Math.max(1, (int) Math.ceil(f8));
        float f9 = f2 - f7;
        this.sharp.setPosition(0, 0, max, max2);
        RecordingCanvas beginRecording = this.sharp.beginRecording(max, max2);
        try {
            beginRecording.drawText(str, -min, f9, textPaint);
            if (f4 - min < this.textW + floor) {
                beginRecording.drawText(str, f4 - min, f9, textPaint);
            }
            this.sharp.endRecording();
            float f10 = BLUR * pt;
            if (f10 != this.blurPx) {
                this.blurPx = f10;
                this.blurred.setRenderEffect(RenderEffect.createBlurEffect(f10, f10, Shader.TileMode.DECAL));
            }
            this.blurred.setPosition(0, 0, max, max2);
            try {
                this.blurred.beginRecording(max, max2).drawRenderNode(this.sharp);
                this.blurred.endRecording();
                float min2 = Math.min(pt * EDGE, 0.3f * floor);
                shaders(floor, min2);
                float clamp01 = Style.clamp01(min / Math.max(1.0f, min2));
                int save = canvas.save();
                try {
                    canvas.translate(round, f7);
                    canvas.clipRect(0.0f, 0.0f, floor, f8);
                    int saveLayer = canvas.saveLayer(0.0f, 0.0f, floor, f8, null);
                    canvas.drawRenderNode(this.sharp);
                    this.cut.setBlendMode(BlendMode.DST_OUT);
                    this.cut.setShader(this.sharpR);
                    this.cut.setAlpha(255);
                    canvas.drawRect(floor - min2, 0.0f, floor + BLUR, f8, this.cut);
                    if (clamp01 > 0.0f) {
                        this.cut.setShader(this.sharpL);
                        this.cut.setAlpha(Math.round(255.0f * clamp01));
                        canvas.drawRect(-4.0f, 0.0f, min2, f8, this.cut);
                    }
                    canvas.restoreToCount(saveLayer);
                    this.cut.setBlendMode(BlendMode.DST_IN);
                    this.cut.setAlpha(255);
                    int saveLayer2 = canvas.saveLayer(floor - min2, 0.0f, floor, f8, null);
                    canvas.drawRenderNode(this.blurred);
                    this.cut.setShader(this.blurR);
                    canvas.drawRect(floor - min2, 0.0f, floor, f8, this.cut);
                    canvas.restoreToCount(saveLayer2);
                    if (clamp01 > 0.0f) {
                        this.layer.setAlpha(Math.round(255.0f * clamp01));
                        int saveLayer3 = canvas.saveLayer(0.0f, 0.0f, min2, f8, this.layer);
                        canvas.drawRenderNode(this.blurred);
                        this.cut.setShader(this.blurL);
                        canvas.drawRect(0.0f, 0.0f, min2, f8, this.cut);
                        canvas.restoreToCount(saveLayer3);
                    }
                } finally {
                    this.cut.setShader(null);
                    this.cut.setBlendMode(null);
                    canvas.restoreToCount(save);
                }
            } catch (Throwable th) {
                this.blurred.endRecording();
                throw th;
            }
        } catch (Throwable th2) {
            this.sharp.endRecording();
            throw th2;
        }
    }

    private void shaders(float f, float f2) {
        if (f != this.shW || f2 != this.shEdge) {
            this.shW = f;
            this.shEdge = f2;
            int[] iArr = {0, -16777216, -16777216};
            float[] fArr = {0.0f, 0.6f, 1.0f};
            int[] iArr2 = {0, -16777216, Integer.MIN_VALUE, 0};
            float[] fArr2 = {0.0f, 0.4f, 0.75f, 1.0f};
            this.sharpR = new LinearGradient(f - f2, 0.0f, f, 0.0f, iArr, fArr, Shader.TileMode.CLAMP);
            this.sharpL = new LinearGradient(f2, 0.0f, 0.0f, 0.0f, iArr, fArr, Shader.TileMode.CLAMP);
            this.blurR = new LinearGradient(f - f2, 0.0f, f, 0.0f, iArr2, fArr2, Shader.TileMode.CLAMP);
            this.blurL = new LinearGradient(f2, 0.0f, 0.0f, 0.0f, iArr2, fArr2, Shader.TileMode.CLAMP);
        }
    }
}
