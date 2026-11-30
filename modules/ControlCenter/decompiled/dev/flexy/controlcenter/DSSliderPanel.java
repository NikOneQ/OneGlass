package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Glass;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
abstract class DSSliderPanel extends Panel {
    static final float BUTTON = 60.0f;
    static final float CAPTION = 13.0f;
    static final float CAPTION_BASE = 20.0f;
    static final float CAPTION_LINE = 16.0f;
    static final float GAP = 34.0f;
    static final float GLYPH_BOX = 29.0f;
    static final float LAND_EDGE = 24.0f;
    static final float LAND_GAP = 32.0f;
    static final float LAND_NAV_CLEAR = 8.0f;
    static final float LAND_ROW_DY = 28.0f;
    static final int ON_TINT = 1;
    static final int ON_WHITE = 0;
    static final float PITCH = 93.0f;
    static final float SMALL_W = 68.43f;
    static final float TOP_FROM_MIDDLE = 250.0f;
    static final float TRACK_H = 380.0f;
    static final float TRACK_W = 140.0f;
    private final RectF area;
    private final Glass.Spring band;
    final List<Button> buttons;
    private final Path clip;
    private Button down;
    private float downX;
    private float downY;
    float dragValue;
    boolean dragging;
    private boolean gesture;
    private int lastEnd;
    private float lastTX;
    private float lastTY;
    private boolean moved;
    private boolean onTrack;
    private boolean pastTop;
    float pt;
    private float slop;
    float srcDX;
    float srcDY;
    float srcScale;
    private float startV;
    private float startY;
    final RectF track;
    float trackRadius;
    private final float[] xf;

    interface Action {
        void run(CCView cCView, Button button);
    }

    abstract void drawTrack(Canvas canvas, CCView cCView, RectF rectF, float f, float f2);

    abstract void onValue(CCView cCView, float f, boolean z);

    abstract float value();

    static final class Button {
        final Action action;
        final Fn.Str glyph;
        String line1;
        String line2;
        final Fn.Bool on;
        final int onGlyph;
        final Glass.Look onLook;
        final int onStyle;
        final boolean optimistic;
        boolean pending;
        long pendingUntil;
        boolean shownOn;
        final Fn.Str state;
        final String title;
        final RectF circle = new RectF();
        final RectF hit = new RectF();
        final RectF shape = new RectF();
        final RectF scaled = new RectF();
        final Glass.Press press = new Glass.Press();
        final Glass.Look look = new Glass.Look();
        float t = -1.0f;

        Button(String str, Fn.Str str2, Fn.Str str3, Fn.Bool bool, int i, int i2, Action action, boolean z) {
            this.title = str;
            this.glyph = str2;
            this.state = str3;
            this.on = bool;
            this.onStyle = i;
            this.onGlyph = i == DSSliderPanel.ON_TINT ? -1 : i2;
            this.onLook = i == DSSliderPanel.ON_TINT ? Glass.Look.selectedColor(i2) : CCView.LOOK_SELECTED;
            this.action = action;
            this.optimistic = z;
            this.line1 = str;
        }

        boolean resolve(long j) {
            boolean z = false;
            try {
                if (this.on != null) {
                    if (this.on.get()) {
                        z = true;
                    }
                }
            } catch (Throwable th) {
            }
            if (this.pendingUntil != 0) {
                if (z != this.pending && j <= this.pendingUntil) {
                    return this.pending;
                }
                this.pendingUntil = 0L;
                return z;
            }
            return z;
        }
    }

    DSSliderPanel() {
        super(ON_TINT);
        this.buttons = new ArrayList();
        this.track = new RectF();
        this.band = new Glass.Spring(0.65f, Style.stiffness(0.3f), 5.0E-4f);
        this.pastTop = true;
        this.dragValue = -1.0f;
        this.lastEnd = -1;
        this.slop = LAND_EDGE;
        this.pt = 2.748f;
        this.srcScale = 1.0f;
        this.clip = new Path();
        this.xf = new float[4];
        this.area = new RectF();
        this.look = CCView.LOOK_MODULE;
        this.continuous = false;
    }

    void onTrackTap(CCView cCView, float f, float f2) {
    }

    boolean trackEnabled(CCView cCView) {
        return true;
    }

    boolean endTicks() {
        return true;
    }

    Glass.Look trackLook() {
        return CCView.LOOK_MODULE;
    }

    boolean stepContent(CCView cCView, float f) {
        return false;
    }

