package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.FeatureLaunchers;
import dev.flexy.controlcenter.Glass;

/* loaded from: classes.dex */
final class LaunchPowerOff extends Panel {
    private static final float CANCEL_D = 64.0f;
    private static final float CANCEL_FROM_BOTTOM = 112.0f;
    private static final float COMMIT = 0.85f;
    private static final int DIM = -1728053248;
    private static final Glass.Look GLASS = makeGlass();
    private static final long HOLD_MS = 500;
    private static final float KNOB_D = 56.0f;
    private static final float KNOB_INSET = 4.0f;
    private static final float SHIMMER_BAND = 100.0f;
    private static final long SHIMMER_MS = 2800;
    private static final float TEXT_SIZE = 17.0f;
    private static final float TOGGLE_CY = 168.0f;
    private static final float TOGGLE_H = 34.0f;
    private static final float TOGGLE_PAD = 16.0f;
    private static final float TOGGLE_TEXT = 15.0f;
    private static final float TRACK_H = 64.0f;
    private static final float TRACK_TOP = 70.0f;
    private static final float TRACK_W = 320.0f;
    private final Glass.Spring black;
    private final RectF cancel;
    private final RectF cancelNow;
    private final Glass.Spring cancelPress;
    private boolean committed;
    private boolean downCancel;
    private boolean downEmpty;
    private boolean downToggle;
    private boolean downTrack;
    private float downX;
    private float downY;
    private boolean dragKnob;
    private final Runnable hold;
    private final Glass.Spring knob;
    private float knobStart;
    private float lastX;
    private float lastY;
    private final Glass.Spring modeT;
    private boolean moved;
    private CCView owner;
    private final RectF powerButton;
    private boolean restart;
    private final RectF scratch;
    private final LinearGradient shimmer;
    private final Matrix shimmerMatrix;
    private final TextPaint shine;
    private final float slop;
    private final float[] textSize;
    private final float[] textW;
    private final Runnable timeout;
    private final RectF toggle;
    private final Glass.Spring togglePress;
    private final float[] toggleW;
    private final RectF track;
    private final RectF trackNow;

    LaunchPowerOff(CCView cCView) {
        super(1);
        this.track = new RectF();
        this.trackNow = new RectF();
        this.powerButton = new RectF();
        this.toggle = new RectF();
        this.cancel = new RectF();
        this.scratch = new RectF();
        this.knob = new Glass.Spring(0.75f, Style.stiffness(0.45f), 0.001f);
        this.modeT = new Glass.Spring(1.0f, Style.stiffness(0.3f), 0.002f);
        this.black = new Glass.Spring(1.0f, Style.stiffness(0.35f), 0.002f);
        this.togglePress = new Glass.Spring(0.7f, Style.stiffness(0.25f), 0.002f);
        this.cancelPress = new Glass.Spring(0.7f, Style.stiffness(0.25f), 0.002f);
        this.shine = new TextPaint(1);
        this.shimmer = new LinearGradient(0.0f, 0.0f, 1.0f, 0.0f, new int[]{-855638017, -1, -855638017}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP);
        this.shimmerMatrix = new Matrix();
        this.textSize = new float[]{TEXT_SIZE, TEXT_SIZE};
        this.textW = new float[2];
        this.toggleW = new float[2];
        this.timeout = LaunchPowerOff$$Lambda$1.lambdaFactory$(this);
        this.hold = LaunchPowerOff$$Lambda$2.lambdaFactory$(this);
        this.cancelNow = new RectF();
        this.continuous = false;
        int i = 8;
        try {
            i = ViewConfiguration.get(cCView.getContext()).getScaledTouchSlop();
        } catch (Throwable th) {
        }
        this.slop = i;
        this.knob.snap(0.0f);
        this.modeT.snap(0.0f);
        this.black.snap(0.0f);
        this.owner = cCView;
    }

