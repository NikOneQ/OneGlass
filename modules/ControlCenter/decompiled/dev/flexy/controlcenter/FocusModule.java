package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import dev.flexy.controlcenter.FocusModes;
import dev.flexy.controlcenter.Glass;
import dev.flexy.controlcenter.Module;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
class FocusModule extends Module {
    private static final float BED_H = 17.3f;
    private static final float BED_W = 26.2f;
    static final int CHEVRON_COLOR = -1845493761;
    static final float CHEVRON_GAP = 6.7f;
    static final float CHEVRON_W = 7.0f;
    static final float DISC_INK = 19.65f;
    private static final float DISC_R = 20.04f;
    private static final float INK_H = 0.48f;
    private static final float INK_W = 0.63f;
    static final float LABEL_PITCH = 16.7f;
    static final float LABEL_PT = 13.69f;
    static final float LABEL_X = 63.0f;
    static final float RIGHT_MIN = 10.0f;
    private final FocusModes.Mode[] cluster;
    private static final float[] DISC_X = {25.2f, 46.7f, 37.2f};
    private static final float[] DISC_DY = {-7.55f, -5.75f, 11.35f};
    private static final float[] DISC_D = {21.0f, 16.0f, 12.7f};
    private static final String[] DEF_GLYPH = {"moon", "bed", "focus.work"};
    private static final int[] DEF_COLOR = {-10792971, -10792971, -16727088};
    private static final Paint MASK_PAINT = new Paint(3);
    private static final RectF MASK_RECT = new RectF();

    FocusModule(Modules.Info info) {
        super(info);
        this.cluster = new FocusModes.Mode[3];
    }

    static boolean focusActive() {
        try {
            return FeatureFocus.isActive();
        } catch (Throwable th) {
            Features.failed("focus isActive", th);
            return Controls.now.focus;
        }
    }

    static String pillTitle() {
        try {
            String pillTitle = FeatureFocus.pillTitle();
            if (pillTitle != null) {
                return pillTitle;
            }
        } catch (Throwable th) {
            Features.failed("focus pillTitle", th);
        }
        return Text.FOCUS;
    }

    static String pillGlyph() {
        String pillGlyph;
        try {
            pillGlyph = FeatureFocus.pillGlyph();
        } catch (Throwable th) {
            Features.failed("focus pillGlyph", th);
        }
        return pillGlyph != null ? pillGlyph : "moon";
    }

    static Bitmap pillMask() {
        try {
            Bitmap pillMask = FeatureFocus.pillMask();
            if (pillMask != null && !pillMask.isRecycled() && pillMask.getWidth() > 0) {
                if (pillMask.getHeight() > 0) {
                    return pillMask;
                }
            }
            return null;
        } catch (Throwable th) {
            Features.failed("focus pillMask", th);
            return null;
        }
    }

    static int accent() {
        try {
            return FeatureFocus.accent();
        } catch (Throwable th) {
            Features.failed("focus accent", th);
            return -10792971;
        }
    }

    static boolean onlyDnd() {
        try {
            return FeatureFocus.onlyDnd();
        } catch (Throwable th) {
            Features.failed("focus onlyDnd", th);
            return false;
        }
    }

    static String pillSubtitle() {
        try {
            return FeatureFocus.pillSubtitle();
        } catch (Throwable th) {
            Features.failed("focus pillSubtitle", th);
            return null;
        }
    }

    @Override // dev.flexy.controlcenter.Module
    boolean active() {
        return focusActive();
    }

    @Override // dev.flexy.controlcenter.Module
    Glass.Look look(CCView cCView) {
        return this.w >= 2 ? CCView.LOOK_MODULE : super.look(cCView);
    }

    @Override // dev.flexy.controlcenter.Module
    void layout(CCView cCView) {
        float pt = cCView.pt();
        if (this.w >= 2 && this.h == 1) {
            circlePart("disc", this.bounds.left + (this.bounds.height() / 2.0f), this.bounds.centerY(), pt * 46.0f);
        } else if (this.w >= 2 && this.h >= 2) {
            float u = cCView.u() / 2.0f;
            circlePart("disc", this.bounds.left + u, u + this.bounds.top, pt * 52.0f);
        } else {
            this.parts.clear();
        }
    }

