package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;

/* loaded from: classes.dex */
final class GalleryGlass {
    private boolean recording;
    private final RenderNode content = new RenderNode("gallery");
    private final RenderNode blurred = new RenderNode("gallery-blur");
    private final Path clip = new Path();
    private float blurPx = -1.0f;

    GalleryGlass() {
    }

    Canvas begin(int i, int i2) {
        this.content.setPosition(0, 0, Math.max(1, i), Math.max(1, i2));
        RecordingCanvas beginRecording = this.content.beginRecording(Math.max(1, i), Math.max(1, i2));
        this.recording = true;
        return beginRecording;
    }

    void end(Canvas canvas) {
        if (this.recording) {
            this.recording = false;
            this.content.endRecording();
            canvas.drawRenderNode(this.content);
        }
    }

    void abandon() {
        if (this.recording) {
            this.recording = false;
            try {
                this.content.endRecording();
            } catch (Throwable th) {
            }
        }
    }

    void capsule(Canvas canvas, RectF rectF, float f, float f2, int i, int i2, float f3, int i3, int i4) {
        if (f2 != this.blurPx) {
            this.blurPx = f2;
            this.blurred.setRenderEffect(RenderEffect.createBlurEffect(f2, f2, Shader.TileMode.CLAMP));
        }
        this.blurred.setPosition(0, 0, Math.max(1, i3), Math.max(1, i4));
        RecordingCanvas beginRecording = this.blurred.beginRecording(Math.max(1, i3), Math.max(1, i4));
        try {
            beginRecording.drawColor(i);
            beginRecording.drawRenderNode(this.content);
            this.blurred.endRecording();
            int save = canvas.save();
            try {
                this.clip.rewind();
                this.clip.addRoundRect(rectF, f, f, Path.Direction.CW);
                canvas.clipPath(this.clip);
                if (f3 >= 0.999f) {
                    canvas.drawRenderNode(this.blurred);
                    if ((i2 >>> 24) != 0) {
                        canvas.drawColor(i2);
                    }
                } else {
                    int saveLayerAlpha = canvas.saveLayerAlpha(rectF, Math.round(255.0f * f3));
                    canvas.drawRenderNode(this.blurred);
                    if ((i2 >>> 24) != 0) {
                        canvas.drawColor(i2);
                    }
                    canvas.restoreToCount(saveLayerAlpha);
                }
            } finally {
                canvas.restoreToCount(save);
            }
        } catch (Throwable th) {
            this.blurred.endRecording();
            throw th;
        }
    }
}
