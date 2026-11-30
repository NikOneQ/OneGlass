package dev.flexy.controlcenter;

import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;
import dev.flexy.controlcenter.Backdrop;

/* loaded from: classes.dex */
final class BackdropPainter implements Backdrop.Listener {
    private static final long FADE_MS = 180;
    static final int FEATHER_STEPS = 12;
    static final float OUTSIDE_DIM = 0.45f;
    private long appearAt;
    private BitmapShader blurShader;
    private long changedAt;
    private final Runnable onArrived;
    private final Runnable onDropped;
    private Backdrop.Snapshot prev;
    private Backdrop.Snapshot shaderFor;
    private BitmapShader sharpShader;
    private Backdrop.Snapshot snap;
    private final View view;
    static final int DIM = Color.argb(140, DIM, DIM, DIM);
    static final int DIM = Color.argb(140, DIM, DIM, DIM);
    private final Paint paint = new Paint(6);
    private final Paint dim = new Paint();
    private final Matrix matrix = new Matrix();
    private final int[] loc = new int[2];

    BackdropPainter(View view, Runnable runnable, Runnable runnable2) {
        this.view = view;
        this.onDropped = runnable;
        this.onArrived = runnable2;
        this.dim.setColor(DIM);
    }

    void attach() {
        Backdrop.listen(this);
    }

    void detach() {
        Backdrop.unlisten(this);
    }

    Backdrop.Snapshot snapshot() {
        return this.snap;
    }

    @Override // dev.flexy.controlcenter.Backdrop.Listener
    public void onBackdrop(Backdrop.Snapshot snapshot) {
        onBackdropTimed(snapshot);
    }

    private void onBackdropTimed(Backdrop.Snapshot snapshot) {
        if (snapshot == null) {
            this.snap = null;
            this.prev = null;
            this.shaderFor = null;
            this.sharpShader = null;
            this.blurShader = null;
            if (this.onDropped != null) {
                try {
                    this.onDropped.run();
                } catch (Throwable th) {
                    XLog.e("backdrop dropped", th);
                }
            }
            this.view.postInvalidateOnAnimation();
            return;
        }
        boolean z = !this.view.isShown();
        if (!z && this.snap != null && this.snap.rotation == snapshot.rotation && (this.snap.wallpaper || !snapshot.wallpaper)) {
            this.prev = this.snap;
            this.changedAt = SystemClock.uptimeMillis();
        } else {
            this.prev = null;
            if (valid(this.snap) == null) {
                this.appearAt = SystemClock.uptimeMillis() - (z ? FADE_MS : 0L);
            }
        }
        this.snap = snapshot;
        this.view.postInvalidateOnAnimation();
        if (this.onArrived != null) {
            try {
                this.onArrived.run();
            } catch (Throwable th2) {
                XLog.e("backdrop arrived", th2);
            }
        }
    }

    float appear() {
        if (valid(this.snap) == null) {
            return 0.0f;
        }
        float min = Math.min(1.0f, (SystemClock.uptimeMillis() - this.appearAt) / 180.0f);
        if (min < 1.0f) {
            this.view.postInvalidateOnAnimation();
        }
        return Math.max(0.0f, min);
    }

    boolean drawBackground(Canvas canvas, float f, float f2, float f3) {
        Backdrop.Snapshot valid = valid(this.snap);
        if (valid == null) {
            return false;
        }
        float appear = appear();
        float f4 = f * appear;
        float f5 = f2 * appear;
        float f6 = f3 * appear;
        if (f4 <= 0.0f && f5 <= 0.0f && f6 <= 0.0f) {
            return true;
        }
        float f7 = 1.0f;
        Backdrop.Snapshot valid2 = valid(this.prev);
        if (valid2 != null) {
            f7 = Math.min(1.0f, (SystemClock.uptimeMillis() - this.changedAt) / 180.0f);
            if (f7 < 1.0f) {
                draw(canvas, valid2, f4, f5);
                this.view.postInvalidateOnAnimation();
            } else {
                this.prev = null;
            }
        }
        draw(canvas, valid, f4 * f7, f7 * f5);
        if (f6 > 0.0f) {
            this.dim.setAlpha(Math.round(Color.alpha(DIM) * Math.min(1.0f, f6)));
            canvas.drawRect(0.0f, 0.0f, this.view.getWidth(), this.view.getHeight(), this.dim);
        }
        return true;
    }

