package dev.flexy.controlcenter;

import android.graphics.Canvas;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Glass;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
class ToggleModule extends Module {
    static final float DISC_D = 40.08f;
    static final float TEXT_PT = 13.69f;
    static final float TEXT_RIGHT = 13.7f;
    static final float TEXT_X = 62.4f;
    static final float TILE_DETAIL_UP = 23.8f;
    static final float TILE_TITLE_UP = 44.3f;
    static final float TILE_X = 18.2f;
    final int accent;
    private boolean colorFill;
    private Glass.Look colorLook;
    final String glyphOff;
    final String glyphOn;
    private Fn.ModuleAction hold;
    final Fn.Bool on;
    private Fn.Str stateText;
    final Fn.ModuleAction tap;

    ToggleModule(Modules.Info info, Fn.Bool bool, Fn.ModuleAction moduleAction, int i, String str, String str2) {
        super(info);
        this.on = bool;
        this.tap = moduleAction;
        this.accent = i;
        this.glyphOff = str;
        this.glyphOn = str2;
    }

    ToggleModule onHold(Fn.ModuleAction moduleAction) {
        this.hold = moduleAction;
        return this;
    }

    ToggleModule stateText(Fn.Str str) {
        this.stateText = str;
        return this;
    }

    ToggleModule colorFill() {
        this.colorFill = true;
        this.colorLook = Glass.Look.selectedColor(this.accent);
        return this;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Module
    public boolean active() {
        try {
            return this.on.get();
        } catch (Throwable th) {
            return false;
        }
    }

    @Override // dev.flexy.controlcenter.Module
    Glass.Look look(CCView cCView) {
        return this.colorFill ? this.mixed.lerp(CCView.LOOK_MODULE, this.colorLook, this.stateT) : super.look(cCView);
    }

    boolean colorFilled() {
        return this.colorFill;
    }

    int fillColor() {
        if (this.colorFill) {
            return this.accent;
        }
        return -1;
    }

    int glyphColor(float f) {
        if (this.colorFill) {
            return -1;
        }
        return Style.mix(-1, Style.onWhite(this.accent, this.glyphOn), f);
    }

    @Override // dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float f2 = this.stateT;
        int glyphColor = glyphColor(f2);
        if (this.w >= 2 && this.h >= 2) {
            float u = cCView.u() / 2.0f;
            drawGlyph(canvas, cCView, this.bounds.left + u, this.bounds.top + u, 1.0f, glyphColor, f, f2);
            drawTitles(canvas, cCView, this.bounds.left + (TILE_X * pt), f, f2);
        } else {
            if (this.w >= 2) {
                float height = this.bounds.left + (this.bounds.height() / 2.0f);
                float centerY = this.bounds.centerY();
                cCView.fillCircle(canvas, height, centerY, 20.04f * pt, Style.alpha(this.colorFill ? Style.mix(922746879, 872415231, f2) : Style.mix(922746879, 16777215, f2), f));
                drawGlyph(canvas, cCView, height, centerY, 0.71428573f, glyphColor, f, f2);
                drawWideTitles(canvas, cCView, this.bounds.left + (TEXT_X * pt), centerY, f, f2);
                return;
            }
            drawGlyph(canvas, cCView, this.bounds.centerX(), this.bounds.centerY(), 1.0f, glyphColor, f, f2);
        }
    }

    private void drawGlyph(Canvas canvas, CCView cCView, float f, float f2, float f3, int i, float f4, float f5) {
        drawStates(canvas, this.glyphOff, this.glyphOn, f, f2, cCView.pt() * f3, i, f4, f5);
    }

