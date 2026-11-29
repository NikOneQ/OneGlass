package com.monotonnoe.oneglass.engine;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RecordingCanvas;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.view.View;

final class LockCard {
    private static final int HALF_FROM = 8;
    private static final String LENS = "uniform shader content;\nuniform float2 size;\nuniform float radius;\nuniform float band;\nuniform float amount;\nhalf4 main(float2 p) {\n    float2 c = size * 0.5;\n    float2 q = abs(p - c) - (c - radius);\n    float d = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;\n    float2 s = sign(p - c);\n    float2 n;\n    if (q.x > 0.0 && q.y > 0.0) { n = normalize(q) * s; }\n    else if (q.x > q.y) { n = float2(s.x, 0.0); }\n    else { n = float2(0.0, s.y); }\n    float t = clamp(1.0 + d / band, 0.0, 1.0);\n    float2 sp = p - n * amount * t * t;\n    sp = clamp(sp, float2(0.5), size - 0.5);\n    return content.eval(sp);\n}\n";
    private static final String LIQUID = "uniform shader content;\nuniform float2 size;\nuniform float radius;\nuniform float height;\nuniform float amount;\nfloat circleMap(float x) {\n    return 1.0 - sqrt(max(0.0, 1.0 - x * x));\n}\nhalf4 main(float2 p) {\n    float2 c = size * 0.5;\n    float2 v = p - c;\n    float len = length(v);\n    float t = max(radius - len, 0.0);\n    float2 sp = p;\n    if (t < height && len > 0.0001) {\n        float d = circleMap(1.0 - t / height) * amount;\n        sp = p - (v / len) * d;\n    }\n    sp = clamp(sp, float2(0.5), size - 0.5);\n    return content.eval(sp);\n}\n";
    /**
     * A round card's lens, iOS 26's lock screen buttons' (8.89, fitted on its screenshot): the
     * edge bends what is behind it in a band 0.151 of the width deep, at the very edge from
     * 0.431 of the width further in (circle map, as iOS's).
     */
    static final float LIQUID_AMOUNT = 0.431f;
    static final float LIQUID_HEIGHT = 0.151f;
    private static final float ROUND_MARGIN = 0.25f;
    private int effectBlur;
    private int effectH;
    private float effectRadius;
    private int effectRefraction;
    private int effectW;
    private int h;
    private int left;
    private RuntimeShader lens;
    private int nh;
    private int nw;
    boolean round;
    private int top;
    private int w;
    private static final Paint PAINT = new Paint(2);
    private static final Path HOLE = new Path();
    private final RenderNode node = new RenderNode("BlurIconsLockCard");
    private final Matrix toScreen = new Matrix();
    private final Matrix fromScreen = new Matrix();
    private final float[] recorded = new float[9];
    private final float[] current = new float[9];
    private final Path clip = new Path();

    LockCard() {
    }

    boolean draw(Canvas canvas, View view, int i, int i2, int i3, int i4, float f, int i5, int i6) throws Exception {
        return draw(canvas, view, i, i2, i3, i4, f, i5, i6, 0.0f);
    }

