package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.view.MotionEvent;
import dev.flexy.controlcenter.Glass;
import dev.flexy.controlcenter.Module;

/* loaded from: classes.dex */
abstract class Panel {
    static final int CONTEXT_MENU = 0;
    static final int EXPANDED = 1;
    static final float MERGE_MORPH = 28.0f;
    private boolean attached;
    boolean closing;
    float fromRadius;
    final int kind;
    float radius;
    Module source;
    private String sourcePart;
    float toRadius;
    boolean hideSource = true;
    final RectF from = new RectF();
    final RectF to = new RectF();
    boolean continuous = true;
    Glass.Look look = CCView.LOOK_MENU;
    final Glass.Spring morph = new Glass.Spring(0.82f, Style.stiffness(0.38f), 0.001f);
    final RectF rect = new RectF();
    private final RectF ghost = new RectF();
    private final RectF area = new RectF();

    abstract void drawContent(Canvas canvas, CCView cCView, float f);

    abstract void layout(CCView cCView);

    Panel(int i) {
        this.kind = i;
    }

    Panel from(CCView cCView, Module module) {
        if (module == null || module.offGrid) {
            this.source = null;
            this.sourcePart = null;
            this.from.setEmpty();
            this.fromRadius = 0.0f;
        } else {
            this.source = module;
            this.sourcePart = null;
            module.screenRect(cCView, this.from);
            this.fromRadius = module.radius(cCView, this.from);
        }
        return this;
    }

    Panel fromPart(CCView cCView, Module module, String str) {
        if (module == null || module.offGrid) {
            return from(cCView, module);
        }
        Module.Part part = str != null ? module.part(str) : null;
        if (part == null) {
            return from(cCView, module);
        }
        this.source = module;
        this.sourcePart = str;
        this.hideSource = false;
        this.from.set(part.r);
        this.from.offset(0.0f, cCView.pageOffset(module.page));
        this.fromRadius = Math.min(this.from.width(), this.from.height()) / 2.0f;
        return this;
    }