    Button button(String str, Fn.Str str2, Fn.Str str3, Fn.Bool bool, int i, int i2, Action action, boolean z) {
        Button button = new Button(str, str2, str3, bool, i, i2, action, z);
        this.buttons.add(button);
        return button;
    }

    float shown() {
        return this.dragValue >= 0.0f ? this.dragValue : Style.clamp01(value());
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        float min;
        float f;
        float f2;
        float f3;
        float f4;
        this.pt = cCView.pt();
        try {
            this.slop = ViewConfiguration.get(cCView.getContext()).getScaledTouchSlop();
        } catch (Throwable th) {
            this.slop = LAND_NAV_CLEAR * this.pt;
        }
        float screenWidth = cCView.screenWidth() / this.pt;
        float screenHeight = cCView.screenHeight() / this.pt;
        int size = this.buttons.size();
        boolean landscape = cCView.landscape();
        float f5 = screenWidth / 2.0f;
        if (landscape) {
            float max = Math.max(BUTTON, (screenHeight - Math.max(LAND_EDGE, (cCView.navBottom() / this.pt) + LAND_NAV_CLEAR)) - LAND_EDGE);
            min = Math.min(TRACK_H, max);
            f = ((max - min) / 2.0f) + LAND_EDGE;
            f2 = (LAND_EDGE + (max / 2.0f)) - LAND_ROW_DY;
            float f6 = (size > 0 ? LAND_GAP + (size * PITCH) : 0.0f) + TRACK_W;
            RectF contentArea = cCView.contentArea(this.area);
            f5 = Math.max((contentArea.left - cCView.sx(0.0f)) / this.pt, Math.min(((contentArea.right - cCView.sx(0.0f)) / this.pt) - f6, (screenWidth - f6) / 2.0f)) + (TRACK_W / 2.0f);
        } else if (size > 0) {
            min = Math.min(TRACK_H, screenHeight - 48.0f);
            f = Math.max((cCView.statusInset() / this.pt) + CAPTION_LINE, (screenHeight / 2.0f) - TOP_FROM_MIDDLE);
            f2 = ON_WHITE;
        } else {
            min = Math.min(TRACK_H, screenHeight - 48.0f);
            f = (screenHeight - min) / 2.0f;
            f2 = ON_WHITE;
        }
        this.to.set(cCView.sx(f5 - (TRACK_W / 2.0f)), cCView.sy(f), cCView.sx((TRACK_W / 2.0f) + f5), cCView.sy(f + min));
        this.toRadius = (TRACK_W / 2.0f) * this.pt;
        for (int i = ON_WHITE; i < size; i += ON_TINT) {
            Button button = this.buttons.get(i);
            if (landscape) {
                f3 = (i * PITCH) + (TRACK_W / 2.0f) + f5 + LAND_GAP + 46.5f;
                f4 = f2;
            } else {
                f3 = ((i - ((size - 1) / 2.0f)) * PITCH) + (screenWidth / 2.0f);
                f4 = f + min + GAP + 30.0f;
            }
            button.circle.set(cCView.sx(f3 - 30.0f), cCView.sy(f4 - 30.0f), cCView.sx(f3 + 30.0f), cCView.sy(f4 + 30.0f));
            button.hit.set(cCView.sx((f3 - 46.5f) + 2.0f), cCView.sy((f4 - 30.0f) - LAND_NAV_CLEAR), cCView.sx((f3 + 46.5f) - 2.0f), cCView.sy(f4 + 30.0f + CAPTION_BASE + LAND_GAP + 6.0f));
            wrap(cCView, button);
        }
        placeSource(cCView);
        if (this.track.isEmpty()) {
            this.track.set(this.from.isEmpty() ? this.to : this.from);
        }
    }

    void placeSource(CCView cCView) {
        Module placedSource = placedSource();
        this.srcScale = 1.0f;
        if (placedSource != null && placedSource.w >= 2 && placedSource.h >= 2) {
            float u = cCView.u() / 2.0f;
            this.srcDX = (this.from.left + u) - this.from.centerX();
            this.srcDY = u;
        } else {
            this.srcDX = 0.0f;
            this.srcDY = Math.min(this.from.width(), this.from.height()) / 2.0f;
        }
    }

    Module placedSource() {
        Module module = this.source;
        if (module == null || module.offGrid || this.from.isEmpty()) {
            return null;
        }
        return module;
    }

