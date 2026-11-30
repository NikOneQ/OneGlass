package dev.flexy.uikit;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;
import dev.flexy.uikit.GlassPaint;
import dev.flexy.uikit.Ui;

public final class GlassSlider extends View {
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

    public interface Listener {
        void onChanged(int i, boolean z);
    }

    public GlassSlider(Ui ui, int i, int i2, int i3) {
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

    public void setListener(Listener l) {
        listener = l;
    }

    public void setTicks(int... values) {
        ticks = new float[values.length];
        for (int i = 0; i < values.length; i++) ticks[i] = toFraction(values[i]);
        invalidate();
    }

    public void setClearTintedIcons(boolean on) {
        icons = on;
        requestLayout();
        invalidate();
    }

    public void setValue(int v) {
        if (down) return;
        fraction = toFraction(v);
        value.target = fraction;
        invalidate();
    }

    public int value() {
        return Math.round(min + fraction * (max - min));
    }

    private float toFraction(int v) {
        return Math.max(0f, Math.min(1f, (v - min) / (float) (max - min)));
    }

    @Override // android.view.View
    protected void onMeasure(int wSpec, int hSpec) {
        setMeasuredDimension(MeasureSpec.getSize(wSpec), ui.px(ticks != null ? 48f : 44f));
    }

    private void layoutTrack() {
        float inset = ui.dp(THUMB_W / 4f) + (icons ? ui.dp(ICON + 8f) : 0f);
        float cy = ui.dp(22f);
        track.set(getPaddingLeft() + inset, cy - ui.dp(TRACK_H / 2f),
                getWidth() - getPaddingRight() - inset, cy + ui.dp(TRACK_H / 2f));
    }

    private float thumbCenter(float progress) {
        float w = ui.dp(THUMB_W);
        float x = -w / 2f + track.width() * progress;
        x = Math.max(-w / 4f, Math.min(track.width() - w * 3f / 4f, x));
        return track.left + x + w / 2f;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!isEnabled()) {
            return false;
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        switch (motionEvent.getActionMasked()) {
            case GlassButton.GLYPH_NONE /* 0 */:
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
            case Rows.GLYPH_SLIDERS /* 3 */:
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
        float dt = clock.tick();
        boolean m = value.step(dt);
        float v = (value.value - lastValue) / dt;
        lastValue = value.value;
        velocity.target = m ? v : 0f;
        if (releasePending && !dragging
                && Math.abs(value.value - value.target) < 0.025f) {
            releasePending = false;
            press.target = 0f;
            scaleX.target = 1f;
            scaleY.target = 1f;
        }
        m |= press.step(dt);
        m |= scaleX.step(dt);
        m |= scaleY.step(dt);
        m |= velocity.step(dt);
        return m || releasePending || dragging;
    }

    public void drawTrack(Canvas c, boolean asBackdrop) {
        if (asBackdrop) {
            paint.setColor(ui.card);
            c.drawRect(track.left - ui.dp(40), track.top - ui.dp(30), track.right + ui.dp(40),
                    track.bottom + ui.dp(30), paint);
        }
        float r = track.height() / 2f;
        paint.setColor(ui.track);
        c.drawRoundRect(track, r, r, paint);
        float p = Math.max(0f, Math.min(1f, value.value));
        if (p > 0f) {
            tmp.set(track.left, track.top, track.left + track.width() * p, track.bottom);
            paint.setColor(ui.accent);
            c.drawRoundRect(tmp, r, r, paint);
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas c) {
        boolean moving = step();
        layoutTrack();
        drawTrack(c, false);
        if (ticks != null) {
            paint.setColor(ui.tertiaryLabel);
            float ty = track.bottom + ui.dp(9f);
            for (float t : ticks) {
                c.drawCircle(track.left + track.width() * t, ty, ui.dp(1.5f), paint);
            }
        }
        if (icons) drawIcons(c);
        float vel = velocity.value / 10f;
        float sx = scaleX.value / (1f - Math.max(-0.2f, Math.min(0.2f, vel * 0.75f)));
        float sy = scaleY.value * (1f - Math.max(-0.2f, Math.min(0.2f, vel * 0.25f)));
        float cx = thumbCenter(Math.max(0f, Math.min(1f, value.value)));
        float cy = track.centerY();
        float hw = ui.dp(THUMB_W / 2f) * sx;
        float hh = ui.dp(THUMB_H / 2f) * sy;
        thumb.set(cx - hw, cy - hh, cx + hw, cy + hh);
        float p = Math.max(0f, Math.min(1f, press.value));
        glass.surface = Ui.alpha(0xFFFFFFFF, 1f - p);
        glass.blur = ui.dp(8f) * (1f - p);
        glass.lensHeight = ui.dp(10f) * p;
        glass.lensAmount = ui.dp(14f) * p;
        glass.dispersion = true;
        glass.rimAlpha = p;
        glass.innerRadius = ui.dp(4f) * p;
        glass.innerOffset = ui.dp(4f) * p;
        glass.innerAlpha = 0.15f * p;
        glass.shadowRadius = ui.dp(4f);
        glass.shadowOffset = ui.dp(1f);
        glass.shadowAlpha = ui.night ? 0.3f : 0.12f;
        glass.pressAlpha = 0f;
        glass.draw(c, thumb, thumb.height() / 2f, p > 0.001f ? backdrop : null);
        if (moving) postInvalidateOnAnimation();
        else clock.reset();
    }

    private void drawIcons(Canvas c) {
        float s = ui.dp(13f);
        float cy = track.centerY();
        float lx = getPaddingLeft() + ui.dp(ICON / 2f);
        float rx = getWidth() - getPaddingRight() - ui.dp(ICON / 2f);
        paint.setStrokeWidth(ui.dp(1.6f));
        for (int side = 0; side < 2; side++) {
            float x = side == 0 ? lx : rx;
            float r = ui.dp(3.5f);
            // The back square, then the front one.
            tmp.set(x - s * 0.62f, cy - s * 0.62f, x + s * 0.28f, cy + s * 0.28f);
            paint.setColor(ui.secondaryLabel);
            paint.setStyle(side == 0 ? Paint.Style.STROKE : Paint.Style.FILL);
            if (side == 1) paint.setColor(Ui.alpha(ui.secondaryLabel, 0.55f));
            c.drawRoundRect(tmp, r, r, paint);
            tmp.set(x - s * 0.28f, cy - s * 0.28f, x + s * 0.62f, cy + s * 0.62f);
            if (side == 0) {
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(ui.card);
                c.drawRoundRect(tmp, r, r, paint);
                paint.setStyle(Paint.Style.STROKE);
                paint.setColor(ui.secondaryLabel);
            } else {
                paint.setColor(ui.secondaryLabel);
            }
            c.drawRoundRect(tmp, r, r, paint);
        }
        paint.setStyle(Paint.Style.FILL);
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        info.setClassName("android.widget.SeekBar");
        info.setRangeInfo(AccessibilityNodeInfo.RangeInfo.obtain(
                AccessibilityNodeInfo.RangeInfo.RANGE_TYPE_INT, min, max, value()));
        info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
        info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
    }

    @Override // android.view.View
    public boolean performAccessibilityAction(int action, Bundle args) {
        float step = Math.max(1f / (max - min), 0.05f);
        if (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD
                || action == AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD) {
            fraction = Math.max(0f, Math.min(1f, fraction
                    + (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD ? step : -step)));
            value.target = fraction;
            if (listener != null) listener.onChanged(value(), true);
            invalidate();
            return true;
        }
        return super.performAccessibilityAction(action, args);
    }
}