    private static Glass.Look makeGlass() {
        Glass.Look module = Glass.Look.module();
        module.gain = 0.5f;
        module.surface = 352321535;
        module.erase = 0.35f;
        module.eraseExact = true;
        module.veil = 402653183;
        return module;
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        float pt = cCView.pt();
        float screenWidth = cCView.screenWidth();
        float screenHeight = cCView.screenHeight();
        this.to.set(cCView.sx(0.0f), cCView.sy(0.0f), cCView.sx(screenWidth / pt), cCView.sy(screenHeight / pt));
        if (cCView.tablet()) {
            this.to.set(0.0f, 0.0f, cCView.getWidth(), cCView.getHeight());
        }
        this.toRadius = 0.0f;
        this.shimmerMatrix.setScale(SHIMMER_BAND * pt, 1.0f);
        this.shimmer.setLocalMatrix(this.shimmerMatrix);
        float sx = cCView.sx((screenWidth / pt) / 2.0f);
        this.track.set(sx - (160.0f * pt), cCView.sy(TRACK_TOP), (160.0f * pt) + sx, cCView.sy(134.0f));
        float sy = cCView.sy((screenHeight / pt) - CANCEL_FROM_BOTTOM);
        float f = 32.0f * pt;
        this.cancel.set(sx - f, sy - f, sx + f, sy + f);
        float width = this.track.width() - (86.0f * pt);
        String[] strArr = {FeatureLaunchers.T.SLIDE_POWER_OFF, FeatureLaunchers.T.SLIDE_RESTART};
        for (int i = 0; i < 2; i++) {
            float f2 = TEXT_SIZE;
            Style.text(this.shine, TEXT_SIZE * pt, TEXT_SIZE, 400, -1);
            float measureText = this.shine.measureText(strArr[i]);
            while (measureText > width && f2 > 13.0f) {
                f2 -= 0.5f;
                Style.text(this.shine, f2 * pt, f2, 400, -1);
                measureText = this.shine.measureText(strArr[i]);
            }
            this.textSize[i] = f2;
            this.textW[i] = measureText;
        }
        this.toggleW[0] = cCView.text(TOGGLE_TEXT, 600, -1).measureText(FeatureLaunchers.T.RESTART);
        this.toggleW[1] = cCView.text(TOGGLE_TEXT, 600, -1).measureText(FeatureLaunchers.T.POWER_OFF);
        placeToggle(cCView);
        sourceFromPower(cCView);
    }

    private void sourceFromPower(CCView cCView) {
        RectF powerRect = cCView.powerRect();
        if (powerRect != null && !powerRect.isEmpty()) {
            this.powerButton.set(powerRect);
        } else {
            float max = Math.max(cCView.pt(), 3.0f);
            float centerX = this.track.centerX();
            float centerY = this.track.centerY();
            this.powerButton.set(centerX - (max / 2.0f), centerY - (max / 2.0f), centerX + (max / 2.0f), (max / 2.0f) + centerY);
        }
        this.from.set(this.powerButton);
        this.fromRadius = this.powerButton.height() / 2.0f;
    }