    @Override // dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float f2 = this.stateT;
        String pillGlyph = pillGlyph();
        Bitmap pillMask = pillMask();
        int mix = Style.mix(-1, Style.onWhite(accent()), f2);
        String pillTitle = pillTitle();
        String pillSubtitle = pillSubtitle();
        if (this.w >= 2 && this.h == 1) {
            Module.Part part = part("disc");
            float scale = part != null ? part.scale() : 1.0f;
            float height = this.bounds.left + (this.bounds.height() / 2.0f);
            float centerY = this.bounds.centerY();
            if (f2 < 1.0f) {
                float f3 = f * (1.0f - f2);
                float editProgress = onlyDnd() ? 1.0f : cCView.editProgress();
                if (editProgress < 1.0f) {
                    drawCluster(canvas, cCView, this.bounds.left, this.bounds.top, scale, f3 * (1.0f - editProgress));
                }
                if (editProgress > 0.0f) {
                    cCView.fillCircle(canvas, height, centerY, DISC_R * pt * scale, Style.alpha(922746879, f3 * editProgress));
                    discGlyph(canvas, "moon", height, centerY, pt * scale, Style.alpha(-1, f3 * editProgress));
                }
            }
            if (f2 > 0.0f) {
                cCView.fillCircle(canvas, height, centerY, DISC_R * pt * scale, Style.alpha(-117440513, f * f2));
                if (pillMask != null) {
                    discMask(canvas, pillMask, height, centerY, pt * scale, Style.alpha(mix, f * f2));
                } else {
                    discGlyph(canvas, pillGlyph, height, centerY, pt * scale, Style.alpha(mix, f * f2));
                }
            }
            float f4 = this.bounds.left + (LABEL_X * pt);
            float f5 = (this.bounds.right - f4) - (23.7f * pt);
            int alpha = Style.alpha(-1, f);
            int alpha2 = Style.alpha(-1711276033, f);
            int alpha3 = Style.alpha(CHEVRON_COLOR, f);
            if (pillSubtitle == null) {
                cCView.drawTextWrap(canvas, pillTitle, f4, centerY, LABEL_PT, 12.0f, 600, alpha, f5, 1.2198687f);
                Glyphs.chevronUpDown(canvas, cCView.fitMaxWidth + f4 + (10.2f * pt), centerY, pt, alpha3);
                return;
            }
            float f6 = LABEL_PT;
            float measureText = cCView.text(LABEL_PT, 600, alpha).measureText(pillTitle);
            while (measureText > f5 && f6 > 12.0f) {
                f6 = Math.max(12.0f, f6 - 0.5f);
                measureText = cCView.text(f6, 600, alpha).measureText(pillTitle);
            }
            float f7 = centerY - (3.0f * pt);
            Glyphs.chevronUpDown(canvas, cCView.drawText(canvas, pillTitle, f4, f7, f6, 600, alpha, f5, true) + f4 + (10.2f * pt), f7 - ((0.36f * f6) * pt), pt, alpha3);
            cCView.drawText(canvas, pillSubtitle, f4, centerY + (12.5f * pt), 12.0f, 400, alpha2, (this.bounds.right - f4) - (12.0f * pt), true);
            return;
        }
        if (this.w >= 2 && this.h >= 2) {
            float u = cCView.u() / 2.0f;
            float f8 = this.bounds.left + u;
            float f9 = this.bounds.top + u;
            Module.Part part2 = part("disc");
            float scale2 = part2 != null ? part2.scale() : 1.0f;
            cCView.fillCircle(canvas, f8, f9, DISC_R * pt * scale2, Style.alpha(Style.mix(922746879, -117440513, f2), f));
            if (pillMask != null) {
                discMask(canvas, pillMask, f8, f9, pt * scale2, Style.alpha(mix, f));
            } else {
                discGlyph(canvas, pillGlyph, f8, f9, pt * scale2, Style.alpha(mix, f));
            }
            ToggleModule.drawTileText(canvas, cCView, this, pillTitle, pillSubtitle, this.bounds.left + (18.2f * pt), f, -1, 2013265919);
            return;
        }
        if (pillMask != null) {
            float controlScale = Glyphs.controlScale(pillMask.getWidth(), pillMask.getHeight()) * pt;
            drawMask(canvas, pillMask, this.bounds.centerX(), this.bounds.centerY(), pillMask.getWidth() * controlScale, pillMask.getHeight() * controlScale, Style.alpha(mix, f));
        } else {
            Glyphs.drawControl(canvas, pillGlyph, this.bounds.centerX(), this.bounds.centerY(), pt, Style.alpha(mix, f));
        }
    }

    private void drawCluster(Canvas canvas, CCView cCView, float f, float f2, float f3, float f4) {
        int i;
        float pt = cCView.pt();
        float f5 = f + (35.0f * pt);
        float height = f2 + (this.bounds.height() / 2.0f);
        try {
            i = FeatureFocus.cluster(this.cluster);
        } catch (Throwable th) {
            Features.failed("focus cluster", th);
            i = 0;
        }
        int length = i > 0 ? i : DEF_GLYPH.length;
        for (int i2 = 0; i2 < length; i2++) {
            float f6 = f5 + ((DISC_X[i2] - 35.0f) * pt * f3);
            float f7 = height + (DISC_DY[i2] * pt * f3);
            float f8 = DISC_D[i2] * pt * f3;
            cCView.fillCircle(canvas, f6, f7, f8 / 2.0f, Style.alpha(-1, f4));
            FocusModes.Mode mode = i > 0 ? this.cluster[i2] : null;
            int alpha = Style.alpha(mode != null ? mode.color : DEF_COLOR[i2], f4);
            if (mode != null && mode.mask != null) {
                drawMask(canvas, mode.mask, f6, f7, f8 * INK_W, f8 * INK_H, alpha);
            } else {
                Glyphs.drawInkFit(canvas, mode != null ? mode.glyph : DEF_GLYPH[i2], f6, f7, f8 * INK_W, f8 * INK_H, alpha);
            }
        }
    }

    static void drawMask(Canvas canvas, Bitmap bitmap, float f, float f2, float f3, float f4, int i) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width > 0 && height > 0) {
            float min = Math.min(f3 / width, f4 / height);
            MASK_RECT.set(f - ((width * min) / 2.0f), f2 - ((height * min) / 2.0f), ((width * min) / 2.0f) + f, ((height * min) / 2.0f) + f2);
            MASK_PAINT.setColor(i);
            canvas.drawBitmap(bitmap, (Rect) null, MASK_RECT, MASK_PAINT);
        }
    }

    private static void discGlyph(Canvas canvas, String str, float f, float f2, float f3, int i) {
        float f4 = DISC_INK;
        boolean equals = "bed".equals(str);
        float f5 = (equals ? BED_W : 19.65f) * f3;
        if (equals) {
            f4 = BED_H;
        }
        Glyphs.drawInkFit(canvas, str, f, f2, f5, f4 * f3, i);
    }

    private static void discMask(Canvas canvas, Bitmap bitmap, float f, float f2, float f3, int i) {
        drawMask(canvas, bitmap, f, f2, DISC_INK * f3, DISC_INK * f3, i);
    }

    @Override // dev.flexy.controlcenter.Module
    void onTap(CCView cCView, String str) {
        try {
            FeatureFocus.onTap(cCView, this, str);
        } catch (Throwable th) {
            Features.failed("focus tap", th);
        }
        cCView.invalidate();
    }

    @Override // dev.flexy.controlcenter.Module
    void onLongPress(CCView cCView, String str) {
        try {
            FeatureFocus.onLongPress(cCView, this, str);
        } catch (Throwable th) {
            Features.failed("focus hold", th);
        }
    }
}
