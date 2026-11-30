package dev.flexy.uikit;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;
import dev.flexy.uikit.GlassPaint;
import dev.flexy.uikit.Ui;

public final class GlassToggle extends View {
    private static final float H = 28.0f;
    private static final float PAD = 2.0f;
    private static final float PRESSED = 1.5f;
    private static final float THUMB_H = 24.0f;
    private static final float THUMB_W = 40.0f;
    private static final float TRAVEL = 20.0f;
    private static final float W = 64.0f;
    private final GlassPaint.Backdrop backdrop;
    private final Ui.Clock clock;
    private boolean down;
    private float downX;
    private boolean dragged;
    private float fraction;
    private final GlassPaint glass;
    private float lastValue;
    private float lastX;
    private Listener listener;
    private boolean on;
    private final Paint paint;
    private final Ui.Spring press;
    private boolean releasePending;
    private final Ui.Spring scaleX;
    private final Ui.Spring scaleY;
    private final int slop;
    private final RectF thumb;
    private final RectF track;
    private final Ui ui;
    private final Ui.Spring value;
    private final Ui.Spring velocity;

    public interface Listener {
        void onChanged(boolean z);
    }

    public GlassToggle(Ui ui, boolean z) {
        super(ui.context);
        this.paint = new Paint(1);
        this.value = new Ui.Spring(1.0f, 1000.0f, 0.001f);
        this.press = new Ui.Spring(1.0f, 1000.0f, 0.001f);
        this.scaleX = new Ui.Spring(0.6f, 250.0f, 0.001f);
        this.scaleY = new Ui.Spring(0.7f, 250.0f, 0.001f);
        this.velocity = new Ui.Spring(0.5f, 300.0f, 0.01f);
        this.clock = new Ui.Clock();
        this.track = new RectF();
        this.thumb = new RectF();
        this.backdrop = GlassToggle$$Lambda$1.lambdaFactory$(this);
        this.ui = ui;
        this.glass = new GlassPaint(ui.density);
        this.slop = ViewConfiguration.get(ui.context).getScaledTouchSlop();
        this.on = z;
        this.fraction = z ? 1.0f : 0.0f;
        this.value.snap(this.fraction);
        this.lastValue = this.fraction;
        this.press.snap(0.0f);
        this.scaleX.snap(1.0f);
        this.scaleY.snap(1.0f);
        this.velocity.snap(0.0f);
        setFocusable(true);
        setClickable(true);
    }

    public void setListener(Listener l) {
        listener = l;
    }

    public boolean isOn() {
        return on;
    }

    public void setOn(boolean v) {
        if (v == on) return;
        on = v;
        fraction = v ? 1f : 0f;
        value.target = fraction;
        invalidate();
    }

    @Override // android.view.View
    protected void onMeasure(int wSpec, int hSpec) {
        setMeasuredDimension(ui.px(W + 24f), ui.px(44f));
    }

    @Override // android.view.View
    public boolean performClick() {
        super.performClick();
        flip();
        return true;
    }

    private void flip() {
        on = !on;
        fraction = on ? 1f : 0f;
        value.target = fraction;
        pressIn();
        releasePending = true;
        invalidate();
        if (listener != null) listener.onChanged(on);
    }

