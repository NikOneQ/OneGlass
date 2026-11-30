package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.os.SystemClock;
import dev.flexy.controlcenter.Glass;

/* loaded from: classes.dex */
final class LiquidToggle {
    static final float H = 28.0f;
    static final long HOLD_MS = 2500;
    static final float PAD = 2.0f;
    private static final float PRESSED = 1.5f;
    static final float THUMB_H = 24.0f;
    static final float THUMB_W = 40.0f;
    static final int TRACK_OFF = 1551399040;
    static final float TRAVEL = 20.0f;
    static final float W = 64.0f;
    private boolean down;
    private float downX;
    private boolean dragged;
    private float fraction;
    private long holdUntil;
    private boolean init;
    private float lastValue;
    private float lastX;
    private boolean releasePending;
    private final Glass.Spring value = new Glass.Spring(1.0f, 1000.0f, 0.001f);
    private final Glass.Spring press = new Glass.Spring(1.0f, 1000.0f, 0.001f);
    private final Glass.Spring scaleX = new Glass.Spring(0.6f, 250.0f, 0.001f);
    private final Glass.Spring scaleY = new Glass.Spring(0.7f, 250.0f, 0.001f);
    private final Glass.Spring velocity = new Glass.Spring(0.5f, 300.0f, 0.01f);
    private final Glass.Look look = new Glass.Look();
    private final RectF track = new RectF();
    private final RectF thumb = new RectF();
    private float pt = 1.0f;

    LiquidToggle() {
        this.scaleX.snap(1.0f);
        this.scaleY.snap(1.0f);
        this.look.refractionHeight = 0.0f;
        this.look.refractionAmount = 0.0f;
        this.look.heightShare = 10.0f;
        this.look.amountShare = 10.0f;
        this.look.depthEffect = 0.0f;
        this.look.saturation = 1.0f;
        this.look.rimStyle = 1;
        this.look.rimWidth = 0.33333334f;
        this.look.rimBlur = 0.16666667f;
        this.look.rimFalloff = PAD;
        this.look.glowAlpha = 0.0f;
        this.look.ringAlpha = 0.0f;
        this.look.shadowRadius = 4.0f;
        this.look.shadowOffsetY = 0.6666667f;
        this.look.shadowAlpha = 0.05f;
        this.look.erase = 0.0f;
        this.look.eraseExact = true;
        this.look.edgeBand = 0.0f;
    }

    void takeFrom(LiquidToggle liquidToggle) {
        if (liquidToggle != null && liquidToggle != this) {
            this.value.snap(liquidToggle.value.value);
            this.value.target = liquidToggle.value.target;
            this.value.velocity = liquidToggle.value.velocity;
            this.press.snap(liquidToggle.press.value);
            this.press.target = liquidToggle.press.target;
            this.scaleX.snap(liquidToggle.scaleX.value);
            this.scaleX.target = liquidToggle.scaleX.target;
            this.scaleY.snap(liquidToggle.scaleY.value);
            this.scaleY.target = liquidToggle.scaleY.target;
            this.velocity.snap(liquidToggle.velocity.value);
            this.fraction = liquidToggle.fraction;
            this.init = liquidToggle.init;
            this.releasePending = liquidToggle.releasePending;
            this.holdUntil = liquidToggle.holdUntil;
            this.lastValue = liquidToggle.lastValue;
        }
    }

    void layout(float f, float f2, float f3) {
        this.pt = f3;
        this.track.set(f - (W * f3), f2 - (14.0f * f3), f, (14.0f * f3) + f2);
    }

    void layoutCentered(float f, float f2, float f3) {
        layout((32.0f * f3) + f, f2, f3);
    }

    RectF track() {
        return this.track;
    }

    boolean hit(float f, float f2) {
        float f3 = 8.0f * this.pt;
        return f >= this.track.left - f3 && f <= this.track.right + f3 && f2 >= this.track.top - f3 && f2 <= f3 + this.track.bottom;
    }

    private void pressIn() {
        this.press.target = 1.0f;
        this.scaleX.target = PRESSED;
        this.scaleY.target = PRESSED;
    }

    private void releaseLater() {
        this.releasePending = true;
    }

    private void animateTo(float f) {
        this.fraction = f;
        this.value.target = f;
        pressIn();
        releaseLater();
    }

    boolean step(float f, boolean z) {
        float f2 = z ? 1.0f : 0.0f;
        if (!this.init) {
            this.init = true;
            this.fraction = f2;
            this.value.snap(f2);
            this.lastValue = f2;
        } else if (!this.down && this.fraction != f2 && SystemClock.uptimeMillis() >= this.holdUntil) {
            animateTo(f2);
        }
        if (f <= 0.0f) {
            f = 0.008333334f;
        }
        boolean step = this.value.step(f);
        float f3 = (this.value.value - this.lastValue) / f;
        this.lastValue = this.value.value;
        Glass.Spring spring = this.velocity;
        if (!step) {
            f3 = 0.0f;
        }
        spring.target = f3;
        if (this.releasePending && !this.down && Math.abs(this.value.value - this.value.target) < 0.025f) {
            this.releasePending = false;
            this.press.target = 0.0f;
            this.scaleX.target = 1.0f;
            this.scaleY.target = 1.0f;
        }
        return (((this.press.step(f) | step) | this.scaleX.step(f)) | this.scaleY.step(f)) || this.velocity.step(f) || this.releasePending;
    }

