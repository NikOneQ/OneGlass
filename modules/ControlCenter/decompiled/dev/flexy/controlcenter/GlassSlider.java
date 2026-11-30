package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;
import dev.flexy.controlcenter.GlassPaint;
import dev.flexy.controlcenter.Ui;

/* loaded from: classes.dex */
final class GlassSlider extends View {
    private static final float ICON = 30.0f;
    private static final float PRESSED = 1.5f;
    private static final float THUMB_H = 24.0f;
    private static final float THUMB_W = 40.0f;
    private static final float TRACK_H = 6.0f;
    private final GlassPaint.Backdrop backdrop;
    private final Ui.Clock clock;
    private boolean down;
    private float downX;
    private float downY;
    private boolean dragging;
    private float fraction;
    private final GlassPaint glass;
    private boolean icons;
    private float lastValue;
    private float lastX;
    private Listener listener;
    private final int max;
    private final int min;
    private final Paint paint;
    private final Ui.Spring press;
    private boolean releasePending;
    private final Ui.Spring scaleX;
    private final Ui.Spring scaleY;
    private final int slop;
    private final RectF thumb;
    private float[] ticks;
    private final RectF tmp;
    private final RectF track;
    private final Ui ui;
    private final Ui.Spring value;
    private final Ui.Spring velocity;

    interface Listener {
        void onChanged(int i, boolean z);
    }

    GlassSlider(Ui ui, int i, int i2, int i3) {
        super(ui.context);
        this.paint = new Paint(1);
        this.value = new Ui.Spring(1.0f, 1000.0f, 5.0E-4f);
        this.press = new Ui.Spring(1.0f, 1000.0f, 0.001f);
        this.scaleX = new Ui.Spring(0.6f, 250.0f, 0.001f);
        this.scaleY = new Ui.Spring(0.7f, 250.0f, 0.001f);
        this.velocity = new Ui.Spring(0.5f, 300.0f, 0.01f);
        this.clock = new Ui.Clock();
        this.track = new RectF();
        this.thumb = new RectF();
        this.tmp = new RectF();
        this.backdrop = GlassSlider$$Lambda$1.lambdaFactory$(this);
        this.ui = ui;
        this.min = i;
        this.max = Math.max(i + 1, i2);
        this.glass = new GlassPaint(ui.density);
        this.slop = ViewConfiguration.get(ui.context).getScaledTouchSlop();
        this.fraction = toFraction(i3);
        this.value.snap(this.fraction);
        this.lastValue = this.fraction;
        this.press.snap(0.0f);
        this.scaleX.snap(1.0f);
        this.scaleY.snap(1.0f);
        this.velocity.snap(0.0f);
        setFocusable(true);
    }

    void setListener(Listener listener) {
        this.listener = listener;
    }

    void setTicks(int... iArr) {
        this.ticks = new float[iArr.length];
        for (int i = 0; i < iArr.length; i++) {
            this.ticks[i] = toFraction(iArr[i]);
        }
        invalidate();
    }

    void setClearTintedIcons(boolean z) {
        this.icons = z;
        requestLayout();
        invalidate();
    }

    void setValue(int i) {
        if (!this.down) {
            this.fraction = toFraction(i);
            this.value.target = this.fraction;
            invalidate();
        }
    }

    int value() {
        return Math.round(this.min + (this.fraction * (this.max - this.min)));
    }

    private float toFraction(int i) {
        return Math.max(0.0f, Math.min(1.0f, (i - this.min) / (this.max - this.min)));
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(View.MeasureSpec.getSize(i), this.ui.px(this.ticks != null ? 48.0f : 44.0f));
    }

    private void layoutTrack() {
        float dp = (this.icons ? this.ui.dp(38.0f) : 0.0f) + this.ui.dp(10.0f);
        float dp2 = this.ui.dp(22.0f);
        this.track.set(getPaddingLeft() + dp, dp2 - this.ui.dp(3.0f), (getWidth() - getPaddingRight()) - dp, dp2 + this.ui.dp(3.0f));
    }