    private void placeToggle(CCView cCView) {
        float pt = cCView.pt();
        float clamp01 = Style.clamp01(this.modeT.value);
        float f = (clamp01 * (this.toggleW[1] - this.toggleW[0])) + this.toggleW[0] + (32.0f * pt);
        float centerX = this.track.centerX();
        float sy = cCView.sy(TOGGLE_CY);
        this.toggle.set(centerX - (f / 2.0f), sy - (TEXT_SIZE * pt), (f / 2.0f) + centerX, (pt * TEXT_SIZE) + sy);
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean contains(float f, float f2) {
        return true;
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean closesOnOutsideTap() {
        return false;
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean onBack(CCView cCView) {
        return this.committed;
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        boolean step = super.step(cCView, f) | this.knob.step(f) | this.black.step(f) | this.togglePress.step(f) | this.cancelPress.step(f);
        if (this.modeT.step(f)) {
            placeToggle(cCView);
            step = true;
        }
        return step || (!this.closing && !this.committed && ((Style.clamp01(this.knob.value) * 2.2f) > 1.0f ? 1 : ((Style.clamp01(this.knob.value) * 2.2f) == 1.0f ? 0 : -1)) < 0);
    }

    @Override // dev.flexy.controlcenter.Panel
    void draw(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float f2 = this.morph.value;
        float clamp01 = Style.clamp01(f2);
        if (f * clamp01 > 0.001f) {
            canvas.drawRect(0.0f, 0.0f, cCView.getWidth(), cCView.getHeight(), cCView.flat(Style.alpha(DIM, f * clamp01)));
            this.trackNow.set(this.powerButton.left + ((this.track.left - this.powerButton.left) * f2), this.powerButton.top + ((this.track.top - this.powerButton.top) * f2), this.powerButton.right + ((this.track.right - this.powerButton.right) * f2), this.powerButton.bottom + ((this.track.bottom - this.powerButton.bottom) * f2));
            if (this.trackNow.width() < 2.0f || this.trackNow.height() < 2.0f) {
                this.trackNow.set(this.track);
            }
            float contentAlpha = contentAlpha() * f;
            cCView.glass(canvas, GLASS, this.trackNow, this.trackNow.height() / 2.0f, false, f * Style.clamp01(2.0f * clamp01), null);
            scale(this.toggle, 1.0f - (0.04f * this.togglePress.value), this.scratch);
            cCView.glass(canvas, GLASS, this.scratch, this.scratch.height() / 2.0f, false, contentAlpha, null);
            float f3 = (0.6f + (0.4f * clamp01)) * (1.0f + (0.06f * this.cancelPress.value));
            RectF scale = scale(this.cancel, f3, this.cancelNow);
            cCView.glass(canvas, GLASS, scale, scale.height() / 2.0f, false, f * clamp01, null);
            if (contentAlpha > 0.001f) {
                drawSlider(canvas, cCView, contentAlpha, pt);
                float clamp012 = Style.clamp01(this.modeT.value);
                float centerY = this.scratch.centerY() + (5.3f * pt);
                if (clamp012 < 0.999f) {
                    cCView.drawTextCentered(canvas, FeatureLaunchers.T.RESTART, this.scratch.centerX(), centerY, TOGGLE_TEXT, 600, Style.alpha(-1, (1.0f - clamp012) * contentAlpha));
                }
                if (clamp012 > 0.001f) {
                    cCView.drawTextCentered(canvas, FeatureLaunchers.T.POWER_OFF, this.scratch.centerX(), centerY, TOGGLE_TEXT, 600, Style.alpha(-1, clamp012 * contentAlpha));
                }
            }
            cCView.glyphPx(canvas, "xmark", scale.centerX(), scale.centerY(), 24.0f * pt * f3, Style.alpha(-1, f * clamp01));
            cCView.drawTextCentered(canvas, FeatureLaunchers.T.CANCEL, this.cancel.centerX(), this.cancel.bottom + (22.0f * pt), TOGGLE_TEXT, 400, Style.alpha(-1, f * clamp01));
            float clamp013 = Style.clamp01(this.black.value);
            if (clamp013 > 0.001f) {
                canvas.drawRect(0.0f, 0.0f, cCView.getWidth(), cCView.getHeight(), cCView.flat(Style.alpha(-16777216, clamp013 * f)));
            }
        }
    }

    private static RectF scale(RectF rectF, float f, RectF rectF2) {
        float width = (rectF.width() * f) / 2.0f;
        float height = (rectF.height() * f) / 2.0f;
        rectF2.set(rectF.centerX() - width, rectF.centerY() - height, width + rectF.centerX(), height + rectF.centerY());
        return rectF2;
    }

    private void drawSlider(Canvas canvas, CCView cCView, float f, float f2) {
        float height = this.trackNow.height() / Math.max(1.0f, this.track.height());
        int save = canvas.save();
        canvas.clipRect(this.trackNow);
        canvas.translate(this.trackNow.left, this.trackNow.centerY());
        canvas.scale(height, height);
        canvas.translate(-this.track.left, -this.track.centerY());
        float clamp01 = Style.clamp01(this.modeT.value);
        float clamp012 = Style.clamp01(this.knob.value);
        float f3 = 28.0f * f2;
        float width = this.track.left + (KNOB_INSET * f2) + f3 + ((this.track.width() - (2.0f * ((KNOB_INSET * f2) + f3))) * clamp012);
        float centerY = this.track.centerY();
        float clamp013 = f * (1.0f - Style.clamp01(clamp012 * 2.2f));
        float f4 = ((((this.track.left + (8.0f * f2)) + (2.0f * f3)) + this.track.right) - (14.0f * f2)) / 2.0f;
        drawShimmer(canvas, cCView, 0, FeatureLaunchers.T.SLIDE_POWER_OFF, f4, centerY, clamp013 * (1.0f - clamp01));
        drawShimmer(canvas, cCView, 1, FeatureLaunchers.T.SLIDE_RESTART, f4, centerY, clamp013 * clamp01);
        cCView.fillCircle(canvas, width, centerY, f3, Style.alpha(-1, f));
        float f5 = 30.0f * f2;
        if (clamp01 < 0.999f) {
            cCView.glyphPx(canvas, "power", width, centerY, f5, Style.alpha(-51140, (1.0f - clamp01) * f));
        }
        if (clamp01 > 0.001f) {
            cCView.glyphPx(canvas, "arrow.clockwise", width, centerY, f5, Style.alpha(-13318311, f * clamp01));
        }
        canvas.restoreToCount(save);
    }

    private void drawShimmer(Canvas canvas, CCView cCView, int i, String str, float f, float f2, float f3) {
        if (f3 > 0.003f) {
            float pt = cCView.pt();
            float f4 = this.textSize[i];
            Style.text(this.shine, f4 * pt, f4, 400, -1);
            float f5 = this.textW[i];
            float f6 = f - (f5 / 2.0f);
            float f7 = SHIMMER_BAND * pt;
            float uptimeMillis = ((f5 + f7) * ((SystemClock.uptimeMillis() % SHIMMER_MS) / 2800.0f)) + (f6 - f7);
            this.shine.setShader(this.shimmer);
            this.shine.setAlpha(Math.round(255.0f * Style.clamp01(f3)));
            int save = canvas.save();
            canvas.translate(uptimeMillis, 0.0f);
            canvas.drawText(str, f6 - uptimeMillis, (pt * f4 * 0.35f) + f2, this.shine);
            canvas.restoreToCount(save);
            this.shine.setShader(null);
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void drawContent(Canvas canvas, CCView cCView, float f) {
    }

    private boolean onKnob(float f, float f2, float f3) {
        float f4 = 28.0f * f3;
        float width = f - (((this.track.width() - (2.0f * ((KNOB_INSET * f3) + f4))) * Style.clamp01(this.knob.value)) + ((this.track.left + (KNOB_INSET * f3)) + f4));
        float centerY = f2 - this.track.centerY();
        float f5 = f4 + (12.0f * f3);
        return (width * width) + (centerY * centerY) <= f5 * f5;
    }

    private static boolean inflated(RectF rectF, float f, float f2, float f3) {
        return f2 >= rectF.left - f && f2 <= rectF.right + f && f3 >= rectF.top - f && f3 <= rectF.bottom + f;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        float pt = cCView.pt();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 6) {
            this.downX += f - this.lastX;
            this.downY += f2 - this.lastY;
        }
        this.lastX = f;
        this.lastY = f2;
        switch (actionMasked) {
            case 0:
                this.dragKnob = false;
                this.downToggle = false;
                this.downCancel = false;
                this.downEmpty = false;
                this.downTrack = false;
                this.moved = false;
                this.downX = f;
                this.downY = f2;
                if (!this.committed && !this.closing) {
                    if (onKnob(f, f2, pt)) {
                        this.dragKnob = true;
                        this.knobStart = this.knob.value;
                        this.knob.snap(this.knob.value);
                    } else if (inflated(this.toggle, 6.0f * pt, f, f2)) {
                        this.downToggle = true;
                        this.togglePress.animateTo(1.0f, 0.2f, 0.8f);
                    } else if (inflated(this.cancel, 8.0f * pt, f, f2)) {
                        this.downCancel = true;
                        this.cancelPress.animateTo(1.0f, 0.2f, 0.8f);
                    } else if (!inflated(this.track, KNOB_INSET * pt, f, f2)) {
                        this.downEmpty = true;
                    } else {
                        this.downTrack = true;
                        postHold(true);
                    }
                    cCView.invalidate();
                    break;
                }
                break;
            case 1:
                if (!this.dragKnob || this.committed) {
                    if (this.downToggle) {
                        this.restart = this.restart ? false : true;
                        this.modeT.animateTo(this.restart ? 1.0f : 0.0f, 0.3f, 1.0f);
                    } else if (this.downCancel) {
                        close(cCView);
                    } else if (this.downEmpty && !this.moved && !this.committed) {
                        close(cCView);
                    }
                } else if (this.knob.value >= COMMIT) {
                    commit(cCView);
                } else {
                    this.knob.animateTo(0.0f, 0.45f, 0.75f);
                }
                endTouch(cCView);
                break;
            case 2:
                if (!this.moved && Math.hypot(f - this.downX, f2 - this.downY) > this.slop) {
                    this.moved = true;
                }
                if (this.downTrack && this.moved) {
                    this.downTrack = false;
                    postHold(false);
                }
                if (this.dragKnob && !this.committed) {
                    this.knob.snap(Style.clamp01(((f - this.downX) / Math.max(1.0f, this.track.width() - (((28.0f * pt) + (pt * KNOB_INSET)) * 2.0f))) + this.knobStart));
                    cCView.invalidate();
                    break;
                } else if (this.downToggle && !inflated(this.toggle, 6.0f * pt, f, f2)) {
                    this.downToggle = false;
                    this.togglePress.animateTo(0.0f, 0.35f, 0.6f);
                    cCView.invalidate();
                    break;
                } else if (this.downCancel && !inflated(this.cancel, 8.0f * pt, f, f2)) {
                    this.downCancel = false;
                    this.cancelPress.animateTo(0.0f, 0.35f, 0.6f);
                    cCView.invalidate();
                    break;
                }
                break;
            case 3:
                if (this.dragKnob && !this.committed) {
                    this.knob.animateTo(0.0f, 0.45f, 0.75f);
                }
                endTouch(cCView);
                break;
        }
    }

    private void endTouch(CCView cCView) {
        this.dragKnob = false;
        this.downToggle = false;
        this.downCancel = false;
        this.downEmpty = false;
        this.downTrack = false;
        postHold(false);
        this.togglePress.animateTo(0.0f, 0.35f, 0.6f);
        this.cancelPress.animateTo(0.0f, 0.35f, 0.6f);
        cCView.invalidate();
    }

    private void postHold(boolean z) {
        try {
            Controls.handler().removeCallbacks(this.hold);
            if (z) {
                Controls.handler().postDelayed(this.hold, HOLD_MS);
            }
        } catch (Throwable th) {
            XLog.e("launchers: power hold timer", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onHold() {
        CCView cCView = this.owner;
        if (this.downTrack && cCView != null && !this.committed && !this.closing) {
            this.downTrack = false;
            cCView.haptic(0);
            close(cCView);
            LaunchActions.onePowerMenu();
        }
    }

    private void commit(CCView cCView) {
        this.committed = true;
        this.knob.animateTo(1.0f, 0.25f, 1.0f);
        cCView.haptic(16);
        boolean z = this.restart;
        try {
            if (LaunchActions.powerNeedsUnlock()) {
                this.committed = false;
                close(cCView);
                Launch.secured(LaunchPowerOff$$Lambda$3.lambdaFactory$(z));
            } else {
                this.black.animateTo(1.0f, 0.35f, 1.0f);
                LaunchActions.power(z, this.timeout);
                Controls.handler().postDelayed(this.timeout, 8000L);
            }
        } catch (Throwable th) {
            XLog.e("launchers: power", th);
            giveUp();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void giveUp() {
        try {
            Controls.handler().removeCallbacks(this.timeout);
        } catch (Throwable th) {
        }
        CCView cCView = this.owner;
        if (cCView != null && !this.closing) {
            this.committed = false;
            this.black.animateTo(0.0f, 0.3f, 1.0f);
            this.knob.animateTo(0.0f, 0.45f, 0.75f);
            close(cCView);
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean keepsOnRotation() {
        return true;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onOrientationChanged(CCView cCView) {
        boolean z = this.dragKnob;
        this.dragKnob = false;
        this.downToggle = false;
        this.downCancel = false;
        this.downEmpty = false;
        this.downTrack = false;
        this.moved = false;
        postHold(false);
        this.togglePress.animateTo(0.0f, 0.35f, 0.6f);
        this.cancelPress.animateTo(0.0f, 0.35f, 0.6f);
        if (z && !this.committed) {
            this.knob.animateTo(0.0f, 0.45f, 0.75f);
        }
        cCView.invalidate();
    }

    @Override // dev.flexy.controlcenter.Panel
    void onClosed(CCView cCView) {
        try {
            Controls.handler().removeCallbacks(this.timeout);
            Controls.handler().removeCallbacks(this.hold);
        } catch (Throwable th) {
        }
        this.owner = null;
    }
}