    static void drawStates(Canvas canvas, String str, String str2, float f, float f2, float f3, int i, float f4, float f5) {
        String str3 = str == null ? str2 : str;
        String str4 = str2 == null ? str3 : str2;
        if (str4 != null) {
            if (!str4.equals(str3) && f5 > 0.0f && f5 < 1.0f) {
                Glyphs.drawControl(canvas, str3, f, f2, f3 * (1.0f - (0.2f * f5)), Style.alpha(i, (1.0f - f5) * f4));
                Glyphs.drawControl(canvas, str4, f, f2, f3 * (0.8f + (0.2f * f5)), Style.alpha(i, f4 * f5));
            } else {
                if (f5 >= 0.5f) {
                    str3 = str4;
                }
                Glyphs.drawControl(canvas, str3, f, f2, f3, Style.alpha(i, f4));
            }
        }
    }

    private void drawTitles(Canvas canvas, CCView cCView, float f, float f2, float f3) {
        if (this.colorFill) {
            f3 = 0.0f;
        }
        drawTileText(canvas, cCView, this, title(), stateLine(), f, f2, Style.mix(-1, -16777216, f3), Style.mix(2013265919, -7697778, f3));
    }

    static float drawTileText(Canvas canvas, CCView cCView, Module module, String str, String str2, float f, float f2, int i, int i2) {
        float pt = cCView.pt();
        float f3 = (module.bounds.right - f) - (12.0f * pt);
        boolean z = (str2 == null || str2.isEmpty()) ? false : true;
        cCView.drawText(canvas, str, f, module.bounds.bottom - ((z ? TILE_TITLE_UP : TILE_DETAIL_UP) * pt), TEXT_PT, 600, Style.alpha(i, f2), f3, true);
        if (z) {
            return cCView.drawText(canvas, str2, f, module.bounds.bottom - (TILE_DETAIL_UP * pt), TEXT_PT, 500, Style.alpha(i2, f2), f3, true);
        }
        return 0.0f;
    }

    private void drawWideTitles(Canvas canvas, CCView cCView, float f, float f2, float f3, float f4) {
        if (this.colorFill) {
            f4 = 0.0f;
        }
        drawWideText(canvas, cCView, this, title(), stateLine(), f, f2, f3, Style.mix(-1, -16777216, f4), Style.mix(2013265919, -7697778, f4));
    }

    static void drawWideText(Canvas canvas, CCView cCView, Module module, String str, String str2, float f, float f2, float f3, int i, int i2) {
        float pt = cCView.pt();
        float f4 = (module.bounds.right - f) - (TEXT_RIGHT * pt);
        int alpha = Style.alpha(i, f3);
        if (str2 == null || str2.isEmpty()) {
            cCView.drawTextFit(canvas, str, f, f2, TEXT_PT, 12.0f, 600, alpha, f4);
            return;
        }
        boolean z = str != null && cCView.text(12.0f, 600, alpha).measureText(str) > f4;
        cCView.drawTextFit(canvas, str, f, z ? f2 - (8.0f * pt) : f2 - (8.5f * pt), TEXT_PT, 12.0f, 600, alpha, f4);
        cCView.drawText(canvas, str2, f, z ? cCView.fitLastCenterY + (18.0f * pt) : f2 + (13.6f * pt), TEXT_PT, 500, Style.alpha(i2, f3), f4, true);
    }

    private String stateLine() {
        if (this.stateText != null) {
            try {
                return this.stateText.get();
            } catch (Throwable th) {
                Features.failed("toggle state text", th);
                return Text.onOff(active());
            }
        }
        return Text.onOff(active());
    }

    @Override // dev.flexy.controlcenter.Module
    void onTap(CCView cCView, String str) {
        try {
            if (this.tap != null) {
                this.tap.run(cCView, this, str);
            }
        } catch (Throwable th) {
            Features.failed("toggle tap", th);
        }
        cCView.invalidate();
    }

    @Override // dev.flexy.controlcenter.Module
    boolean longPressable(String str) {
        return this.hold != null;
    }

    @Override // dev.flexy.controlcenter.Module
    void onLongPress(CCView cCView, String str) {
        try {
            if (this.hold != null) {
                this.hold.run(cCView, this, str);
            }
        } catch (Throwable th) {
            Features.failed("toggle hold", th);
        }
    }
}
