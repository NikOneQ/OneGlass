package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;
import dev.flexy.controlcenter.GlassPaint;
import dev.flexy.controlcenter.Ui;

/* loaded from: classes.dex */
final class GlassSegmented extends View {
    private static final float H = 32.0f;
    private static final float INSET = 2.0f;
    private static final float PRESSED = 1.3f;
    private final GlassPaint.Backdrop backdrop;
    private final RectF bar;
    private final Ui.Clock clock;
    private boolean down;
    private float downX;
    private boolean dragging;
    private float fraction;
    private final GlassPaint glass;
    private final String[] labels;
    private float lastValue;
    private float lastX;
    private Listener listener;
    private boolean onThumb;
    private final Paint paint;
    private final Ui.Spring press;
    private boolean releasePending;
    private final Ui.Spring scaleX;
    private final Ui.Spring scaleY;
    private int selected;
    private final int slop;
    private final Paint text;
    private final RectF thumb;
    private final Ui ui;
    private final Ui.Spring value;
    private final Ui.Spring velocity;

    interface Listener {
        void onSelected(int i);
    }

    GlassSegmented(Ui ui, String[] strArr, int i) {
        super(ui.context);
        this.paint = new Paint(1);
        this.text = new Paint(1);
        this.value = new Ui.Spring(1.0f, 1000.0f, 0.001f);
        this.press = new Ui.Spring(1.0f, 1000.0f, 0.001f);
        this.scaleX = new Ui.Spring(0.6f, 250.0f, 0.001f);
        this.scaleY = new Ui.Spring(0.7f, 250.0f, 0.001f);
        this.velocity = new Ui.Spring(0.5f, 300.0f, 0.01f);
        this.clock = new Ui.Clock();
        this.bar = new RectF();
        this.thumb = new RectF();
        this.backdrop = GlassSegmented$$Lambda$1.lambdaFactory$(this);
        this.ui = ui;
        this.labels = strArr;
        this.glass = new GlassPaint(ui.density);
        this.slop = ViewConfiguration.get(ui.context).getScaledTouchSlop();
        this.selected = Math.max(0, Math.min(strArr.length - 1, i));
        this.fraction = this.selected;
        this.value.snap(this.fraction);
        this.lastValue = this.fraction;
        this.press.snap(0.0f);
        this.scaleX.snap(1.0f);
        this.scaleY.snap(1.0f);
        this.velocity.snap(0.0f);
        this.text.setTextAlign(Paint.Align.CENTER);
        this.text.setTextSize(ui.sp(13.0f));
        setFocusable(true);
    }

    void setListener(Listener listener) {
        this.listener = listener;
    }