    private void pressIn() {
        press.target = 1f;
        scaleX.target = PRESSED;
        scaleY.target = PRESSED;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!isEnabled()) {
            return false;
        }
        float x = motionEvent.getX();
        switch (motionEvent.getActionMasked()) {
            case GlassButton.GLYPH_NONE /* 0 */:
                this.down = true;
                this.dragged = false;
                this.downX = x;
                this.lastX = x;
                this.releasePending = false;
                pressIn();
                this.clock.reset();
                invalidate();
                return true;
            case 1:
                if (!this.down) {
                    return false;
                }
                this.down = false;
                if (this.dragged) {
                    boolean z = this.fraction >= 0.5f;
                    this.fraction = z ? 1.0f : 0.0f;
                    this.value.target = this.fraction;
                    this.releasePending = true;
                    if (z != this.on) {
                        this.on = z;
                        if (this.listener != null) {
                            this.listener.onChanged(this.on);
                        }
                    }
                    invalidate();
                } else {
                    performClick();
                }
                return true;
            case 2:
                if (!this.down) {
                    return false;
                }
                if (!this.dragged && Math.abs(x - this.downX) > this.slop) {
                    this.dragged = true;
                    this.lastX = this.downX + (Math.signum(x - this.downX) * this.slop);
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                if (this.dragged) {
                    float max = (x - this.lastX) / Math.max(1.0f, this.ui.dp(TRAVEL));
                    this.lastX = x;
                    this.fraction = Math.max(0.0f, Math.min(1.0f, max + this.fraction));
                    this.value.target = this.fraction;
                    invalidate();
                }
                return true;
            case Rows.GLYPH_SLIDERS /* 3 */:
                if (!this.down) {
                    return false;
                }
                this.down = false;
                this.dragged = false;
                this.fraction = this.on ? 1.0f : 0.0f;
                this.value.target = this.fraction;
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
        if (releasePending && !down && Math.abs(value.value - value.target) < 0.025f) {
            releasePending = false;
            press.target = 0f;
            scaleX.target = 1f;
            scaleY.target = 1f;
        }
        m |= press.step(dt);
        m |= scaleX.step(dt);
        m |= scaleY.step(dt);
        m |= velocity.step(dt);
        return m || releasePending || down;
    }

    public void drawTrack(Canvas canvas) {
        this.paint.setColor(this.ui.card);
        canvas.drawRect(this.track.left - this.ui.dp(TRAVEL), this.track.top - this.ui.dp(TRAVEL), this.ui.dp(TRAVEL) + this.track.right, this.ui.dp(TRAVEL) + this.track.bottom, this.paint);
        this.paint.setColor(Ui.mix(this.ui.toggleTrack, this.ui.green, Math.max(0.0f, Math.min(1.0f, this.value.value))));
        float height = this.track.height() / PAD;
        canvas.drawRoundRect(this.track, height, height, this.paint);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        boolean step = step();
        float width = getWidth() - this.ui.dp(PAD);
        float height = getHeight() / PAD;
        this.track.set(width - this.ui.dp(W), height - this.ui.dp(14.0f), width, this.ui.dp(14.0f) + height);
        if (!isEnabled()) {
            canvas.saveLayerAlpha(null, 100);
        }
        this.paint.setColor(Ui.mix(this.ui.toggleTrack, this.ui.green, Math.max(0.0f, Math.min(1.0f, this.value.value))));
        float height2 = this.track.height() / PAD;
        canvas.drawRoundRect(this.track, height2, height2, this.paint);
        float f = this.velocity.value / 50.0f;
        float max = this.scaleX.value / (1.0f - Math.max(-0.2f, Math.min(0.2f, 0.75f * f)));
        float max2 = (1.0f - Math.max(-0.2f, Math.min(0.2f, f * 0.25f))) * this.scaleY.value;
        float dp = this.track.left + this.ui.dp(22.0f + (TRAVEL * this.value.value));
        float dp2 = max * this.ui.dp(TRAVEL);
        float dp3 = max2 * this.ui.dp(12.0f);
        this.thumb.set(dp - dp2, height - dp3, dp2 + dp, dp3 + height);
        float max3 = Math.max(0.0f, Math.min(1.0f, this.press.value));
        this.glass.surface = Ui.alpha(-1, 1.0f - max3);
        this.glass.lensHeight = this.ui.dp(5.0f) * max3;
        this.glass.lensAmount = this.ui.dp(10.0f) * max3;
        this.glass.dispersion = true;
        this.glass.blur = 0.0f;
        this.glass.rimAlpha = max3;
        this.glass.innerRadius = this.ui.dp(4.0f) * max3;
        this.glass.innerOffset = this.ui.dp(4.0f) * max3;
        this.glass.innerAlpha = 0.15f * max3;
        this.glass.shadowRadius = this.ui.dp(4.0f);
        this.glass.shadowOffset = this.ui.dp(1.0f);
        this.glass.shadowAlpha = 0.12f;
        this.glass.pressAlpha = 0.0f;
        this.glass.draw(canvas, this.thumb, this.thumb.height() / PAD, max3 > 0.001f ? this.backdrop : null);
        if (!isEnabled()) {
            canvas.restore();
        }
        if (!step) {
            this.clock.reset();
        } else {
            postInvalidateOnAnimation();
        }
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        info.setClassName("android.widget.Switch");
        info.setCheckable(true);
        info.setChecked(on);
    }
}
