package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.view.MotionEvent;
import dev.flexy.controlcenter.Glass;

/* loaded from: classes.dex */
final class MediaExpanded extends Panel {
    static final float H = 566.0f;
    static final float OTHER_GAP = 24.0f;
    static final float OTHER_H = 40.0f;
    static final float OTHER_W = 200.0f;
    static final float W = 318.0f;
    private final RectF anchor;
    private final RectF artFrom;
    private float artFromR;
    private final RectF artNow;
    private boolean down;
    private float downX;
    private boolean flyArt;
    private float lastX;
    private final RectF otherNow;
    private final RectF otherTo;
    private final MediaPlayer player;
    private int pressed;
    private float scale;
    private final Glass.Spring[] springs;

    MediaExpanded() {
        super(1);
        this.player = new MediaPlayer();
        this.otherTo = new RectF();
        this.otherNow = new RectF();
        this.artFrom = new RectF();
        this.artNow = new RectF();
        this.anchor = new RectF();
        this.springs = new Glass.Spring[8];
        this.pressed = -1;
        this.scale = 1.0f;
        this.look = CCView.LOOK_MODULE;
        this.continuous = true;
        for (int i = 0; i < this.springs.length; i++) {
            this.springs[i] = new Glass.Spring(0.7f, Style.stiffness(0.25f), 0.002f);
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        float pt = cCView.pt();
        if (cCView.landscape()) {
            cCView.gridRect(this.to);
            this.toRadius = pt * 29.9f;
            this.otherTo.setEmpty();
            this.otherNow.setEmpty();
            this.player.layoutLandscape(cCView, this.to);
        } else {
            layoutPortrait(cCView, pt);
        }
        this.flyArt = false;
        if (this.source instanceof MediaModule) {
            float[] fArr = new float[1];
            if (((MediaModule) this.source).artRect(cCView, this.artFrom, fArr)) {
                this.artFrom.offset(0.0f, cCView.pageOffset(this.source.page));
                this.artFromR = fArr[0];
                this.flyArt = true;
            }
        }
    }

    private void layoutPortrait(CCView cCView, float f) {
        float screenWidth = cCView.screenWidth() / f;
        float screenHeight = cCView.screenHeight() / f;
        this.scale = Math.min(1.0f, Math.min((screenWidth - 32.0f) / W, (screenHeight - OTHER_H) / 630.0f));
        float f2 = this.scale * f;
        float sx = cCView.sx(screenWidth / 2.0f);
        float sy = cCView.sy(screenHeight / 2.0f);
        float f3 = W * f2;
        float f4 = H * f2;
        float f5 = sy - (f4 / 2.0f);
        float sy2 = ((f5 + f4) + (64.0f * f2)) - cCView.sy(screenHeight - (34.0f * this.scale));
        if (sy2 > 0.0f) {
            f5 = Math.max(cCView.sy(0.0f) + cCView.statusInset(), f5 - sy2);
        }
        this.to.set(sx - (f3 / 2.0f), f5, (f3 / 2.0f) + sx, f4 + f5);
        this.toRadius = 29.9f * f2;
        this.otherTo.set(sx - (100.0f * f2), this.to.bottom + (OTHER_GAP * f2), sx + (100.0f * f2), (f2 * 64.0f) + this.to.bottom);
        this.player.layoutLarge(cCView, this.to, this.otherTo);
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean keepsOnRotation() {
        return true;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onOrientationChanged(CCView cCView) {
        this.down = false;
        if (this.player.drag != 0) {
            this.player.endDrag(cCView, true);
        }
        release();
        if (this.otherTo.isEmpty()) {
            this.otherNow.setEmpty();
        }
        cCView.invalidateSoon();
    }

    static void show(CCView cCView, Module module) {
        if (cCView != null && module != null && !cCView.hasPanel()) {
            MediaExpanded mediaExpanded = new MediaExpanded();
            mediaExpanded.from(cCView, module);
            cCView.open(mediaExpanded);
            MediaRoute.changed();
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        boolean step = super.step(cCView, f);
        for (int i = 0; i < this.springs.length; i++) {
            step |= this.springs[i].step(f);
            this.player.press[i] = this.springs[i].value;
        }
        boolean step2 = this.player.step(f) | step;
        MediaRoute.sync();
        return step2;
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean contains(float f, float f2) {
        return this.rect.contains(f, f2) || (!this.otherNow.isEmpty() && this.otherNow.contains(f, f2));
    }

    private float dx() {
        return this.rect.centerX() - this.to.centerX();
    }

    private float dy() {
        return this.rect.top - this.to.top;
    }

    @Override // dev.flexy.controlcenter.Panel
    void draw(Canvas canvas, CCView cCView, float f) {
        super.draw(canvas, cCView, f);
        float f2 = this.morph.value;
        float clamp01 = f * (this.closing ? Style.clamp01(Style.clamp01(f2) * 3.0f) : 1.0f);
        if (this.flyArt && clamp01 > 0.001f) {
            float dx = this.player.art.left + dx();
            float dy = this.player.art.top + dy();
            this.artNow.set(this.artFrom.left + ((dx - this.artFrom.left) * f2), this.artFrom.top + ((dy - this.artFrom.top) * f2), (((dx + this.player.art.width()) - this.artFrom.right) * f2) + this.artFrom.right, (((dy + this.player.art.height()) - this.artFrom.bottom) * f2) + this.artFrom.bottom);
            float clamp012 = this.artFromR + (Style.clamp01(f2) * (this.player.artRadius - this.artFromR));
            int save = canvas.save();
            canvas.clipRect(this.rect);
            MediaPlayer.drawArt(canvas, cCView, this.artNow, clamp012, clamp01, this.player.artNote());
            canvas.restoreToCount(save);
        }
        float contentAlpha = contentAlpha();
        if (contentAlpha <= 0.001f || this.otherTo.isEmpty()) {
            this.otherNow.setEmpty();
            return;
        }
        float f3 = 0.85f + (0.15f * contentAlpha);
        float dx2 = dx();
        float f4 = this.rect.bottom - this.to.bottom;
        float centerX = this.otherTo.centerX() + dx2;
        float centerY = this.otherTo.centerY() + f4;
        this.otherNow.set(centerX - ((this.otherTo.width() * f3) / 2.0f), centerY - ((this.otherTo.height() * f3) / 2.0f), centerX + ((this.otherTo.width() * f3) / 2.0f), centerY + ((this.otherTo.height() * f3) / 2.0f));
        float f5 = f * contentAlpha;
        cCView.glass(canvas, CCView.LOOK_MODULE, this.otherNow, this.otherNow.height() / 2.0f, false, f5, null);
        int save2 = canvas.save();
        canvas.translate(dx2, f4);
        canvas.scale(f3, f3, this.otherTo.centerX(), this.otherTo.centerY());
        this.player.drawOther(canvas, cCView, f5);
        canvas.restoreToCount(save2);
    }

    @Override // dev.flexy.controlcenter.Panel
    void drawContent(Canvas canvas, CCView cCView, float f) {
        int save = canvas.save();
        canvas.translate(dx(), dy());
        this.player.draw(canvas, cCView, f, !this.flyArt);
        canvas.restoreToCount(save);
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.down = true;
            this.pressed = -1;
            this.downX = f;
            this.lastX = f;
            float dx = f - dx();
            float dy = f2 - dy();
            int buttonAt = (!this.otherNow.contains(f, f2) || this.rect.contains(f, f2)) ? this.player.buttonAt(dx, dy) : 7;
            if (buttonAt >= 0) {
                this.pressed = buttonAt;
                this.springs[buttonAt].animateTo(1.0f, 0.2f, 0.8f);
            } else {
                this.player.beginDrag(cCView, this.player.sliderAt(dx, dy));
            }
            cCView.invalidateSoon();
        }
        if (this.down) {
            if (actionMasked == 6) {
                this.downX += f - this.lastX;
                this.lastX = f;
                return;
            }
            this.lastX = f;
            switch (actionMasked) {
                case 1:
                    this.down = false;
                    if (this.player.drag != 0) {
                        this.player.endDrag(cCView, true);
                    } else if (this.pressed >= 0) {
                        int i = this.pressed;
                        boolean inside = inside(i, f, f2);
                        release();
                        if (inside) {
                            act(cCView, i);
                        }
                    }
                    cCView.invalidateSoon();
                    break;
                case 2:
                    if (this.player.drag != 0) {
                        this.player.dragBy(cCView, f - this.downX);
                        break;
                    } else if (this.pressed >= 0 && !inside(this.pressed, f, f2)) {
                        release();
                        cCView.invalidateSoon();
                        break;
                    }
                    break;
                case 3:
                    this.down = false;
                    this.player.endDrag(cCView, true);
                    release();
                    cCView.invalidateSoon();
                    break;
            }
        }
    }

    private boolean inside(int i, float f, float f2) {
        float f3 = 16.0f * this.player.q;
        if (i == 7) {
            return f >= this.otherNow.left - f3 && f <= this.otherNow.right + f3 && f2 >= this.otherNow.top - f3 && f2 <= f3 + this.otherNow.bottom;
        }
        RectF rectF = this.player.hit[i];
        float dx = f - dx();
        float dy = f2 - dy();
        return dx >= rectF.left - f3 && dx <= rectF.right + f3 && dy >= rectF.top - f3 && dy <= f3 + rectF.bottom;
    }

    private void release() {
        if (this.pressed >= 0) {
            this.springs[this.pressed].animateTo(0.0f, 0.35f, 0.6f);
        }
        this.pressed = -1;
    }

    private void act(CCView cCView, int i) {
        switch (i) {
            case 0:
            case 1:
                FeatureMedia.openApp();
                break;
            case 2:
                RectF rectF = this.player.hit[2];
                float f = 30.0f * this.player.q;
                this.anchor.set((rectF.centerX() - (f / 2.0f)) + dx(), (rectF.centerY() - (f / 2.0f)) + dy(), rectF.centerX() + (f / 2.0f) + dx(), rectF.centerY() + (f / 2.0f) + dy());
                FeatureMedia.showMore(cCView, new Menu().from(this.anchor, f / 2.0f));
                break;
            case 3:
            case 4:
            case 5:
                MediaPlayer.transport(cCView, i);
                break;
            case 6:
            case 7:
                FeatureMedia.openOutput();
                break;
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void onClosed(CCView cCView) {
        this.down = false;
        this.player.endDrag(cCView, false);
        release();
    }
}
