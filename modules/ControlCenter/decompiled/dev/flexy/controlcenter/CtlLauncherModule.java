package dev.flexy.controlcenter;

import android.graphics.Canvas;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
class CtlLauncherModule extends LauncherModule {
    private final String inner;
    private final Fn.Str subtitle;

    CtlLauncherModule(Modules.Info info, String str, Fn.ModuleAction moduleAction, Fn.ModuleAction moduleAction2, String str2, Fn.Str str3) {
        super(info, str, moduleAction, moduleAction2);
        this.inner = str2;
        this.subtitle = str3;
    }

    @Override // dev.flexy.controlcenter.LauncherModule, dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        if (this.w < 2 || this.h < 2 || (this.inner == null && this.subtitle == null)) {
            super.drawContent(canvas, cCView, f);
            return;
        }
        float pt = cCView.pt();
        int alpha = Style.alpha(-1, f);
        float u = cCView.u() / 2.0f;
        Glyphs.drawControl(canvas, this.glyph, this.bounds.left + u, this.bounds.top + u, pt, alpha);
        float f2 = this.bounds.left + (18.2f * pt);
        String str = null;
        if (this.subtitle != null) {
            try {
                str = this.subtitle.get();
            } catch (Throwable th) {
                Features.failed("ctl launcher subtitle", th);
            }
        }
        String title = this.inner != null ? this.inner : title();
        if (str == null || str.isEmpty()) {
            float f3 = (this.bounds.right - f2) - (12.0f * pt);
            float f4 = this.bounds.bottom - (23.8f * pt);
            float f5 = this.bounds.bottom - (44.3f * pt);
            float f6 = 13.69f * pt;
            if (title == null || cCView.text(13.69f, 600, alpha).measureText(title) <= f3) {
                cCView.drawText(canvas, title, f2, f4, 13.69f, 600, alpha, f3, true);
                return;
            } else {
                cCView.drawTextWrap(canvas, title, f2, ((f5 + f4) / 2.0f) - (f6 * 0.36f), 13.69f, 13.69f, 600, alpha, f3, 1.4974434f);
                return;
            }
        }
        ToggleModule.drawTileText(canvas, cCView, this, title, str, f2, f, -1, 2013265919);
    }
}