    void setSelected(int i) {
        int max = Math.max(0, Math.min(this.labels.length - 1, i));
        if (max != this.selected && !this.down) {
            this.selected = max;
            this.fraction = max;
            this.value.target = max;
            invalidate();
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(View.MeasureSpec.getSize(i), this.ui.px(44.0f));
    }

    private float segment() {
        return (this.bar.width() - (this.ui.dp(INSET) * INSET)) / this.labels.length;
    }

    private void layoutBar() {
        float height = getHeight() / INSET;
        this.bar.set(getPaddingLeft(), height - this.ui.dp(16.0f), getWidth() - getPaddingRight(), height + this.ui.dp(16.0f));
    }

    private int indexAt(float f) {
        return Math.max(0, Math.min(this.labels.length - 1, (int) (((f - this.bar.left) - this.ui.dp(INSET)) / segment())));
    }

    private void pressIn() {
        this.press.target = 1.0f;
        this.scaleX.target = PRESSED;
        this.scaleY.target = PRESSED;
    }

    private void choose(int i) {
        this.fraction = i;
        this.value.target = i;
        this.releasePending = true;
        if (i != this.selected) {
            this.selected = i;
            if (this.listener != null) {
                this.listener.onSelected(i);
            }
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!isEnabled()) {
            return false;
        }
        float x = motionEvent.getX();
        switch (motionEvent.getActionMasked()) {
            case 0:
                layoutBar();
                this.down = true;
                this.dragging = false;
                this.downX = x;
                this.lastX = x;
                this.onThumb = indexAt(x) == this.selected;
                this.releasePending = false;
                if (this.onThumb) {
                    pressIn();
                }
                this.clock.reset();
                invalidate();
                return true;
            case 1:
                if (!this.down) {
                    return false;
                }
                this.down = false;
                if (this.dragging) {
                    choose(Math.round(this.fraction));
                } else {
                    pressIn();
                    choose(indexAt(x));
                    playSoundEffect(0);
                }
                this.dragging = false;
                invalidate();
                return true;
            case 2:
                if (!this.down) {
                    return false;
                }
                if (!this.dragging && this.onThumb && Math.abs(x - this.downX) > this.slop) {
                    this.dragging = true;
                    this.lastX = this.downX + (Math.signum(x - this.downX) * this.slop);
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                if (!this.dragging) {
                    return true;
                }
                this.fraction = Math.max(0.0f, Math.min(this.labels.length - 1.0f, this.fraction + ((x - this.lastX) / segment())));
                this.lastX = x;
                this.value.target = this.fraction;
                invalidate();
                return true;
            case 3:
                if (!this.down) {
                    return false;
                }
                this.down = false;
                this.dragging = false;
                choose(this.selected);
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
        this.velocity.target = step ? f / this.labels.length : 0.0f;
        if (this.releasePending && !this.down && Math.abs(this.value.value - this.value.target) < 0.05f) {
            this.releasePending = false;
            this.press.target = 0.0f;
            this.scaleX.target = 1.0f;
            this.scaleY.target = 1.0f;
        }
        return (((this.press.step(tick) | step) | this.scaleX.step(tick)) | this.scaleY.step(tick)) || this.velocity.step(tick) || this.releasePending || this.down;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawBase(Canvas canvas, boolean z) {
        if (z) {
            this.paint.setColor(this.ui.card);
            canvas.drawRect(this.bar.left - this.ui.dp(30.0f), this.bar.top - this.ui.dp(30.0f), this.ui.dp(30.0f) + this.bar.right, this.ui.dp(30.0f) + this.bar.bottom, this.paint);
        }
        float height = this.bar.height() / INSET;
        this.paint.setColor(this.ui.segmentTrack);
        canvas.drawRoundRect(this.bar, height, height, this.paint);
        if (z) {
            drawLabels(canvas, 1.0f);
        }
    }

    private void drawLabels(Canvas canvas, float f) {
        if (f > 0.01f) {
            float segment = segment();
            Paint.FontMetrics fontMetrics = this.text.getFontMetrics();
            float centerY = this.bar.centerY() - ((fontMetrics.descent + fontMetrics.ascent) / INSET);
            for (int i = 0; i < this.labels.length; i++) {
                this.text.setTypeface(1.0f - Math.min(1.0f, Math.abs(this.value.value - ((float) i))) > 0.5f ? this.ui.semibold : this.ui.medium);
                this.text.setColor(Ui.alpha(this.ui.label, f));
                String str = this.labels[i];
                float dp = segment - this.ui.dp(8.0f);
                float measureText = this.text.measureText(str);
                float f2 = measureText > dp ? dp / measureText : 1.0f;
                float dp2 = this.bar.left + this.ui.dp(INSET) + ((i + 0.5f) * segment);
                canvas.save();
                canvas.scale(f2, 1.0f, dp2, centerY);
                canvas.drawText(str, dp2, centerY, this.text);
                canvas.restore();
            }
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        boolean step = step();
        layoutBar();
        drawBase(canvas, false);
        drawLabels(canvas, 1.0f);
        float segment = segment();
        float f = this.velocity.value;
        float max = this.scaleX.value / (1.0f - Math.max(-0.2f, Math.min(0.2f, 0.75f * f)));
        float max2 = (1.0f - Math.max(-0.2f, Math.min(0.2f, f * 0.25f))) * this.scaleY.value;
        float dp = this.bar.left + this.ui.dp(INSET) + ((this.value.value + 0.5f) * segment);
        float centerY = this.bar.centerY();
        float f2 = (segment / INSET) * max;
        float height = max2 * ((this.bar.height() / INSET) - this.ui.dp(INSET));
        this.thumb.set(dp - f2, centerY - height, f2 + dp, height + centerY);
        float max3 = Math.max(0.0f, Math.min(1.0f, this.press.value));
        this.glass.surface = Ui.alpha(this.ui.segmentThumb, 1.0f - max3);
        this.glass.blur = 0.0f;
        this.glass.lensHeight = this.ui.dp(8.0f) * max3;
        this.glass.lensAmount = this.ui.dp(12.0f) * max3;
        this.glass.dispersion = true;
        this.glass.rimAlpha = max3;
        this.glass.innerRadius = this.ui.dp(6.0f) * max3;
        this.glass.innerOffset = this.ui.dp(6.0f) * max3;
        this.glass.innerAlpha = 0.15f * max3;
        this.glass.shadowRadius = this.ui.dp(4.0f);
        this.glass.shadowOffset = this.ui.dp(1.0f);
        this.glass.shadowAlpha = this.ui.night ? 0.2f : 0.1f;
        this.glass.pressAlpha = 0.0f;
        this.glass.draw(canvas, this.thumb, this.thumb.height() / INSET, max3 > 0.001f ? this.backdrop : null);
        drawLabels(canvas, 1.0f - max3);
        if (!step) {
            this.clock.reset();
        } else {
            postInvalidateOnAnimation();
        }
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("android.widget.RadioGroup");
        accessibilityNodeInfo.setText(this.labels[this.selected]);
        accessibilityNodeInfo.setClickable(true);
    }
}