    private float thumbCenter(float f) {
        float dp = this.ui.dp(THUMB_W);
        return (dp / 2.0f) + Math.max((-dp) / 4.0f, Math.min(this.track.width() - ((3.0f * dp) / 4.0f), ((-dp) / 2.0f) + (this.track.width() * f))) + this.track.left;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!isEnabled()) {
            return false;
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        switch (motionEvent.getActionMasked()) {
            case 0:
                layoutTrack();
                this.down = true;
                this.dragging = false;
                this.downX = x;
                this.downY = y;
                this.lastX = x;
                this.clock.reset();
                return true;
            case 1:
                if (!this.down) {
                    return false;
                }
                this.down = false;
                if (!this.dragging) {
                    this.fraction = Math.max(0.0f, Math.min(1.0f, (x - this.track.left) / this.track.width()));
                    this.value.target = this.fraction;
                    this.press.target = 1.0f;
                    this.scaleX.target = PRESSED;
                    this.scaleY.target = PRESSED;
                    playSoundEffect(0);
                }
                this.dragging = false;
                this.releasePending = true;
                if (this.listener != null) {
                    this.listener.onChanged(value(), true);
                }
                invalidate();
                return true;
            case 2:
                if (!this.down) {
                    return false;
                }
                if (!this.dragging) {
                    float abs = Math.abs(x - this.downX);
                    float abs2 = Math.abs(y - this.downY);
                    if (abs > this.slop && abs > abs2) {
                        this.dragging = true;
                        this.lastX = this.downX + (Math.signum(x - this.downX) * this.slop);
                        getParent().requestDisallowInterceptTouchEvent(true);
                        this.releasePending = false;
                        this.press.target = 1.0f;
                        this.scaleX.target = PRESSED;
                        this.scaleY.target = PRESSED;
                        invalidate();
                    } else if (abs2 > this.slop) {
                        this.down = false;
                        return false;
                    }
                }
                if (this.dragging) {
                    float max = (x - this.lastX) / Math.max(1.0f, this.track.width());
                    this.lastX = x;
                    this.fraction = Math.max(0.0f, Math.min(1.0f, this.fraction + max));
                    this.value.target = this.fraction;
                    if (this.listener != null) {
                        this.listener.onChanged(value(), false);
                    }
                    invalidate();
                }
                return true;
            case 3:
                if (!this.down) {
                    return false;
                }
                this.down = false;
                if (this.dragging && this.listener != null) {
                    this.listener.onChanged(value(), true);
                }
                this.dragging = false;
                this.releasePending = true;
                invalidate();
                return true;
            default:
                return true;
        }
    }