    Panel from(RectF rectF, float f) {
        this.source = null;
        this.sourcePart = null;
        this.from.set(rectF);
        this.fromRadius = f;
        return this;
    }

    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
    }

    boolean onBack(CCView cCView) {
        return false;
    }

    boolean closesOnOutsideTap() {
        return true;
    }

    void onClosed(CCView cCView) {
    }

    boolean keepsOnRotation() {
        return this.kind == EXPANDED;
    }

    void onOrientationChanged(CCView cCView) {
    }

    boolean contains(float f, float f2) {
        return this.rect.contains(f, f2);
    }

    void close(CCView cCView) {
        cCView.close(this);
    }

    float openResponse() {
        return 0.38f;
    }

    float openDamping() {
        return 0.82f;
    }

    float closeResponse() {
        return 0.3f;
    }

    float closeDamping() {
        return 1.0f;
    }

    float restGone() {
        return Style.clamp01(this.morph.value);
    }

    float sourceReturn() {
        return 0.33333334f;
    }

    float progress() {
        return this.morph.value;
    }

    float contentAlpha() {
        float f = this.morph.value;
        return this.closing ? Style.clamp01((f - 0.5f) / 0.4f) : Style.clamp01((f - 0.35f) / 0.45f);
    }

    final void attach(CCView cCView) {
        this.attached = true;
        this.closing = false;
        layout(cCView);
        if (this.from.isEmpty()) {
            this.from.set(this.to.centerX() - 1.0f, this.to.centerY() - 1.0f, this.to.centerX() + 1.0f, this.to.centerY() + 1.0f);
            this.fromRadius = 1.0f;
        }
        this.morph.snap(0.0f);
        this.morph.animateTo(1.0f, openResponse(), openDamping());
        if (this.source != null && this.hideSource) {
            this.source.hidden = true;
            this.source.panelAlpha = 1.0f;
        }
        this.rect.set(this.from);
        this.radius = this.fromRadius;
    }

    final void relayout(CCView cCView) {
        if (this.attached) {
            boolean z = false;
            if (this.source != null && this.source.offGrid) {
                this.from.setEmpty();
                z = true;
            } else if (this.source != null) {
                Module.Part part = this.sourcePart != null ? this.source.part(this.sourcePart) : null;
                if (part != null) {
                    this.from.set(part.r);
                    this.from.offset(0.0f, cCView.pageOffset(this.source.page));
                    this.fromRadius = Math.min(this.from.width(), this.from.height()) / 2.0f;
                } else if (this.sourcePart == null) {
                    this.from.set(this.source.bounds);
                    this.from.offset(0.0f, cCView.pageOffset(this.source.page));
                    this.fromRadius = this.source.radius(cCView, this.from);
                }
            }
            layout(cCView);
            if (z) {
                this.from.set(this.to.centerX() - 1.0f, this.to.centerY() - 1.0f, this.to.centerX() + 1.0f, this.to.centerY() + 1.0f);
                this.fromRadius = 1.0f;
            }
        }
    }

    final void detach(CCView cCView) {
        if (this.attached) {
            this.attached = false;
            if (this.source != null && this.hideSource) {
                this.source.hidden = false;
                this.source.panelAlpha = 1.0f;
            }
            onClosed(cCView);
        }
    }

    final void beginClose() {
        if (!this.closing) {
            this.closing = true;
            this.morph.animateTo(0.0f, closeResponse(), closeDamping());
        }
    }

    final boolean closed() {
        return this.closing && this.morph.value <= 0.01f && Math.abs(this.morph.velocity) < 0.05f;
    }

    boolean step(CCView cCView, float f) {
        boolean step = this.morph.step(f);
        float f2 = this.morph.value;
        this.rect.set(this.from.left + ((this.to.left - this.from.left) * f2), this.from.top + ((this.to.top - this.from.top) * f2), this.from.right + ((this.to.right - this.from.right) * f2), this.from.bottom + ((this.to.bottom - this.from.bottom) * f2));
        if (this.rect.width() < 1.0f || this.rect.height() < 1.0f) {
            this.rect.set(this.rect.centerX() - 0.5f, this.rect.centerY() - 0.5f, this.rect.centerX() + 0.5f, this.rect.centerY() + 0.5f);
        }
        this.radius = Math.max(0.0f, this.fromRadius + ((this.toRadius - this.fromRadius) * f2));
        if (this.closing && this.source != null && this.hideSource) {
            float clamp01 = Style.clamp01(f2 / Math.max(0.05f, sourceReturn()));
            this.source.hidden = clamp01 >= 1.0f ? EXPANDED : CONTEXT_MENU;
            this.source.panelAlpha = 1.0f - clamp01;
        }
        return step || this.closing;
    }

    private float ghost(CCView cCView, float f) {
        this.ghost.setEmpty();
        if (this.source == null || !this.hideSource || this.from.isEmpty() || this.from.width() <= 2.0f || f <= 0.001f) {
            return 0.0f;
        }
        float clamp01 = Style.clamp01((f - 0.1f) / 0.75f);
        float f2 = 1.0f - ((3.0f - (clamp01 * 2.0f)) * (clamp01 * clamp01));
        if (f2 <= 0.03f) {
            return 0.0f;
        }
        float centerX = this.from.centerX();
        float centerY = this.from.centerY();
        float width = (this.from.width() * f2) / 2.0f;
        float height = (f2 * this.from.height()) / 2.0f;
        this.ghost.set(centerX - width, centerY - height, centerX + width, height + centerY);
        float max = Math.max(Math.max(this.rect.left - this.ghost.left, this.ghost.right - this.rect.right), Math.max(this.rect.top - this.ghost.top, this.ghost.bottom - this.rect.bottom));
        if (max <= 0.0f) {
            return 0.0f;
        }
        float pt = MERGE_MORPH * cCView.pt();
        return pt * Style.clamp01(max / (0.5f * pt));
    }

    void draw(Canvas canvas, CCView cCView, float f) {
        float clamp01 = Style.clamp01(this.morph.value);
        float clamp012 = f * (this.closing ? Style.clamp01(3.0f * clamp01) : 1.0f);
        float min = Math.min(this.radius, Math.min(this.rect.width(), this.rect.height()) / 2.0f);
        float ghost = ghost(cCView, clamp01);
        if (ghost > 0.5f && !this.ghost.isEmpty()) {
            cCView.glassMerged(canvas, this.look, this.rect, min, this.continuous, this.ghost, this.fromRadius * (this.ghost.width() / Math.max(1.0f, this.from.width())), this.source.continuous(), ghost, clamp012, null);
        } else {
            cCView.glass(canvas, this.look, this.rect, min, this.continuous, clamp012, null);
        }
        float contentAlpha = contentAlpha() * f;
        if (contentAlpha > 0.001f) {
            int save = canvas.save();
            canvas.clipRect(this.rect);
            drawContent(canvas, cCView, contentAlpha);
            canvas.restoreToCount(save);
        }
        drawExtra(canvas, cCView, clamp012);
    }

    void drawExtra(Canvas canvas, CCView cCView, float f) {
    }

    void centerOnScreen(CCView cCView, float f, float f2) {
        float pt = cCView.pt() * f;
        float pt2 = cCView.pt() * f2;
        float sx = cCView.sx((cCView.screenWidth() / cCView.pt()) / 2.0f);
        float sy = cCView.sy((cCView.screenHeight() / cCView.pt()) / 2.0f);
        this.to.set(sx - (pt / 2.0f), sy - (pt2 / 2.0f), (pt / 2.0f) + sx, (pt2 / 2.0f) + sy);
    }

    float fitOnScreen(CCView cCView, float f, float f2) {
        float pt = cCView.pt();
        RectF contentArea = cCView.contentArea(this.area);
        float f3 = f * pt;
        float f4 = f2 * pt;
        float min = (f3 <= 0.0f || f4 <= 0.0f) ? 1.0f : Math.min(1.0f, Math.min(contentArea.width() / f3, contentArea.height() / f4));
        float f5 = min > 0.0f ? min : 1.0f;
        float f6 = f3 * f5;
        float f7 = f4 * f5;
        float max = Math.max(contentArea.left, Math.min(contentArea.right - f6, cCView.sx((cCView.screenWidth() / pt) / 2.0f) - (f6 / 2.0f)));
        float max2 = Math.max(contentArea.top, Math.min(contentArea.bottom - f7, contentArea.centerY() - (f7 / 2.0f)));
        this.to.set(max, max2, f6 + max, f7 + max2);
        return f5;
    }
}