    private void wrap(CCView cCView, Button button) {
        int i = -1;
        button.line1 = button.title;
        button.line2 = null;
        if (cCView.text(CAPTION, 500, -1).measureText(button.title) > 87.0f * this.pt) {
            int length = button.title.length() / 2;
            for (int i2 = ON_WHITE; i2 < button.title.length(); i2 += ON_TINT) {
                if (button.title.charAt(i2) == ' ' && (i < 0 || Math.abs(i2 - length) < Math.abs(i - length))) {
                    i = i2;
                }
            }
            if (i > 0) {
                button.line1 = button.title.substring(ON_WHITE, i);
                button.line2 = button.title.substring(i + ON_TINT);
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        boolean step = super.step(cCView, f) | this.band.step(f);
        float f2 = this.closing ? 0.0f : this.band.value;
        float width = this.rect.width() * (1.0f - (0.03f * f2));
        float height = ((f2 * 0.08f) + 1.0f) * this.rect.height();
        float centerX = this.rect.centerX();
        if (this.pastTop) {
            this.track.set(centerX - (width / 2.0f), this.rect.bottom - height, (width / 2.0f) + centerX, this.rect.bottom);
        } else {
            this.track.set(centerX - (width / 2.0f), this.rect.top, (width / 2.0f) + centerX, height + this.rect.top);
        }
        this.trackRadius = Math.min(this.radius, Math.min(this.track.width(), this.track.height()) / 2.0f);
        long nanoTime = System.nanoTime();
        long uptimeMillis = SystemClock.uptimeMillis();
        int i = ON_WHITE;
        while (true) {
            int i2 = i;
            if (i2 < this.buttons.size()) {
                Button button = this.buttons.get(i2);
                step |= button.press.step(nanoTime);
                button.shownOn = button.resolve(uptimeMillis);
                if (button.pendingUntil != 0) {
                    step = true;
                }
                float f3 = button.shownOn ? 1.0f : 0.0f;
                if (button.t < 0.0f) {
                    button.t = f3;
                } else if (button.t != f3) {
                    float f4 = f / 0.18f;
                    button.t = button.t < f3 ? Math.min(f3, f4 + button.t) : Math.max(f3, button.t - f4);
                    step = true;
                }
                i = i2 + ON_TINT;
            } else {
                return stepContent(cCView, f) | step;
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void draw(Canvas canvas, CCView cCView, float f) {
        float clamp01 = f * (this.closing ? Style.clamp01(Style.clamp01(this.morph.value) * 3.0f) : 1.0f);
        cCView.glass(canvas, trackLook(), this.track, this.trackRadius, false, clamp01, null);
        if (clamp01 > 0.001f) {
            int save = canvas.save();
            this.clip.rewind();
            this.clip.addRoundRect(this.track, this.trackRadius, this.trackRadius, Path.Direction.CW);
            canvas.clipPath(this.clip);
            drawTrack(canvas, cCView, this.track, this.trackRadius, clamp01);
            canvas.restoreToCount(save);
        }
        float contentAlpha = contentAlpha() * f;
        if (contentAlpha > 0.001f) {
            float easeOut = 0.8f + (0.2f * Style.easeOut(contentAlpha));
            int i = ON_WHITE;
            while (true) {
                int i2 = i;
                if (i2 >= this.buttons.size()) {
                    return;
                }
                drawButton(canvas, cCView, this.buttons.get(i2), contentAlpha, easeOut);
                i = i2 + ON_TINT;
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    final void drawContent(Canvas canvas, CCView cCView, float f) {
    }

    private void drawButton(Canvas canvas, CCView cCView, Button button, float f, float f2) {
        RectF rectF = button.circle;
        float width = (rectF.width() * f2) / 2.0f;
        button.scaled.set(rectF.centerX() - width, rectF.centerY() - width, rectF.centerX() + width, width + rectF.centerY());
        button.press.apply(button.scaled, button.shape, this.pt, this.xf);
        float max = Math.max(0.0f, button.t);
        button.look.lerp(CCView.LOOK_MODULE, button.onLook, max);
        cCView.glass(canvas, button.look, button.shape, Math.min(button.shape.width(), button.shape.height()) / 2.0f, false, f, button.press);
        cCView.glyphFit(canvas, str(button.glyph, "circle"), button.shape.centerX(), button.shape.centerY(), ((GLYPH_BOX * this.pt) * button.shape.width()) / Math.max(1.0f, rectF.width()), Style.alpha(Style.mix(-1, button.onGlyph, max), f));
        float centerX = rectF.centerX();
        float f3 = rectF.bottom + (CAPTION_BASE * this.pt);
        int alpha = Style.alpha(-1, f);
        cCView.drawTextCentered(canvas, button.line1, centerX, f3, CAPTION, 500, alpha);
        if (button.line2 != null) {
            f3 += CAPTION_LINE * this.pt;
            cCView.drawTextCentered(canvas, button.line2, centerX, f3, CAPTION, 500, alpha);
        }
        String str = button.state != null ? str(button.state, null) : Text.onOff(button.shownOn);
        if (str != null && str.length() > 0) {
            int alpha2 = Style.alpha(-1711276033, f);
            float f4 = 87.0f * this.pt;
            float measureText = cCView.text(CAPTION, 400, alpha2).measureText(str);
            float f5 = f3 + (CAPTION_LINE * this.pt);
            if (measureText <= f4) {
                cCView.drawTextCentered(canvas, str, centerX, f5, CAPTION, 400, alpha2);
            } else {
                cCView.drawText(canvas, str, centerX - (f4 / 2.0f), f5, CAPTION, 400, alpha2, f4, true);
            }
        }
    }

    static String str(Fn.Str str, String str2) {
        try {
            String str3 = str.get();
            return str3 != null ? str3 : str2;
        } catch (Throwable th) {
            return str2;
        }
    }

    float glyphK() {
        return Style.clamp01(progress());
    }

    float glyphX(RectF rectF) {
        return rectF.centerX() + (this.srcDX * (1.0f - glyphK()));
    }

    float glyphY(RectF rectF, float f) {
        return rectF.bottom - (this.srcDY + ((f - this.srcDY) * glyphK()));
    }

    void drawSliderGlyph(Canvas canvas, CCView cCView, RectF rectF, String str, float f, int i, int i2, float f2, float f3, float f4) {
        float glyphK = glyphK();
        float width = (((((rectF.width() / this.pt) / SMALL_W) - 1.0f) * 0.43f) + 1.0f) * this.pt * f;
        float f5 = this.pt * f * this.srcScale;
        SliderModule.drawGlyph(canvas, str, glyphX(rectF), glyphY(rectF, f4), f5 + (glyphK * (width - f5)), shown(), Style.alpha(i, f3), Style.alpha(i2, f3), f2);
    }

    void drawSliderControlGlyph(Canvas canvas, RectF rectF, String str, int i, int i2, float f, float f2, float f3) {
        float glyphK = glyphK();
        float width = (((((rectF.width() / this.pt) / SMALL_W) - 1.0f) * 0.43f) + 1.0f) * this.pt;
        float f4 = this.pt * this.srcScale;
        SliderModule.drawDevice(canvas, str, glyphX(rectF), glyphY(rectF, f3), f4 + (glyphK * (width - f4)), Style.alpha(i, f2), Style.alpha(i2, f2), f);
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean contains(float f, float f2) {
        float f3 = 12.0f * this.pt;
        if (f >= this.track.left - f3 && f <= this.track.right + f3 && f2 >= this.track.top - f3 && f2 <= f3 + this.track.bottom) {
            return true;
        }
        for (int i = ON_WHITE; i < this.buttons.size(); i += ON_TINT) {
            if (this.buttons.get(i).hit.contains(f, f2)) {
                return true;
            }
        }
        return false;
    }

    private Button buttonAt(float f, float f2) {
        int i = ON_WHITE;
        while (true) {
            int i2 = i;
            if (i2 < this.buttons.size()) {
                Button button = this.buttons.get(i2);
                if (!button.hit.contains(f, f2)) {
                    i = i2 + ON_TINT;
                } else {
                    return button;
                }
            } else {
                return null;
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 6) {
            float f3 = f2 - this.lastTY;
            this.downX += f - this.lastTX;
            this.downY += f3;
            this.startY = f3 + this.startY;
        }
        this.lastTX = f;
        this.lastTY = f2;
        switch (actionMasked) {
            case ON_WHITE /* 0 */:
                reset(cCView, true);
                this.gesture = true;
                this.downX = f;
                this.downY = f2;
                this.down = buttonAt(f, f2);
                if (this.down != null) {
                    this.down.press.down(f, f2);
                } else if (trackEnabled(cCView)) {
                    this.onTrack = true;
                    this.startY = f2;
                    this.startV = shown();
                }
                cCView.invalidate();
                break;
            case ON_TINT /* 1 */:
                if (this.down != null) {
                    Button button = this.down;
                    button.press.up();
                    this.down = null;
                    if (button.hit.contains(f, f2)) {
                        run(cCView, button);
                    }
                } else if (this.dragging) {
                    endDrag(cCView);
                } else if (this.onTrack && !this.moved) {
                    try {
                        onTrackTap(cCView, f, f2);
                    } catch (Throwable th) {
                        XLog.e("ds: slider tap", th);
                    }
                }
                this.gesture = false;
                this.onTrack = false;
                cCView.invalidate();
                break;
            case 2:
                if (!this.gesture) {
                    this.gesture = true;
                    if (trackEnabled(cCView)) {
                        this.onTrack = true;
                        this.downX = f;
                        this.downY = f2;
                        beginDrag(f2);
                    }
                }
                if (this.down != null) {
                    this.down.press.move(f, f2);
                    if (!this.down.hit.contains(f, f2)) {
                        this.down.press.up();
                        this.down = null;
                    }
                    cCView.invalidate();
                    break;
                } else if (this.onTrack) {
                    if (!this.dragging) {
                        if (Math.abs(f2 - this.downY) > this.slop || Math.abs(f - this.downX) > this.slop) {
                            this.moved = true;
                            beginDrag(f2);
                        }
                    }
                    drag(cCView, f2);
                    break;
                }
                break;
            case 3:
                reset(cCView, true);
                cCView.invalidate();
                break;
        }
    }

    private void beginDrag(float f) {
        int i = ON_TINT;
        this.dragging = true;
        this.startY = f;
        this.startV = shown();
        float clamp01 = Style.clamp01(this.startV);
        if (clamp01 <= 0.0f) {
            i = ON_WHITE;
        } else if (clamp01 < 1.0f) {
            i = -1;
        }
        this.lastEnd = i;
    }

    private void drag(CCView cCView, float f) {
        int i = ON_WHITE;
        float max = Math.max(1.0f, this.to.height());
        float f2 = this.startV + ((this.startY - f) / max);
        float clamp01 = Style.clamp01(f2);
        if (f2 > 1.0f) {
            f2 -= 1.0f;
        } else if (f2 >= 0.0f) {
            f2 = ON_WHITE;
        }
        float f3 = f2 * max;
        if (f3 != 0.0f) {
            this.pastTop = f3 > 0.0f ? ON_TINT : ON_WHITE;
        }
        this.band.snap(Math.abs(Glass.rubberBand(f3, max * 0.5f)) / (max * 0.5f));
        this.dragValue = clamp01;
        if (clamp01 > 0.0f) {
            i = clamp01 >= 1.0f ? ON_TINT : -1;
        }
        if (endTicks() && i != this.lastEnd && i >= 0) {
            cCView.haptic(26);
        }
        this.lastEnd = i;
        try {
            onValue(cCView, clamp01, false);
        } catch (Throwable th) {
            XLog.e("ds: slider", th);
        }
        cCView.invalidate();
    }

    private void endDrag(CCView cCView) {
        float f = this.dragValue;
        this.dragging = false;
        this.band.animateTo(0.0f, 0.3f, 0.65f);
        if (f >= 0.0f) {
            try {
                onValue(cCView, f, true);
            } catch (Throwable th) {
                XLog.e("ds: slider end", th);
            }
        }
        this.dragValue = -1.0f;
        cCView.invalidateSoon();
    }

    private void reset(CCView cCView, boolean z) {
        if (this.dragging) {
            if (z) {
                endDrag(cCView);
            } else {
                this.dragging = false;
                this.dragValue = -1.0f;
            }
        }
        if (this.down != null) {
            this.down.press.up();
        }
        this.down = null;
        this.gesture = false;
        this.onTrack = false;
        this.moved = false;
    }

    private void run(CCView cCView, Button button) {
        if (button.optimistic) {
            button.pending = !button.shownOn;
            button.pendingUntil = SystemClock.uptimeMillis() + 1800;
            button.shownOn = button.pending;
        }
        try {
            if (button.action != null) {
                button.action.run(cCView, button);
            }
        } catch (Throwable th) {
            XLog.e("ds: button " + button.title, th);
        }
        ControlCenter.refreshAll();
        cCView.invalidateSoon();
    }

    @Override // dev.flexy.controlcenter.Panel
    void onOrientationChanged(CCView cCView) {
        this.band.snap(0.0f);
        this.pastTop = true;
        cCView.invalidate();
    }

    @Override // dev.flexy.controlcenter.Panel
    void onClosed(CCView cCView) {
        reset(cCView, true);
    }
}