    boolean draw(Canvas canvas, View view, int i, int i2, int i3, int i4, float f, int i5, int i6, float f2) throws Exception {
        if (!(canvas instanceof RecordingCanvas) || LockGlass.picture() == null) {
            return false;
        }
        int round = this.round ? Math.round(ROUND_MARGIN * Math.min(i3, i4)) : 0;
        int i7 = i3 + (round * 2);
        int i8 = i4 + (round * 2);
        this.left = i - round;
        this.top = i2 - round;
        boolean z = i5 >= HALF_FROM && i7 >= HALF_FROM && i8 >= HALF_FROM;
        int i9 = z ? (i7 + 1) / 2 : i7;
        int i10 = z ? (i8 + 1) / 2 : i8;
        if (i7 != this.w || i8 != this.h || i9 != this.nw || i10 != this.nh) {
            this.w = i7;
            this.h = i8;
            this.nw = i9;
            this.nh = i10;
            this.node.setPosition(0, 0, i9, i10);
            this.node.setPivotX(0.0f);
            this.node.setPivotY(0.0f);
            this.node.setScaleX(i7 / (float) i9);
            this.node.setScaleY(i8 / (float) i10);
        }
        if (this.lens == null || i7 != this.effectW || i8 != this.effectH || f != this.effectRadius || i5 != this.effectBlur || i6 != this.effectRefraction) {
            this.effectW = i7;
            this.effectH = i8;
            this.effectRadius = f;
            this.effectBlur = i5;
            this.effectRefraction = i6;
            if (this.lens == null) {
                this.lens = new RuntimeShader(this.round ? LIQUID : LENS);
            }
            float f3 = i9 / (float) i7;
            float min = Math.min(i3, i4);
            this.lens.setFloatUniform("size", i9, i10);
            if (this.round) {
                this.lens.setFloatUniform("radius", (min / 2.0f) * f3);
                this.lens.setFloatUniform("height", LIQUID_HEIGHT * min * f3);
                this.lens.setFloatUniform("amount", f3 * (((min * LIQUID_AMOUNT) * i6) / 100.0f));
            } else {
                this.lens.setFloatUniform("radius", Math.min(1.2f * f, min / 2.0f) * f3);
                float f4 = view.getResources().getDisplayMetrics().density;
                this.lens.setFloatUniform("band", Math.min(min * 0.32f, 6.0f * f4) * f3);
                this.lens.setFloatUniform("amount", (((f4 * 8.0f) * i6) / 100.0f) * f3);
            }
            float f5 = i9 != i7 ? (i5 / 2.0f) - 0.433f : i5;
            RenderEffect createBlurEffect = i5 > 0 ? RenderEffect.createBlurEffect(f5, f5, Shader.TileMode.CLAMP) : null;
            RenderEffect createRuntimeShaderEffect = RenderEffect.createRuntimeShaderEffect(this.lens, "content");
            this.node.setRenderEffect(createBlurEffect != null ? RenderEffect.createChainEffect(createRuntimeShaderEffect, createBlurEffect) : createRuntimeShaderEffect);
        }
        if (!record(view)) {
            return false;
        }
        this.clip.reset();
        if (this.round) {
            this.clip.addOval(round, round, round + i3, round + i4, Path.Direction.CW);
        } else {
            LockNotifications.squircle(this.clip, 0.0f, 0.0f, i3, i4, f);
        }
        canvas.save();
        canvas.translate(this.left, this.top);
        canvas.clipPath(this.clip);
        if (f2 > 0.0f) {
            HOLE.reset();
            HOLE.addRoundRect(0.0f, 0.0f, i3, i4, f2, f2, Path.Direction.CW);
            canvas.clipOutPath(HOLE);
        }
        ((RecordingCanvas) canvas).drawRenderNode(this.node);
        canvas.restore();
        return true;
    }

    private boolean record(View v) {
        Bitmap pic = LockGlass.picture();
        if (pic == null) return false;
        toScreen.reset();
        v.transformMatrixToGlobal(toScreen);
        toScreen.preTranslate(left, top);
        toScreen.getValues(recorded);
        if (!toScreen.invert(fromScreen)) return false;
        RecordingCanvas rc = node.beginRecording(nw, nh);
        try {
            if (nw != w || nh != h) rc.scale(nw / (float) w, nh / (float) h);
            rc.concat(fromScreen);
            LockGlass.concatPictureToScreen(rc);
            rc.drawBitmap(pic, 0f, 0f, PAINT);
        } finally {
            node.endRecording();
        }
        return true;
    }

    void follow(View v) {
        if (w <= 0 || node == null || !node.hasDisplayList()) return;
        toScreen.reset();
        v.transformMatrixToGlobal(toScreen);
        toScreen.preTranslate(left, top);
        toScreen.getValues(current);
        for (int i = 0; i < 9; i++) {
            float tol = i == Matrix.MTRANS_X || i == Matrix.MTRANS_Y ? 0.5f : 0.002f;
            if (Math.abs(current[i] - recorded[i]) > tol) {
                record(v);
                return;
            }
        }
    }

    void release() {
        node.discardDisplayList();
        effectW = 0;
        w = 0;
        h = 0;
        nw = 0;
        nh = 0;
    }
}
