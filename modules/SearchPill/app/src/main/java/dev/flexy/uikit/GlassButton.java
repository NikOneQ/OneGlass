package dev.flexy.uikit;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import dev.flexy.uikit.GlassPaint;
import dev.flexy.uikit.Ui;

public final class GlassButton extends View {
    public static final int GLYPH_BACK = 1;
    public static final int GLYPH_NONE = 0;
    public static final int GLYPH_PHOTO = 2;
    private static final float MARGIN = 4.0f;
    private GlassPaint.Backdrop backdrop;
    private final boolean circle;
    private final Ui.Clock clock;
    private boolean down;
    private float downX;
    private float downY;
    private float fingerX;
    private float fingerY;
    private final GlassPaint glass;
    private final int glyph;
    private final String label;
    private final Ui.Spring offX;
    private final Ui.Spring offY;
    private final Path path;
    private final Ui.Spring press;
    private final RectF shape;
    private final Paint stroke;
    private int surface;
    private final Paint text;
    private int textColor;
    private final Ui ui;

    public GlassButton(Ui ui, String str, int i, boolean z) {
        super(ui.context);
        this.text = new Paint(1);
        this.stroke = new Paint(1);
        this.press = new Ui.Spring(0.5f, 300.0f, 0.001f);
        this.offX = new Ui.Spring(0.5f, 300.0f, 0.5f);
        this.offY = new Ui.Spring(0.5f, 300.0f, 0.5f);
        this.clock = new Ui.Clock();
        this.shape = new RectF();
        this.path = new Path();
        this.ui = ui;
        this.label = str;
        this.glyph = i;
        this.circle = z;
        this.glass = new GlassPaint(ui.density);
        this.press.snap(0.0f);
        this.offX.snap(0.0f);
        this.offY.snap(0.0f);
        this.surface = ui.night ? -1724895180 : -1711276033;
        this.textColor = ui.label;
        this.text.setTextSize(ui.sp(17.0f));
        this.text.setTypeface(ui.medium);
        this.text.setTextAlign(Paint.Align.CENTER);
        this.stroke.setStyle(Paint.Style.STROKE);
        this.stroke.setStrokeCap(Paint.Cap.ROUND);
        this.stroke.setStrokeJoin(Paint.Join.ROUND);
        setClickable(true);
        setFocusable(true);
        if (str != null) {
            setContentDescription(str);
        }
    }

    public void setColors(int surface, int textColor) {
        this.surface = surface;
        this.textColor = textColor;
        invalidate();
    }