    boolean drawBand(Canvas canvas, float f, float f2, float f3, float f4, float f5, boolean z) {
        return drawBand(canvas, f, f2, f3, f4, Float.POSITIVE_INFINITY, f5, z);
    }

    boolean drawBand(Canvas canvas, float f, float f2, float f3, float f4, float f5, float f6, boolean z) {
        Backdrop.Snapshot valid = valid(this.snap);
        if (valid == null) {
            return false;
        }
        float appear = appear();
        float f7 = f * appear;
        float f8 = f2 * appear;
        float f9 = f3 * appear;
        if (f7 <= 0.0f && f8 <= 0.0f && f9 <= 0.0f) {
            return true;
        }
        int width = this.view.getWidth();
        int height = this.view.getHeight();
        float min = Math.min(f5, width);
        boolean z2 = f5 < ((float) width);
        this.view.getLocationOnScreen(this.loc);
        float f10 = 1.0f;
        Backdrop.Snapshot valid2 = valid(this.prev);
        if (valid2 != null) {
            float min2 = Math.min(1.0f, (SystemClock.uptimeMillis() - this.changedAt) / 180.0f);
            if (min2 < 1.0f) {
                band(canvas, valid2, f7, f8, f4, min, z2, f6, z, width, height);
                this.view.postInvalidateOnAnimation();
                f10 = min2;
            } else {
                this.prev = null;
                f10 = min2;
            }
        }
        band(canvas, valid, f7 * f10, f8 * f10, f4, min, z2, f6, z, width, height);
        if (f9 > 0.0f) {
            float min3 = Math.min(1.0f, f9);
            this.dim.setAlpha(Math.round(114.75f * min3));
            canvas.drawRect(0.0f, 0.0f, width, height, this.dim);
            float alpha = 1.0f - ((1.0f - (Color.alpha(DIM) / 255.0f)) / 0.55f);
            if (alpha > 0.0f) {
                float f11 = f6 / 12.0f;
                int i = DIM;
                while (true) {
                    int i2 = i;
                    if (i2 >= FEATHER_STEPS) {
                        break;
                    }
                    float f12 = (i2 * f11) + (f4 - f6);
                    this.dim.setAlpha(Math.round((((255.0f * alpha) * min3) * (i2 + 0.5f)) / 12.0f));
                    if (f4 > 0.0f) {
                        canvas.drawRect(f12, 0.0f, f12 + f11, height, this.dim);
                    }
                    if (z2) {
                        float f13 = (min + f6) - ((i2 + 1) * f11);
                        canvas.drawRect(f13, 0.0f, f13 + f11, height, this.dim);
                    }
                    i = i2 + 1;
                }
                this.dim.setAlpha(Math.round(255.0f * alpha * min3));
                canvas.drawRect(f4, 0.0f, min, height, this.dim);
            }
        }
        return true;
    }

