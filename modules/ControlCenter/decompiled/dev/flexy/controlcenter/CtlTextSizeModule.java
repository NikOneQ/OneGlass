package dev.flexy.controlcenter;

import android.app.ActivityManager;
import android.content.ContentResolver;
import android.content.Context;
import android.graphics.Canvas;
import android.os.SystemClock;
import android.provider.Settings;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final class CtlTextSizeModule extends Module {
    private int dragStep;
    private float start;
    private int written;
    private long writtenAt;
    static final float[] STEPS = {0.85f, 1.0f, 1.15f, 1.3f, 1.5f, 1.8f, 2.0f};
    private static final int N = STEPS.length;

    CtlTextSizeModule(Modules.Info info) {
        super(info);
        this.dragStep = -1;
        this.written = -1;
    }

    private static int systemStep() {
        float f = 1.0f;
        try {
            Context context = Controls.context();
            if (context != null) {
                f = context.getResources().getConfiguration().fontScale;
            }
        } catch (Throwable th) {
        }
        int i = 1;
        for (int i2 = 0; i2 < N; i2++) {
            if (Math.abs(STEPS[i2] - f) < Math.abs(STEPS[i] - f)) {
                i = i2;
            }
        }
        return i;
    }

    private int shownStep() {
        if (this.dragStep >= 0) {
            return this.dragStep;
        }
        int systemStep = systemStep();
        if (this.written >= 0) {
            if (systemStep != this.written && SystemClock.uptimeMillis() - this.writtenAt <= 3000) {
                return this.written;
            }
            this.written = -1;
            return systemStep;
        }
        return systemStep;
    }

    private static float fill(int i) {
        return (i + 1.0f) / N;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean draggable() {
        return true;
    }

    @Override // dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float fill = fill(shownStep());
        float radius = radius(cCView, this.bounds);
        cCView.sliderFill(canvas, this.bounds, fill, radius, continuous(), Style.alpha(-395272, f));
        float height = this.bounds.bottom - (this.bounds.height() * fill);
        float max = Math.max(1.0f, 0.8f * pt);
        int alpha = Style.alpha(1090519039, f);
        float min = 0.18f * Math.min(this.bounds.width(), this.bounds.height());
        for (int i = 1; i < N; i++) {
            float height2 = this.bounds.bottom - ((i / N) * this.bounds.height());
            if (height2 < height - max && height2 > this.bounds.top + (0.35f * radius)) {
                canvas.drawRect(this.bounds.left + min, height2 - (max / 2.0f), this.bounds.right - min, (max / 2.0f) + height2, cCView.flat(alpha));
            }
        }
        float min2 = Math.min(this.bounds.width(), this.bounds.height());
        float centerX = this.bounds.centerX();
        float f2 = this.bounds.bottom - (min2 / 2.0f);
        if (this.w >= 2 && this.h >= 2) {
            centerX = this.bounds.left + (33.75f * pt);
            f2 = this.bounds.bottom - (33.75f * pt);
        }
        Glyphs.drawSplit(canvas, "textsize", centerX, f2, Glyphs.boxPt("textsize", 30.0f) * pt, Style.alpha(-16742145, f), Style.alpha(-1, f), height);
    }

    @Override // dev.flexy.controlcenter.Module
    void onDragStart(CCView cCView) {
        int shownStep = shownStep();
        this.dragStep = shownStep;
        this.start = (shownStep + 0.5f) / N;
    }

    @Override // dev.flexy.controlcenter.Module
    void onDrag(CCView cCView, float f, float f2) {
        int max = Math.max(0, Math.min(N - 1, (int) Math.floor((this.start - (f2 / Math.max(1.0f, this.bounds.height()))) * N)));
        if (max != this.dragStep) {
            this.dragStep = max;
            cCView.haptic(27);
            cCView.invalidate();
        }
    }

    @Override // dev.flexy.controlcenter.Module
    void onDragEnd(CCView cCView, boolean z) {
        int i = this.dragStep;
        this.dragStep = -1;
        if (i >= 0 && i != systemStep()) {
            this.written = i;
            this.writtenAt = SystemClock.uptimeMillis();
            write(STEPS[i]);
            cCView.invalidate();
        }
    }

    private static void write(float f) {
        try {
            Controls.background().post(CtlTextSizeModule$$Lambda$1.lambdaFactory$(Float.toString(f)));
        } catch (Throwable th) {
            XLog.e("ctl: font scale", th);
        }
    }

    static /* synthetic */ void lambda$write$0(String str) {
        boolean z;
        try {
            Context context = Controls.context();
            try {
                z = Boolean.TRUE.equals(Settings.System.class.getMethod("putStringForUser", ContentResolver.class, String.class, String.class, Integer.TYPE).invoke(null, context.getContentResolver(), "font_scale", str, Integer.valueOf(((Integer) ActivityManager.class.getMethod("getCurrentUser", new Class[0]).invoke(null, new Object[0])).intValue())));
            } catch (Throwable th) {
                z = false;
            }
            if (!z) {
                Settings.System.putString(context.getContentResolver(), "font_scale", str);
            }
        } catch (Throwable th2) {
            XLog.e("ctl: font scale", th2);
        }
    }

    @Override // dev.flexy.controlcenter.Module
    void onLongPress(CCView cCView, String str) {
        try {
            CtlControls.fontSettings();
        } catch (Throwable th) {
            Features.failed("text size hold", th);
        }
    }
}