    public void setBackdrop(GlassPaint.Backdrop b) {
        backdrop = b;
        invalidate();
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int round;
        float f = 0.0f;
        int px = this.ui.px((this.circle ? 44.0f : 48.0f) + 8.0f);
        if (this.circle) {
            round = px;
        } else if (View.MeasureSpec.getMode(i) == 1073741824) {
            round = View.MeasureSpec.getSize(i);
        } else {
            float measureText = this.label != null ? this.text.measureText(this.label) : 0.0f;
            if (this.glyph != 0) {
                f = this.ui.dp(this.label != null ? 28.0f : 20.0f);
            }
            round = Math.round(measureText + f + this.ui.dp(40.0f));
            if (View.MeasureSpec.getMode(i) == Integer.MIN_VALUE) {
                round = Math.min(round, View.MeasureSpec.getSize(i));
            }
        }
        setMeasuredDimension(round, px);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z = false;
        if (!isEnabled()) {
            return false;
        }
        switch (motionEvent.getActionMasked()) {
            case GLYPH_NONE /* 0 */:
                this.down = true;
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                this.fingerX = this.downX;
                this.fingerY = this.downY;
                this.press.target = 1.0f;
                this.clock.reset();
                invalidate();
                return true;
            case 1:
            case Rows.GLYPH_SLIDERS /* 3 */:
                if (!this.down) {
                    return false;
                }
                this.down = false;
                this.press.target = 0.0f;
                this.offX.target = 0.0f;
                this.offY.target = 0.0f;
                if (motionEvent.getX() >= (-this.ui.dp(16.0f)) && motionEvent.getX() <= getWidth() + this.ui.dp(16.0f) && motionEvent.getY() >= (-this.ui.dp(16.0f)) && motionEvent.getY() <= getHeight() + this.ui.dp(16.0f)) {
                    z = true;
                }
                invalidate();
                if (motionEvent.getActionMasked() != 1 || !z) {
                    return true;
                }
                performClick();
                return true;
            case 2:
                if (!this.down) {
                    return false;
                }
                this.fingerX = motionEvent.getX();
                this.fingerY = motionEvent.getY();
                this.offX.snap(this.fingerX - this.downX);
                this.offY.snap(this.fingerY - this.downY);
                invalidate();
                return true;
            default:
                return true;
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas c) {
        float dt = clock.tick();
        boolean moving = press.step(dt) | offX.step(dt) | offY.step(dt) | down;
        float m = ui.dp(MARGIN);
        float w = getWidth() - 2f * m;
        float h = getHeight() - 2f * m;
        float p = Math.max(0f, press.value);
        // InteractiveHighlight's layer: 4 dp larger, leaning towards the drag (tanh).
        float maxOffset = Math.min(w, h);
        float ox = maxOffset * (float) Math.tanh(0.05f * offX.value / maxOffset);
        float oy = maxOffset * (float) Math.tanh(0.05f * offY.value / maxOffset);
        float scale = 1f + ui.dp(4f) / h * p;
        float cx = getWidth() / 2f + ox;
        float cy = getHeight() / 2f + oy;
        shape.set(cx - w / 2f * scale, cy - h / 2f * scale, cx + w / 2f * scale,
                cy + h / 2f * scale);
        glass.surface = surface;
        glass.blur = ui.dp(2f);
        glass.saturation = 1.5f;
        glass.lensHeight = ui.dp(12f);
        glass.lensAmount = ui.dp(24f);
        glass.dispersion = false;
        glass.rimAlpha = 1f;
        glass.innerRadius = 0f;
        glass.innerOffset = 0f;
        glass.innerAlpha = 0f;
        glass.shadowRadius = ui.dp(8f);
        glass.shadowOffset = ui.dp(2f);
        glass.shadowAlpha = ui.night ? 0.25f : 0.08f;
        glass.pressX = fingerX;
        glass.pressY = fingerY;
        glass.pressAlpha = Math.min(1f, p);
        glass.draw(c, shape, shape.height() / 2f, backdrop);
        drawContent(c, cx, cy);
        if (moving) postInvalidateOnAnimation();
        else clock.reset();
    }

    private void drawContent(Canvas canvas, float f, float f2) {
        float dp;
        int alpha = Ui.alpha(this.textColor, isEnabled() ? 1.0f : 0.35f);
        if (this.glyph == 0) {
            dp = 0.0f;
        } else {
            dp = this.ui.dp(this.label != null ? 28.0f : 20.0f);
        }
        float measureText = this.label != null ? this.text.measureText(this.label) : 0.0f;
        float f3 = f - ((dp + measureText) / 2.0f);
        if (this.glyph != 0) {
            if (this.label != null) {
                f = f3 + this.ui.dp(10.0f);
            }
            drawGlyph(canvas, f, f2, alpha);
        }
        if (this.label != null) {
            this.text.setColor(alpha);
            Paint.FontMetrics fontMetrics = this.text.getFontMetrics();
            canvas.drawText(this.label, dp + f3 + (measureText / 2.0f), f2 - ((fontMetrics.ascent + fontMetrics.descent) / 2.0f), this.text);
        }
    }

    private void drawGlyph(Canvas canvas, float f, float f2, int i) {
        this.stroke.setColor(i);
        this.path.reset();
        if (this.glyph == 1) {
            this.stroke.setStrokeWidth(this.ui.dp(2.6f));
            float dp = getLayoutDirection() == 1 ? -this.ui.dp(8.5f) : this.ui.dp(8.5f);
            float abs = Math.abs(dp);
            this.path.moveTo((dp * 0.35f) + f, f2 - abs);
            this.path.lineTo(f - (0.65f * dp), f2);
            this.path.lineTo((dp * 0.35f) + f, abs + f2);
            canvas.drawPath(this.path, this.stroke);
            return;
        }
        if (this.glyph == 2) {
            this.stroke.setStrokeWidth(this.ui.dp(1.8f));
            float dp2 = this.ui.dp(9.0f);
            canvas.drawRoundRect(f - dp2, f2 - (dp2 * 0.78f), f + dp2, f2 + (dp2 * 0.78f), this.ui.dp(3.0f), this.ui.dp(3.0f), this.stroke);
            this.path.moveTo(f - dp2, (dp2 * 0.45f) + f2);
            this.path.lineTo(f - (0.3f * dp2), f2 - (0.15f * dp2));
            this.path.lineTo((0.25f * dp2) + f, (dp2 * 0.35f) + f2);
            this.path.lineTo((0.55f * dp2) + f, (0.1f * dp2) + f2);
            this.path.lineTo(f + dp2, (dp2 * 0.45f) + f2);
            canvas.drawPath(this.path, this.stroke);
            canvas.drawCircle((dp2 * 0.45f) + f, f2 - (dp2 * 0.35f), this.ui.dp(1.5f), this.stroke);
        }
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        info.setClassName("android.widget.Button");
    }
}
