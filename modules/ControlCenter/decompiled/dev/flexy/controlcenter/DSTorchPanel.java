package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.os.SystemClock;
import dev.flexy.controlcenter.Glass;

/* loaded from: classes.dex */
final class DSTorchPanel extends DSSliderPanel {
    static final int FILL = 1301728767;
    static final float GLYPH_ABOVE = 101.4f;
    private static final float GLYPH_HALF = 26.0f;
    static final float GLYPH_SCALE = 1.75f;
    static final float GLYPH_SIDE = 64.0f;
    static final int LEVELS = 5;
    static final int LINE = 1174405119;
    static final float LINE_W = 0.7f;
    private boolean big;
    private float glyphMinY;
    private boolean land;
    private int level;
    private boolean titled;
    private boolean usable;
    private long wroteAt;
    private final Glass.Spring fill = new Glass.Spring(0.9f, Style.stiffness(0.25f), 0.002f);
    private final Glass.Look mixed = new Glass.Look();
    private final RectF area = new RectF();

    DSTorchPanel() {
        DSState.install();
        this.level = Controls.torch() ? DSState.torchLevel() : 0;
        this.fill.snap(this.level);
        this.usable = Controls.torch() || DSState.torchUsable();
        DSState.refreshTorch();
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel, dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        super.layout(cCView);
        this.land = cCView.landscape();
        if (this.land) {
            this.to.offset((GLYPH_SIDE * this.pt) / 2.0f, 0.0f);
        }
        this.glyphMinY = cCView.contentArea(this.area).top + (GLYPH_HALF * this.pt);
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    float value() {
        return this.level / 5.0f;
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    boolean endTicks() {
        return false;
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    void placeSource(CCView cCView) {
        Module placedSource = placedSource();
        this.titled = false;
        this.big = false;
        if (placedSource != null && placedSource.w >= 2 && placedSource.h >= 2) {
            this.srcDX = (this.from.left + (this.pt * 32.0f)) - this.from.centerX();
            this.srcDY = this.from.height() - (this.pt * 32.0f);
            this.srcScale = 0.75f;
            this.titled = true;
            this.big = true;
            return;
        }
        if (placedSource != null && placedSource.w >= 2) {
            this.srcDX = (this.from.left + (this.from.height() / 2.0f)) - this.from.centerX();
            this.srcDY = this.from.height() / 2.0f;
            this.srcScale = 0.6f;
            this.titled = true;
            return;
        }
        this.srcDX = 0.0f;
        this.srcDY = this.from.height() / 2.0f;
        this.srcScale = 1.0f;
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    boolean trackEnabled(CCView cCView) {
        if (Controls.torch() || DSState.torchUsable()) {
            return true;
        }
        this.usable = false;
        DSState.showTorchUnavailable();
        DSState.refreshTorch();
        return false;
    }

    private void set(CCView cCView, int i, boolean z) {
        boolean z2 = false;
        int max = Math.max(0, Math.min(LEVELS, i));
        if (max != this.level) {
            cCView.haptic(27);
        }
        this.level = max;
        this.fill.animateTo(max, 0.25f, 0.9f);
        this.wroteAt = SystemClock.uptimeMillis();
        if (z && max > 0) {
            z2 = true;
        }
        DSState.setTorchLevel(max, z2);
        cCView.invalidateSoon();
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    void onValue(CCView cCView, float f, boolean z) {
        int round = Math.round(5.0f * f);
        if (round != this.level) {
            set(cCView, round, false);
        }
        if (z) {
            set(cCView, this.level, true);
        }
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    void onTrackTap(CCView cCView, float f, float f2) {
        int max = Math.max(0, Math.min(4, (int) Math.floor((this.track.bottom - f2) / Math.max(1.0f, this.track.height() / 5.0f)))) + 1;
        set(cCView, (max == 1 && this.level == 1) ? 0 : max, true);
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    boolean stepContent(CCView cCView, float f) {
        boolean step = this.fill.step(f);
        this.usable = Controls.torch() || DSState.torchUsable();
        long uptimeMillis = SystemClock.uptimeMillis() - this.wroteAt;
        boolean z = uptimeMillis <= 900 ? true : step;
        if (!this.dragging && uptimeMillis > 800) {
            boolean z2 = Controls.torch();
            if (!z2 && this.level > 0) {
                this.level = 0;
                this.fill.animateTo(0.0f, 0.25f, 0.9f);
                return true;
            }
            if (z2 && this.level == 0) {
                this.level = DSState.torchLevel();
                this.fill.animateTo(this.level, 0.25f, 0.9f);
                return true;
            }
            return z;
        }
        return z;
    }

    private float glassK() {
        if (Controls.torch()) {
            return Style.clamp01(progress() / 0.6f);
        }
        return 1.0f;
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    Glass.Look trackLook() {
        return !Controls.torch() ? CCView.LOOK_MODULE : this.mixed.lerp(CCView.LOOK_SELECTED, CCView.LOOK_MODULE, glassK());
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    void drawTrack(Canvas canvas, CCView cCView, RectF rectF, float f, float f2) {
        if (!this.usable) {
            f2 *= 0.4f;
        }
        float height = rectF.height() / 5.0f;
        float max = Math.max(0.0f, Math.min(5.0f, this.fill.value));
        if (f2 > 0.001f && max > 0.001f) {
            canvas.drawRect(rectF.left - 1.0f, rectF.bottom - ((max / 5.0f) * rectF.height()), 1.0f + rectF.right, 1.0f + rectF.bottom, cCView.flat(Style.alpha(FILL, f2)));
        }
        float contentAlpha = contentAlpha() * f2;
        if (contentAlpha > 0.001f) {
            int alpha = Style.alpha(LINE, contentAlpha);
            float max2 = Math.max(1.0f, LINE_W * this.pt) / 2.0f;
            int i = 1;
            while (true) {
                int i2 = i;
                if (i2 >= LEVELS) {
                    break;
                }
                float f3 = rectF.bottom - (i2 * height);
                canvas.drawRect(rectF.left - 1.0f, f3 - max2, rectF.right + 1.0f, f3 + max2, cCView.flat(alpha));
                i = i2 + 1;
            }
        }
        if (this.titled) {
            drawSourceTitles(canvas, cCView, rectF, f2);
        }
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel, dev.flexy.controlcenter.Panel
    void draw(Canvas canvas, CCView cCView, float f) {
        super.draw(canvas, cCView, f);
        float clamp01 = f * (this.closing ? Style.clamp01(Style.clamp01(this.morph.value) * 3.0f) : 1.0f);
        if (!this.usable) {
            clamp01 *= 0.4f;
        }
        if (clamp01 > 0.002f) {
            ToggleModule.drawStates(canvas, "flashlight", "flashlight.on", glyphCX(this.track), glyphCY(this.track), this.pt * ((glyphK() * (GLYPH_SCALE - this.srcScale)) + this.srcScale), Controls.torch() ? Style.mix(-16742145, -1, glassK()) : -1, clamp01, Style.clamp01(this.fill.value));
        }
    }

    private float glyphCX(RectF rectF) {
        float centerX = this.srcDX + rectF.centerX();
        return (((this.land ? rectF.left - (GLYPH_SIDE * this.pt) : rectF.centerX()) - centerX) * glyphK()) + centerX;
    }

    private float glyphCY(RectF rectF) {
        float f = rectF.bottom - this.srcDY;
        return (((this.land ? rectF.centerY() : Math.max(this.glyphMinY, rectF.top - (GLYPH_ABOVE * this.pt))) - f) * glyphK()) + f;
    }

    private void drawSourceTitles(Canvas canvas, CCView cCView, RectF rectF, float f) {
        float f2;
        float centerY;
        float f3;
        Module module = this.source;
        float clamp01 = f * (1.0f - Style.clamp01(progress() / 0.3f));
        if (module != null && clamp01 > 0.004f) {
            boolean z = Controls.torch();
            float f4 = z ? 1.0f : 0.0f;
            if (this.big) {
                f2 = rectF.left + (17.0f * this.pt);
                centerY = rectF.top + (107.0f * this.pt * (module.h / 2.0f));
                f3 = 15.0f;
            } else {
                cCView.fillCircle(canvas, glyphCX(rectF), glyphCY(rectF), this.pt * 19.0f, Style.alpha(Style.mix(536870911, 16777215, f4), clamp01));
                f2 = rectF.left + (62.6f * this.pt);
                centerY = rectF.centerY() - (3.5f * this.pt);
                f3 = 14.0f;
            }
            float f5 = (rectF.right - f2) - (12.0f * this.pt);
            if (f5 > 0.0f) {
                int mix = Style.mix(-1, -16777216, f4);
                int mix2 = Style.mix(-1711276033, -7697778, f4);
                cCView.drawText(canvas, module.title(), f2, centerY, f3, 600, Style.alpha(mix, clamp01), f5, true);
                cCView.drawText(canvas, Text.onOff(z), f2, centerY + (17.0f * this.pt), 13.0f, 400, Style.alpha(mix2, clamp01), f5, true);
            }
        }
    }
}
