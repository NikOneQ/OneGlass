package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.CornerPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.ParcelFileDescriptor;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.FeatureLaunchers;
import dev.flexy.controlcenter.Glass;

/* loaded from: classes.dex */
final class LaunchTimerPanel extends Panel {
    private static final float BTN_CY = 133.6f;
    private static final float BTN_H = 40.0f;
    private static final float BTN_LEFT = 25.0f;
    private static final float BTN_PAD = 16.5f;
    private static final float BTN_TEXT = 17.0f;
    private static final int DECEL = 2;
    private static final int DRAG = 1;
    private static final float DUR_BASE = 148.3f;
    private static final float DUR_RIGHT = 32.0f;
    private static final float DUR_SIZE = 42.0f;
    private static final int DUR_WEIGHT = 300;
    private static final float FADE = 64.0f;
    private static final float HEIGHT = 178.0f;
    private static final float LABEL_BASE = 51.5f;
    private static final float LABEL_SIZE = 16.0f;
    static final int MAX = 120;
    static final int MIN = 1;
    static final int ORANGE = -28112;
    private static final float PITCH = 9.8f;
    private static final float RADIUS = 44.0f;
    private static final int REST = 0;
    private static final float RULER_INSET = 12.0f;
    private static final int SNAP = 3;
    private static final float TAU = 0.4995f;
    private static final float TICK_BOTTOM = 93.5f;
    private static final float TICK_TOP = 60.0f;
    private static final float TICK_W = 3.2f;
    private static final float TOP = 13.0f;
    private static final float TRI_H = 10.6f;
    private static final float TRI_TOP = 100.4f;
    private static final float TRI_W = 12.2f;
    private static final float WIDTH = 367.0f;
    private static String[] durations;
    private static String[] labels;
    static int lastMinutes = 15;
    private static Typeface sfAskedFor;
    private static volatile Typeface sfLight;
    private static volatile Typeface sfLightFor;
    private final Glass.Spring btnPress;
    private final RectF button;
    private float decelFrom;
    private float decelT;
    private float decelTau;
    private float decelTo;
    private boolean down;
    private float downX;
    private boolean dragging;
    private final TextPaint durPaint;
    private float lastX;
    private int mode;
    private float motion;
    private boolean onButton;
    private float pos;
    private final RectF scratch;
    private final float slop;
    private final Glass.Spring snap;
    private float startPos;
    private final Path tri;
    private final Paint triPaint;
    private int value;
    private VelocityTracker velocity;

    LaunchTimerPanel(CCView cCView) {
        super(REST);
        this.mode = REST;
        this.snap = new Glass.Spring(1.0f, Style.stiffness(0.3f), 0.002f);
        this.btnPress = new Glass.Spring(0.7f, Style.stiffness(0.25f), 0.002f);
        this.button = new RectF();
        this.scratch = new RectF();
        this.tri = new Path();
        this.triPaint = new Paint(1);
        this.durPaint = new TextPaint(1);
        this.continuous = true;
        ensureStrings();
        this.value = Math.max(1, Math.min(MAX, lastMinutes));
        this.pos = this.value;
        this.snap.snap(this.pos);
        int i = 8;
        try {
            i = ViewConfiguration.get(cCView.getContext()).getScaledTouchSlop();
        } catch (Throwable th) {
        }
        this.slop = i;
        this.durPaint.setFontFeatureSettings("'tnum'");
        this.triPaint.setStyle(Paint.Style.FILL);
        RectF rectF = new RectF();
        from(hole(cCView, rectF), Math.min(rectF.width(), rectF.height()) / 2.0f);
    }

