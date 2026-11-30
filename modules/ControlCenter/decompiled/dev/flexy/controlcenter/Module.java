package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import dev.flexy.controlcenter.Glass;
import dev.flexy.controlcenter.Layout;
import dev.flexy.controlcenter.Modules;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
abstract class Module {
    int col;
    int dcol;
    boolean drawLogged;
    int drow;
    float editDx;
    float editDy;
    boolean hidden;
    final String id;
    final Modules.Info info;
    float joinAlpha;
    float joinExtraTy;
    boolean joinMoved;
    boolean joinOk;
    float joinRadius;
    float joinTx;
    float joinTy;
    boolean landFull;
    boolean layoutLogged;
    boolean offGrid;
    int page;
    int row;
    Layout.Spot spot;
    boolean stateKnown;
    float stateT;
    int w = 1;
    int h = 1;
    int dw = 1;
    int dh = 1;
    final RectF bounds = new RectF();
    final RectF shape = new RectF();
    final Glass.Press press = new Glass.Press();
    float panelAlpha = 1.0f;
    float stretchX = 1.0f;
    float stretchY = 1.0f;
    boolean stretchAnchorBottom = true;
    float editScale = 1.0f;
    float editAlpha = 1.0f;
    final List<Part> parts = new ArrayList();
    protected final Glass.Look mixed = new Glass.Look();
    final RectF joinRect = new RectF();
    float joinSx = 1.0f;
    float joinSy = 1.0f;
    int joinGroup = -1;

    abstract void drawContent(Canvas canvas, CCView cCView, float f);

    static final class Part {
        boolean down;
        final String id;
        final RectF r = new RectF();
        final Glass.Spring press = new Glass.Spring(0.7f, Style.stiffness(0.25f), 0.002f);
        boolean enabled = true;
        float stateT = -1.0f;

        Part(String str) {
            this.id = str;
        }

        float scale() {
            return 1.0f + (0.08f * this.press.value);
        }
    }

    Module(Modules.Info info) {
        this.info = info;
        this.id = info.kind;
    }

    float radius(CCView cCView, RectF rectF) {
        if (isPlatter()) {
            return (this.bounds.width() > 0.0f ? rectF.width() / this.bounds.width() : 1.0f) * 29.9f * cCView.pt();
        }
        return Math.min(rectF.width(), rectF.height()) / 2.0f;
    }

    boolean continuous() {
        return isPlatter();
    }

    boolean isPlatter() {
        return this.w >= 2 && this.h >= 2;
    }

    boolean drawsOwnGlass() {
        return false;
    }

    int glassCount() {
        return drawsOwnGlass() ? 8 : 1;
    }

    void layout(CCView cCView) {
    }

    RectF screenRect(CCView cCView, RectF rectF) {
        rectF.set(this.shape.isEmpty() ? this.bounds : this.shape);
        rectF.offset(0.0f, cCView.pageOffset(this.page));
        return rectF;
    }

    boolean active() {
        return false;
    }

    boolean partActive(Part part) {
        return false;
    }

    Glass.Look look(CCView cCView) {
        return this.mixed.lerp(CCView.LOOK_MODULE, CCView.LOOK_SELECTED, this.stateT);
    }

    String title() {
        return this.info.title;
    }

    String hit(float f, float f2) {
        int i = 0;
        float f3 = 0.0f;
        float f4 = 0.0f;
        Part part = null;
        while (i < this.parts.size()) {
            Part part2 = this.parts.get(i);
            if (part2.enabled) {
                if (part2.r.contains(f, f2)) {
                    float height = part2.r.height() * part2.r.width();
                    float centerX = f - part2.r.centerX();
                    float centerY = f2 - part2.r.centerY();
                    float f5 = (centerX * centerX) + (centerY * centerY);
                    if (part == null || height < 0.99f * f4 || (height <= 1.01f * f4 && f5 < f3)) {
                        f3 = f5;
                        f4 = height;
                    }
                } else {
                    part2 = part;
                }
                i++;
                part = part2;
            }
            part2 = part;
            i++;
            part = part2;
        }
        if (part != null) {
            return part.id;
        }
        return null;
    }

    boolean draggable() {
        return false;
    }

    boolean dragsAlong(float f, float f2) {
        return true;
    }

    void onDragStart(CCView cCView) {
    }

    void onDrag(CCView cCView, float f, float f2) {
    }

    void onDragEnd(CCView cCView, boolean z) {
    }

    void onTap(CCView cCView, String str) {
    }

    boolean longPressable(String str) {
        return true;
    }

    void onLongPress(CCView cCView, String str) {
    }

    Part part(String str) {
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < this.parts.size()) {
                Part part = this.parts.get(i2);
                if (!part.id.equals(str)) {
                    i = i2 + 1;
                } else {
                    return part;
                }
            } else {
                return null;
            }
        }
    }

    Part circlePart(String str, float f, float f2, float f3) {
        Part part = part(str);
        if (part == null) {
            part = new Part(str);
            this.parts.add(part);
        }
        part.r.set(f - (f3 / 2.0f), f2 - (f3 / 2.0f), (f3 / 2.0f) + f, (f3 / 2.0f) + f2);
        return part;
    }

    Part rectPart(String str, float f, float f2, float f3, float f4) {
        Part part = part(str);
        if (part == null) {
            part = new Part(str);
            this.parts.add(part);
        }
        part.r.set(f, f2, f3, f4);
        return part;
    }

    void settle() {
        int i = 0;
        this.stateKnown = false;
        while (true) {
            int i2 = i;
            if (i2 >= this.parts.size()) {
                return;
            }
            this.parts.get(i2).stateT = -1.0f;
            i = i2 + 1;
        }
    }

    boolean step(float f, long j) {
        boolean step = this.press.step(j);
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= this.parts.size()) {
                break;
            }
            Part part = this.parts.get(i2);
            boolean step2 = part.press.step(f) | step;
            float f2 = partActive(part) ? 1.0f : 0.0f;
            if (part.stateT < 0.0f) {
                part.stateT = f2;
                step = step2;
            } else if (part.stateT != f2) {
                float f3 = f / 0.18f;
                part.stateT = part.stateT < f2 ? Math.min(f2, f3 + part.stateT) : Math.max(f2, part.stateT - f3);
                step = true;
            } else {
                step = step2;
            }
            i = i2 + 1;
        }
        float f4 = active() ? 1.0f : 0.0f;
        if (!this.stateKnown) {
            this.stateKnown = true;
            this.stateT = f4;
            return step;
        }
        if (this.stateT != f4) {
            float f5 = f / 0.18f;
            this.stateT = this.stateT < f4 ? Math.min(f4, f5 + this.stateT) : Math.max(f4, this.stateT - f5);
            return true;
        }
        return step;
    }

    public String toString() {
        return this.id + "@" + this.page + ":" + this.col + "," + this.row + " " + this.w + "x" + this.h + ((this.dcol == this.col && this.drow == this.row && this.dw == this.w && this.dh == this.h) ? "" : " shown " + this.dcol + "," + this.drow + " " + this.dw + "x" + this.dh) + (this.landFull ? " full" : "") + (this.offGrid ? " off-grid" : "");
    }
}