    private boolean step() {
        float tick = this.clock.tick();
        boolean step = this.value.step(tick);
        float f = (this.value.value - this.lastValue) / tick;
        this.lastValue = this.value.value;
        Ui.Spring spring = this.velocity;
        if (!step) {
            f = 0.0f;
        }
        spring.target = f;
        if (this.releasePending && !this.dragging && Math.abs(this.value.value - this.value.target) < 0.025f) {
            this.releasePending = false;
            this.press.target = 0.0f;
            this.scaleX.target = 1.0f;
            this.scaleY.target = 1.0f;
        }
        return (((this.press.step(tick) | step) | this.scaleX.step(tick)) | this.scaleY.step(tick)) || this.velocity.step(tick) || this.releasePending || this.dragging;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawTrack(Canvas canvas, boolean z) {
        if (z) {
            this.paint.setColor(this.ui.card);
            canvas.drawRect(this.track.left - this.ui.dp(THUMB_W), this.track.top - this.ui.dp(ICON), this.ui.dp(THUMB_W) + this.track.right, this.ui.dp(ICON) + this.track.bottom, this.paint);
        }
        float height = this.track.height() / 2.0f;
        this.paint.setColor(this.ui.track);
        canvas.drawRoundRect(this.track, height, height, this.paint);
        float max = Math.max(0.0f, Math.min(1.0f, this.value.value));
        if (max > 0.0f) {
            this.tmp.set(this.track.left, this.track.top, (max * this.track.width()) + this.track.left, this.track.bottom);
            this.paint.setColor(this.ui.accent);
            canvas.drawRoundRect(this.tmp, height, height, this.paint);
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        boolean step = step();
        layoutTrack();
        drawTrack(canvas, false);
        if (this.ticks != null) {
            this.paint.setColor(this.ui.tertiaryLabel);
            float dp = this.ui.dp(9.0f) + this.track.bottom;
            for (float f : this.ticks) {
                canvas.drawCircle((f * this.track.width()) + this.track.left, dp, this.ui.dp(PRESSED), this.paint);
            }
        }
        if (this.icons) {
            drawIcons(canvas);
        }
        float f2 = this.velocity.value / 10.0f;
        float max = this.scaleX.value / (1.0f - Math.max(-0.2f, Math.min(0.2f, 0.75f * f2)));
        float max2 = (1.0f - Math.max(-0.2f, Math.min(0.2f, f2 * 0.25f))) * this.scaleY.value;
        float thumbCenter = thumbCenter(Math.max(0.0f, Math.min(1.0f, this.value.value)));
        float centerY = this.track.centerY();
        float dp2 = max * this.ui.dp(20.0f);
        float dp3 = max2 * this.ui.dp(12.0f);
        this.thumb.set(thumbCenter - dp2, centerY - dp3, dp2 + thumbCenter, dp3 + centerY);
        float max3 = Math.max(0.0f, Math.min(1.0f, this.press.value));
        this.glass.surface = Ui.alpha(-1, 1.0f - max3);
        this.glass.blur = this.ui.dp(8.0f) * (1.0f - max3);
        this.glass.lensHeight = this.ui.dp(10.0f) * max3;
        this.glass.lensAmount = this.ui.dp(14.0f) * max3;
        this.glass.dispersion = true;
        this.glass.rimAlpha = max3;
        this.glass.innerRadius = this.ui.dp(4.0f) * max3;
        this.glass.innerOffset = this.ui.dp(4.0f) * max3;
        this.glass.innerAlpha = 0.15f * max3;
        this.glass.shadowRadius = this.ui.dp(4.0f);
        this.glass.shadowOffset = this.ui.dp(1.0f);
        this.glass.shadowAlpha = this.ui.night ? 0.3f : 0.12f;
        this.glass.pressAlpha = 0.0f;
        this.glass.draw(canvas, this.thumb, this.thumb.height() / 2.0f, max3 > 0.001f ? this.backdrop : null);
        if (step) {
            postInvalidateOnAnimation();
        } else {
            this.clock.reset();
        }
    }

    private void drawIcons(Canvas canvas) {
        float dp = this.ui.dp(13.0f);
        float centerY = this.track.centerY();
        float dp2 = this.ui.dp(15.0f) + getPaddingLeft();
        float width = (getWidth() - getPaddingRight()) - this.ui.dp(15.0f);
        this.paint.setStrokeWidth(this.ui.dp(1.6f));
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < 2) {
                float f = i2 == 0 ? dp2 : width;
                float dp3 = this.ui.dp(3.5f);
                this.tmp.set(f - (dp * 0.62f), centerY - (dp * 0.62f), (dp * 0.28f) + f, (dp * 0.28f) + centerY);
                this.paint.setColor(this.ui.secondaryLabel);
                this.paint.setStyle(i2 == 0 ? Paint.Style.STROKE : Paint.Style.FILL);
                if (i2 == 1) {
                    this.paint.setColor(Ui.alpha(this.ui.secondaryLabel, 0.55f));
                }
                canvas.drawRoundRect(this.tmp, dp3, dp3, this.paint);
                this.tmp.set(f - (dp * 0.28f), centerY - (dp * 0.28f), f + (dp * 0.62f), (dp * 0.62f) + centerY);
                if (i2 == 0) {
                    this.paint.setStyle(Paint.Style.FILL);
                    this.paint.setColor(this.ui.card);
                    canvas.drawRoundRect(this.tmp, dp3, dp3, this.paint);
                    this.paint.setStyle(Paint.Style.STROKE);
                    this.paint.setColor(this.ui.secondaryLabel);
                } else {
                    this.paint.setColor(this.ui.secondaryLabel);
                }
                canvas.drawRoundRect(this.tmp, dp3, dp3, this.paint);
                i = i2 + 1;
            } else {
                this.paint.setStyle(Paint.Style.FILL);
                return;
            }
        }
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("android.widget.SeekBar");
        accessibilityNodeInfo.setRangeInfo(AccessibilityNodeInfo.RangeInfo.obtain(0, this.min, this.max, value()));
        accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
        accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
    }

    @Override // android.view.View
    public boolean performAccessibilityAction(int i, Bundle bundle) {
        float max = Math.max(1.0f / (this.max - this.min), 0.05f);
        if (i == 4096 || i == 8192) {
            float f = this.fraction;
            if (i != 4096) {
                max = -max;
            }
            this.fraction = Math.max(0.0f, Math.min(1.0f, max + f));
            this.value.target = this.fraction;
            if (this.listener != null) {
                this.listener.onChanged(value(), true);
            }
            invalidate();
            return true;
        }
        return super.performAccessibilityAction(i, bundle);
    }
}
