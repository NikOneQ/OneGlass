package dev.flexy.controlcenter;

import android.graphics.Canvas;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
class LauncherModule extends Module {
    static final float LABEL_DY = 0.6f;
    static final float LABEL_PITCH = 1.5f;
    final String glyph;
    private final Fn.ModuleAction hold;
    private final Fn.ModuleAction tap;

    LauncherModule(Modules.Info info, String str) {
        this(info, str, null, null);
    }

    LauncherModule(Modules.Info info, String str, Fn.ModuleAction moduleAction, Fn.ModuleAction moduleAction2) {
        super(info);
        this.glyph = str;
        this.tap = moduleAction;
        this.hold = moduleAction2;
    }

    @Override // dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        int alpha = Style.alpha(-1, f);
        if (this.w >= 2 && this.h == 1) {
            float centerY = this.bounds.centerY();
            Glyphs.drawControl(canvas, this.glyph, (this.bounds.height() / 2.0f) + this.bounds.left, centerY, pt, alpha);
            drawLabel(canvas, cCView, this, title(), this.bounds.left + (62.4f * pt), centerY, alpha);
            return;
        }
        if (this.w >= 2 && this.h >= 2) {
            float u = cCView.u() / 2.0f;
            Glyphs.drawControl(canvas, this.glyph, this.bounds.left + u, this.bounds.top + u, pt, alpha);
            ToggleModule.drawTileText(canvas, cCView, this, title(), null, this.bounds.left + (18.2f * pt), f, -1, 0);
            return;
        }
        Glyphs.drawControl(canvas, this.glyph, this.bounds.centerX(), this.bounds.centerY(), pt, alpha);
    }

    static void drawLabel(Canvas canvas, CCView cCView, Module module, String str, float f, float f2, int i) {
        float pt = cCView.pt();
        cCView.drawTextWrap(canvas, str, f, f2 + (pt * LABEL_DY), 13.69f, 13.69f, 600, i, (module.bounds.right - f) - (13.7f * pt), LABEL_PITCH);
    }

    @Override // dev.flexy.controlcenter.Module
    void onTap(CCView cCView, String str) {
        try {
            if (this.tap != null) {
                this.tap.run(cCView, this, str);
            } else {
                FeatureLaunchers.onTap(cCView, this, str);
            }
        } catch (Throwable th) {
            Features.failed("launcher tap", th);
        }
    }

    @Override // dev.flexy.controlcenter.Module
    boolean longPressable(String str) {
        try {
            if (this.hold == null) {
                if (!FeatureLaunchers.hasLongPress(this)) {
                    return false;
                }
            }
            return true;
        } catch (Throwable th) {
            Features.failed("launcher hasLongPress", th);
            return false;
        }
    }

    @Override // dev.flexy.controlcenter.Module
    void onLongPress(CCView cCView, String str) {
        try {
            if (this.hold != null) {
                this.hold.run(cCView, this, str);
            } else {
                FeatureLaunchers.onLongPress(cCView, this, str);
            }
        } catch (Throwable th) {
            Features.failed("launcher hold", th);
        }
    }
}