    void down(float f) {
        this.down = true;
        this.dragged = false;
        this.downX = f;
        this.lastX = f;
        this.releasePending = false;
        pressIn();
    }

    void move(float f, float f2) {
        if (this.down) {
            if (!this.dragged && Math.abs(f - this.downX) > f2) {
                this.dragged = true;
                this.lastX = this.downX + (Math.signum(f - this.downX) * f2);
            }
            if (this.dragged) {
                float max = (f - this.lastX) / Math.max(1.0f, TRAVEL * this.pt);
                this.lastX = f;
                this.fraction = Math.max(0.0f, Math.min(1.0f, max + this.fraction));
                this.value.target = this.fraction;
                this.holdUntil = SystemClock.uptimeMillis() + HOLD_MS;
            }
        }
    }

    int up(boolean z, boolean z2) {
        int i;
        if (!this.down) {
            return -1;
        }
        this.down = false;
        if (this.dragged) {
            this.fraction = this.fraction >= 0.5f ? 1.0f : 0.0f;
            i = this.fraction == 1.0f ? 1 : 0;
        } else if (z2) {
            this.fraction = z ? 0.0f : 1.0f;
            i = this.fraction != 1.0f ? 0 : 1;
        } else {
            this.fraction = z ? 1.0f : 0.0f;
            i = -1;
        }
        this.value.target = this.fraction;
        if (i >= 0) {
            this.holdUntil = SystemClock.uptimeMillis() + HOLD_MS;
        }
        this.dragged = false;
        releaseLater();
        return i;
    }

    void cancel(boolean z) {
        if (this.down) {
            this.down = false;
            this.dragged = false;
            this.fraction = z ? 1.0f : 0.0f;
            this.value.target = this.fraction;
            releaseLater();
        }
    }

    void flip(boolean z) {
        this.holdUntil = SystemClock.uptimeMillis() + HOLD_MS;
        animateTo(z ? 1.0f : 0.0f);
    }

    boolean held() {
        return this.down;
    }

    void draw(Canvas canvas, CCView cCView, float f) {
        if (f > 0.001f) {
            int mix = Style.mix(TRACK_OFF, -13577896, Math.max(0.0f, Math.min(1.0f, this.value.value)));
            cCView.fillRoundRect(canvas, this.track, this.track.height() / PAD, Style.alpha(mix, f), false);
            float f2 = this.velocity.value / 50.0f;
            float max = this.scaleX.value / (1.0f - Math.max(-0.2f, Math.min(0.2f, 0.75f * f2)));
            float max2 = (1.0f - Math.max(-0.2f, Math.min(0.2f, f2 * 0.25f))) * this.scaleY.value;
            float f3 = this.track.left + ((22.0f + (TRAVEL * this.value.value)) * this.pt);
            float centerY = this.track.centerY();
            float f4 = max * TRAVEL * this.pt;
            float f5 = max2 * 12.0f * this.pt;
            this.thumb.set(f3 - f4, centerY - f5, f4 + f3, f5 + centerY);
            float max3 = Math.max(0.0f, Math.min(1.0f, this.press.value));
            if (!cCView.glassReady() || max3 <= 0.001f) {
                if (cCView.glassReady()) {
                    this.look.surface = -1;
                    applyPress(0.0f);
                    cCView.glass(canvas, this.look, this.thumb, this.thumb.height() / PAD, false, f, null);
                    return;
                }
                cCView.fillRoundRect(canvas, this.thumb, this.thumb.height() / PAD, Style.alpha(-1, f), false);
                return;
            }
            if (cCView.glassSamples()) {
                this.look.surface = (Math.round(255.0f * (1.0f - max3)) << 24) | 16777215;
                applyPress(max3);
                cCView.glassUnderlay(this.track, mix, 0.6666667f + (0.08333331f * max3), max3 * 0.75f);
            } else {
                this.look.surface = (Math.round(255.0f * (1.0f - (0.86f * max3))) << 24) | 16777215;
                applyPress(max3);
            }
            cCView.glass(canvas, this.look, this.thumb, this.thumb.height() / PAD, false, f, null);
        }
    }

    private void applyPress(float f) {
        this.look.refractionHeight = 5.0f * f;
        this.look.refractionAmount = 10.0f * f;
        this.look.dispersion = 0.5f * f;
        this.look.rimAlpha = f;
        this.look.innerRadius = 4.0f * f;
        this.look.innerOffsetY = 4.0f * f;
        this.look.innerAlpha = 0.15f * f;
    }
}