    private void band(Canvas canvas, Backdrop.Snapshot snapshot, float f, float f2, float f3, float f4, boolean z, float f5, boolean z2, int i, int i2) {
        this.matrix.setScale(1.0f / snapshot.scale, 1.0f / snapshot.scale);
        this.matrix.postTranslate(-this.loc[DIM], -this.loc[1]);
        boolean z3 = (!z2 || snapshot.wallpaper) ? DIM : true;
        if (!z3 && f > 0.002f) {
            this.paint.setAlpha(Math.round(255.0f * Math.min(1.0f, f)));
            canvas.drawBitmap(snapshot.soft != null ? snapshot.soft : snapshot.blurred, this.matrix, this.paint);
        }
        if (!z3) {
            f = 0.0f;
        }
        int save = canvas.save();
        canvas.clipRect(f3, 0.0f, f4, i2);
        drawWith(canvas, snapshot, f, f2);
        canvas.restoreToCount(save);
        float f6 = f5 / 12.0f;
        for (int i3 = DIM; i3 < FEATHER_STEPS; i3++) {
            float f7 = (i3 + 0.5f) / 12.0f;
            if (f3 > 0.0f) {
                float f8 = (f3 - f5) + (i3 * f6);
                int save2 = canvas.save();
                canvas.clipRect(f8, 0.0f, f8 + f6, i2);
                drawWith(canvas, snapshot, f * f7, f2 * f7);
                canvas.restoreToCount(save2);
            }
            if (z) {
                float f9 = (f4 + f5) - ((i3 + 1) * f6);
                int save3 = canvas.save();
                canvas.clipRect(f9, 0.0f, f9 + f6, i2);
                drawWith(canvas, snapshot, f * f7, f7 * f2);
                canvas.restoreToCount(save3);
            }
        }
    }

    Backdrop.Snapshot usable() {
        return valid(this.snap);
    }

    Backdrop.Snapshot fadingFrom() {
        if (this.prev != null) {
            return valid(this.prev);
        }
        return null;
    }

    float fade() {
        if (this.prev == null) {
            return 1.0f;
        }
        return Math.min(1.0f, (SystemClock.uptimeMillis() - this.changedAt) / 180.0f);
    }

    private void draw(Canvas canvas, Backdrop.Snapshot snapshot, float f, float f2) {
        this.view.getLocationOnScreen(this.loc);
        this.matrix.setScale(1.0f / snapshot.scale, 1.0f / snapshot.scale);
        this.matrix.postTranslate(-this.loc[DIM], -this.loc[1]);
        drawWith(canvas, snapshot, f, f2);
    }

    private void drawWith(Canvas canvas, Backdrop.Snapshot snapshot, float f, float f2) {
        if (snapshot.soft == null) {
            f2 = Math.max(f2, f);
        } else if (f > 0.002f && f2 < 0.998f) {
            this.paint.setAlpha(Math.round(Math.min(1.0f, f) * 255.0f));
            canvas.drawBitmap(snapshot.soft, this.matrix, this.paint);
        }
        if (f2 > 0.002f) {
            this.paint.setAlpha(Math.round(Math.min(1.0f, f2) * 255.0f));
            canvas.drawBitmap(snapshot.blurred, this.matrix, this.paint);
        }
    }

    boolean bind(RuntimeShader runtimeShader, String str, boolean z) {
        Backdrop.Snapshot valid = valid(this.snap);
        if (valid == null) {
            return false;
        }
        if (this.shaderFor != valid) {
            this.sharpShader = new BitmapShader(valid.sharp != null ? valid.sharp : valid.blurred, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            this.blurShader = new BitmapShader(valid.blurred, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            this.shaderFor = valid;
        }
        BitmapShader bitmapShader = z ? this.blurShader : this.sharpShader;
        bitmapShader.setLocalMatrix(valid.toView(this.view, this.matrix));
        runtimeShader.setInputShader(str, bitmapShader);
        return true;
    }

    private Backdrop.Snapshot valid(Backdrop.Snapshot snapshot) {
        if (snapshot == null || this.view.getDisplay() == null) {
            return null;
        }
        if (!snapshot.wallpaper && CCHost.lockScreenUp()) {
            return null;
        }
        View rootView = this.view.getRootView();
        if (rootView != null && rootView.getWidth() > 0 && (Math.abs(snapshot.screenW - rootView.getWidth()) > rootView.getWidth() / 4 || Math.abs(snapshot.screenH - rootView.getHeight()) > rootView.getHeight() / 4)) {
            return null;
        }
        if (snapshot.rotation != this.view.getDisplay().getRotation()) {
            snapshot = null;
        }
        return snapshot;
    }

    int[] onScreen() {
        this.view.getLocationOnScreen(this.loc);
        return this.loc;
    }
}