    static RectF hole(CCView cCView, RectF rectF) {
        float pt = cCView.pt();
        Rect cutout = cCView.cutout();
        if (cutout != null && !cutout.isEmpty() && cutout.width() < 140.0f * pt) {
            float max = Math.max(pt * 4.0f, Math.min(cutout.width(), cutout.height()));
            float exactCenterX = cutout.exactCenterX();
            float f = cutout.bottom - (max / 2.0f);
            rectF.set(exactCenterX - (max / 2.0f), f - (max / 2.0f), exactCenterX + (max / 2.0f), (max / 2.0f) + f);
        } else {
            float sx = cCView.sx(cCView.screenWPt() / 2.0f);
            float sy = cCView.sy(18.0f);
            rectF.set(sx - (6.0f * pt), sy - (6.0f * pt), sx + (6.0f * pt), (pt * 6.0f) + sy);
        }
        return rectF;
    }

    private static void ensureStrings() {
        if (durations == null) {
            String[] strArr = new String[121];
            for (int i = REST; i <= MAX; i++) {
                int i2 = i / 60;
                int i3 = i % 60;
                strArr[i] = i2 > 0 ? i2 + ":" + (i3 < 10 ? "0" : "") + i3 + ":00" : i3 + ":00";
            }
            String[] strArr2 = new String[25];
            for (int i4 = REST; i4 < strArr2.length; i4++) {
                strArr2[i4] = String.valueOf(i4 * 5);
            }
            labels = strArr2;
            durations = strArr;
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        float pt = cCView.pt();
        float screenWPt = (cCView.screenWPt() - WIDTH) / 2.0f;
        this.to.set(cCView.sx(screenWPt), cCView.sy(TOP), cCView.sx(screenWPt + WIDTH), cCView.sy(191.0f));
        this.toRadius = RADIUS * pt;
        float measureText = cCView.text(BTN_TEXT, 600, -1).measureText(FeatureLaunchers.T.START);
        float f = this.to.left + (BTN_LEFT * pt);
        this.button.set(f, this.to.top + (113.600006f * pt), measureText + f + (33.0f * pt), this.to.top + (153.6f * pt));
        float centerX = this.to.centerX();
        float f2 = this.to.top + (TRI_TOP * pt);
        this.tri.rewind();
        this.tri.moveTo(centerX, f2);
        this.tri.lineTo((6.1f * pt) + centerX, (TRI_H * pt) + f2);
        this.tri.lineTo(centerX - (6.1f * pt), f2 + (TRI_H * pt));
        this.tri.close();
        this.triPaint.setPathEffect(new CornerPathEffect(pt * 1.8f));
    }

    @Override // dev.flexy.controlcenter.Panel
    void draw(Canvas canvas, CCView cCView, float f) {
        float clamp01 = (this.closing ? Style.clamp01(Style.clamp01(this.morph.value) * 3.0f) : 1.0f) * f;
        if (clamp01 > 0.001f) {
            cCView.fillRoundRect(canvas, this.rect, Math.min(this.radius, Math.min(this.rect.width(), this.rect.height()) / 2.0f), Style.alpha(-16777216, clamp01), this.continuous);
            float contentAlpha = contentAlpha() * f;
            if (contentAlpha > 0.001f) {
                int save = canvas.save();
                canvas.clipRect(this.rect);
                drawContent(canvas, cCView, contentAlpha);
                canvas.restoreToCount(save);
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float width = this.rect.width() / Math.max(1.0f, this.to.width());
        int save = canvas.save();
        canvas.translate(this.rect.centerX(), this.rect.top);
        canvas.scale(width, width);
        canvas.translate(-this.to.centerX(), -this.to.top);
        drawRuler(canvas, cCView, f, pt);
        this.triPaint.setColor(Style.alpha(ORANGE, f));
        canvas.drawPath(this.tri, this.triPaint);
        float f2 = 1.0f - (0.04f * this.btnPress.value);
        float width2 = (this.button.width() * f2) / 2.0f;
        float height = (f2 * this.button.height()) / 2.0f;
        this.scratch.set(this.button.centerX() - width2, this.button.centerY() - height, width2 + this.button.centerX(), this.button.centerY() + height);
        cCView.fillRoundRect(canvas, this.scratch, height, Style.alpha(ORANGE, (0.15f + (0.1f * this.btnPress.value)) * f), false);
        cCView.drawTextCentered(canvas, FeatureLaunchers.T.START, this.scratch.centerX(), this.scratch.centerY() + (6.0f * pt), BTN_TEXT, 600, Style.alpha(ORANGE, f));
        Style.text(this.durPaint, DUR_SIZE * pt, DUR_SIZE, DUR_WEIGHT, Style.alpha(ORANGE, f));
        Typeface lightSf = lightSf();
        if (lightSf != null) {
            this.durPaint.setTypeface(lightSf);
        }
        this.durPaint.setTextAlign(Paint.Align.RIGHT);
        canvas.drawText(durations[this.value], this.to.right - (DUR_RIGHT * pt), this.to.top + (DUR_BASE * pt), this.durPaint);
        canvas.restoreToCount(save);
    }

    private static Typeface lightSf() {
        Typeface text = Symbols.text();
        if (text == null) {
            return null;
        }
        if (sfLightFor == text) {
            return sfLight;
        }
        if (sfAskedFor == text) {
            return null;
        }
        sfAskedFor = text;
        makeLight(text);
        return null;
    }

    private static void makeLight(Typeface typeface) {
        try {
            Controls.background().post(LaunchTimerPanel$$Lambda$1.lambdaFactory$(typeface));
        } catch (Throwable th) {
            XLog.e("timer: light SF Pro", th);
        }
    }

    static /* synthetic */ void lambda$makeLight$1(Typeface typeface) {
        Typeface typeface2;
        try {
            ParcelFileDescriptor openFileDescriptor = Controls.context().getContentResolver().openFileDescriptor(SettingsProvider.FONT_URI, "r");
            if (openFileDescriptor == null) {
                typeface2 = null;
            } else {
                try {
                    typeface2 = new Typeface.Builder(openFileDescriptor.getFileDescriptor()).setFontVariationSettings("'wght' 300").build();
                } finally {
                }
            }
            if (openFileDescriptor != null) {
                try {
                    openFileDescriptor.close();
                } catch (Throwable th) {
                    th = th;
                    XLog.e("timer: light SF Pro", th);
                    Controls.handler().post(LaunchTimerPanel$$Lambda$2.lambdaFactory$(typeface2, typeface));
                }
            }
        } catch (Throwable th2) {
            th = th2;
            typeface2 = null;
        }
        Controls.handler().post(LaunchTimerPanel$$Lambda$2.lambdaFactory$(typeface2, typeface));
    }

    static /* synthetic */ void lambda$makeLight$0(Typeface typeface, Typeface typeface2) {
        sfLight = typeface;
        sfLightFor = typeface2;
        ControlCenter.refreshAll();
    }

    private void drawRuler(Canvas canvas, CCView cCView, float f, float f2) {
        float centerX = this.to.centerX();
        float f3 = PITCH * f2;
        float f4 = this.to.left + (RULER_INSET * f2);
        float f5 = this.to.right - (RULER_INSET * f2);
        float f6 = FADE * f2;
        float f7 = (f5 - f4) / 2.0f;
        int max = Math.max(REST, ((int) Math.floor(this.pos - (f7 / f3))) - 1);
        int min = Math.min(MAX, ((int) Math.ceil((f7 / f3) + this.pos)) + 1);
        float f8 = TICK_W * f2;
        float f9 = this.to.top + (TICK_TOP * f2);
        float f10 = this.to.top + (TICK_BOTTOM * f2);
        float f11 = this.to.top + (LABEL_BASE * f2);
        float f12 = 0.14f + (0.41f * this.motion);
        while (true) {
            int i = max;
            if (i <= min) {
                float f13 = centerX + ((i - this.pos) * f3);
                float min2 = Math.min(Style.clamp01((f13 - f4) / f6), Style.clamp01((f5 - f13) / f6));
                if (min2 > 0.01f) {
                    float f14 = min2 * min2 * (3.0f - (min2 * 2.0f));
                    float clamp01 = f * f14 * ((Style.clamp01((2.0f * (this.pos - i)) + 1.0f) * 0.6f) + 0.4f);
                    int i2 = ORANGE;
                    float clamp012 = Style.clamp01(1.0f - Math.abs(i - this.pos));
                    if (clamp012 > 0.0f) {
                        i2 = Style.mix(ORANGE, -1, clamp012 * f12);
                    }
                    float f15 = 1.0f - f14;
                    if (f15 > 0.02f) {
                        float f16 = (1.0f + (1.6f * f15)) * f8;
                        float f17 = 1.5f * f2 * f15;
                        this.scratch.set(f13 - (f16 / 2.0f), f9 - f17, (f16 / 2.0f) + f13, f17 + f10);
                        canvas.drawRoundRect(this.scratch, f16 / 2.0f, f16 / 2.0f, cCView.flat(Style.alpha(i2, 0.45f * clamp01 * f15)));
                    }
                    this.scratch.set(f13 - (f8 / 2.0f), f9, (f8 / 2.0f) + f13, f10);
                    canvas.drawRoundRect(this.scratch, f8 / 2.0f, f8 / 2.0f, cCView.flat(Style.alpha(i2, (1.0f - (f15 * 0.55f)) * clamp01)));
                    if (i % 5 == 0) {
                        cCView.drawTextCentered(canvas, labels[i / 5], f13, f11, LABEL_SIZE, 600, Style.alpha(ORANGE, clamp01));
                    }
                }
                max = i + 1;
            } else {
                return;
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        boolean z = true;
        boolean step = super.step(cCView, f) | this.btnPress.step(f);
        if (this.mode == DECEL) {
            this.decelT += f;
            this.pos = this.decelTo + ((this.decelFrom - this.decelTo) * ((float) Math.exp((-this.decelT) / this.decelTau)));
            if (Math.abs(this.pos - this.decelTo) < 0.004f) {
                this.pos = this.decelTo;
                this.mode = REST;
            }
            step = true;
        } else if (this.mode == SNAP) {
            boolean step2 = this.snap.step(f);
            this.pos = this.snap.value;
            if (!step2) {
                this.pos = this.snap.target;
                this.mode = REST;
            }
            step = true;
        }
        float f2 = this.mode == 0 ? 0.0f : 1.0f;
        if (this.motion != f2) {
            this.motion = f2 > this.motion ? Math.min(f2, this.motion + (f / 0.1f)) : Math.max(f2, this.motion - (f / 0.35f));
        } else {
            z = step;
        }
        tick(cCView);
        return z;
    }

    private void tick(CCView cCView) {
        int max = Math.max(1, Math.min(MAX, Math.round(this.pos)));
        if (max != this.value) {
            this.value = max;
            if (!this.closing) {
                cCView.haptic(4);
            }
        }
    }

    private static float band(float f) {
        return f < 1.0f ? 1.0f + Glass.rubberBand(f - 1.0f, 4.0f) : f > 120.0f ? 120.0f + Glass.rubberBand(f - 120.0f, 4.0f) : f;
    }

    private void snapTo(float f, float f2) {
        this.snap.snap(this.pos);
        this.snap.velocity = Math.max(-20.0f, Math.min(20.0f, f2));
        this.snap.animateTo(f, 0.3f, 1.0f);
        this.mode = SNAP;
    }

    private void release(CCView cCView) {
        float f;
        if (this.velocity != null) {
            this.velocity.computeCurrentVelocity(1000);
            f = (-this.velocity.getXVelocity()) / (PITCH * cCView.pt());
        } else {
            f = REST;
        }
        float max = Math.max(1, Math.min(MAX, Math.round(this.pos)));
        if (this.pos >= 1.0f && this.pos <= 120.0f && Math.abs(f) > 3.0f) {
            float max2 = Math.max(1, Math.min(MAX, Math.round(this.pos + (TAU * f))));
            float f2 = (max2 - this.pos) / f;
            if (f2 > 0.06f && f2 < 1.5f) {
                this.decelFrom = this.pos;
                this.decelTo = max2;
                this.decelTau = f2;
                this.decelT = 0.0f;
                this.mode = DECEL;
                return;
            }
        }
        snapTo(max, f);
    }

    private boolean inButton(float f, float f2, float f3) {
        float f4 = 6.0f * f3;
        return f >= this.button.left - f4 && f <= this.button.right + f4 && f2 >= this.button.top - f4 && f2 <= f4 + this.button.bottom;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        float pt = cCView.pt();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 6) {
            this.downX += f - this.lastX;
        }
        this.lastX = f;
        switch (actionMasked) {
            case REST /* 0 */:
                this.down = true;
                this.dragging = false;
                this.downX = f;
                this.onButton = inButton(f, f2, pt);
                if (this.onButton) {
                    this.btnPress.animateTo(1.0f, 0.2f, 0.8f);
                }
                if (this.mode != 0) {
                    this.mode = REST;
                }
                this.startPos = this.pos;
                recycle();
                this.velocity = VelocityTracker.obtain();
                this.velocity.addMovement(motionEvent);
                cCView.invalidate();
                break;
            case 1:
                if (this.down) {
                    if (this.velocity != null) {
                        this.velocity.addMovement(motionEvent);
                    }
                    if (this.onButton && inButton(f, f2, pt)) {
                        start(cCView);
                    } else if (this.dragging) {
                        release(cCView);
                    } else if (this.pos != Math.round(this.pos) || this.pos < 1.0f || this.pos > 120.0f) {
                        snapTo(Math.max(1, Math.min(MAX, Math.round(this.pos))), 0.0f);
                    }
                    endTouch(cCView);
                    break;
                }
                break;
            case DECEL /* 2 */:
                if (this.down) {
                    if (this.velocity != null) {
                        this.velocity.addMovement(motionEvent);
                    }
                    if (this.onButton) {
                        if (!inButton(f, f2, pt)) {
                            this.onButton = false;
                            this.btnPress.animateTo(0.0f, 0.35f, 0.6f);
                            cCView.invalidate();
                            break;
                        }
                    } else {
                        if (!this.dragging && Math.abs(f - this.downX) > this.slop) {
                            this.dragging = true;
                            this.downX = f;
                            this.startPos = this.pos;
                        }
                        if (this.dragging) {
                            this.pos = band(this.startPos - ((f - this.downX) / (pt * PITCH)));
                            this.mode = 1;
                            tick(cCView);
                            cCView.invalidate();
                            break;
                        }
                    }
                }
                break;
            case SNAP /* 3 */:
                if (this.dragging || this.mode == 1 || this.pos != Math.round(this.pos)) {
                    snapTo(Math.max(1, Math.min(MAX, Math.round(this.pos))), 0.0f);
                }
                endTouch(cCView);
                break;
        }
    }

    private void endTouch(CCView cCView) {
        this.down = false;
        this.dragging = false;
        this.onButton = false;
        this.btnPress.animateTo(0.0f, 0.35f, 0.6f);
        recycle();
        cCView.invalidate();
    }

    private void recycle() {
        if (this.velocity != null) {
            this.velocity.recycle();
            this.velocity = null;
        }
    }

    private void start(CCView cCView) {
        lastMinutes = this.value;
        close(cCView);
        try {
            LaunchActions.startTimer(this.value);
        } catch (Throwable th) {
            XLog.e("timer start", th);
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean keepsOnRotation() {
        return false;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onClosed(CCView cCView) {
        lastMinutes = this.value;
        recycle();
    }
}
