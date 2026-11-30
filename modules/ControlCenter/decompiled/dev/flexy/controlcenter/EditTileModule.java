package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import dev.flexy.controlcenter.EditTiles;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final class EditTileModule extends Module {
    private static final float[] DEFAULT_INK = {0.25f, 0.25f, 0.75f, 0.75f};
    static final float ICON_INK_PT = 33.0f;
    private static final int INK_SIDE = 96;
    private Drawable icon;
    private int iconTint;
    private int iconVersion;
    final EditTiles.Mirror mirror;

    EditTileModule(Modules.Info info, EditTiles.Mirror mirror) {
        super(info);
        this.iconVersion = -1;
        this.mirror = mirror;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean active() {
        return this.mirror.state == 2 && this.mirror.toggle;
    }

    @Override // dev.flexy.controlcenter.Module
    String title() {
        return this.mirror.title();
    }

    @Override // dev.flexy.controlcenter.Module
    boolean step(float f, long j) {
        EditTiles.refreshSoon(this.mirror);
        return super.step(f, j);
    }

    @Override // dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float f2 = this.mirror.state == 0 ? f * 0.4f : f;
        float f3 = this.stateT;
        int i = this.mirror.kind().accent;
        String glyphOff = this.mirror.glyphOff();
        int mix = Style.mix(-1, Style.onWhite(i, glyphOff), f3);
        if (this.w >= 2) {
            float height = this.bounds.left + (this.bounds.height() / 2.0f);
            float centerY = this.bounds.centerY();
            float f4 = this.bounds.left + (62.4f * pt);
            String title = title();
            String stateText = this.mirror.stateText();
            if (!this.mirror.toggle && (stateText == null || stateText.isEmpty())) {
                drawIcon(canvas, cCView, glyphOff, height, centerY, 1.0f, mix, f2);
                LauncherModule.drawLabel(canvas, cCView, this, title, f4, centerY, Style.alpha(-1, f2));
                return;
            } else {
                cCView.fillCircle(canvas, height, centerY, 20.04f * pt, Style.alpha(Style.mix(922746879, 16777215, f3), f2));
                drawIcon(canvas, cCView, glyphOff, height, centerY, 0.71428573f, mix, f2);
                ToggleModule.drawWideText(canvas, cCView, this, title, stateText, f4, centerY, f2, Style.mix(-1, -16777216, f3), Style.mix(2013265919, -7697778, f3));
                return;
            }
        }
        drawIcon(canvas, cCView, glyphOff, this.bounds.centerX(), this.bounds.centerY(), 1.0f, mix, f2);
    }

    private void drawIcon(Canvas canvas, CCView cCView, String str, float f, float f2, float f3, int i, float f4) {
        float pt = cCView.pt();
        if (str != null) {
            ToggleModule.drawStates(canvas, str, this.mirror.glyphOn(), f, f2, pt * f3, i, f4, Style.clamp01(this.stateT));
            return;
        }
        Drawable icon = icon();
        if (icon == null) {
            cCView.fillCircle(canvas, f, f2, 4.0f * pt * f3, Style.alpha(i, f4));
            return;
        }
        int onWhite = this.stateT >= 0.5f ? Style.onWhite(this.mirror.kind().accent) : -1;
        if (onWhite != this.iconTint) {
            this.iconTint = onWhite;
            icon.setTint(onWhite | (-16777216));
        }
        drawIcon(canvas, icon, ink(this.mirror), f, f2, ICON_INK_PT * pt * f3, f4);
    }

    static void drawIcon(Canvas canvas, Drawable drawable, float[] fArr, float f, float f2, float f3, float f4) {
        float max = Math.max(0.01f, fArr[2] - fArr[0]);
        float max2 = Math.max(0.01f, fArr[3] - fArr[1]);
        float controlScale = (f3 / ICON_INK_PT) * Glyphs.controlScale(max, max2);
        float f5 = f - (((max / 2.0f) + fArr[0]) * controlScale);
        float f6 = f2 - (((max2 / 2.0f) + fArr[1]) * controlScale);
        drawable.setBounds(Math.round(f5), Math.round(f6), Math.round(f5 + controlScale), Math.round(f6 + controlScale));
        drawable.setAlpha(Math.round(255.0f * Style.clamp01(f4)));
        drawable.draw(canvas);
    }

    static float[] ink(EditTiles.Mirror mirror) {
        if (mirror == null) {
            return DEFAULT_INK;
        }
        if (mirror.inkVersion != mirror.iconVersion) {
            mirror.inkVersion = mirror.iconVersion;
            mirror.ink = measure(mirror.iconDrawable);
        }
        return mirror.ink != null ? mirror.ink : DEFAULT_INK;
    }

    /* JADX WARN: Removed duplicated region for block: B:60:0x00aa  */
    /* JADX WARN: Removed duplicated region for block: B:62:? A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static float[] measure(Drawable drawable) {
        Throwable th;
        Bitmap bitmap;
        Throwable th2;
        Bitmap createBitmap;
        Bitmap bitmap2 = null;
        Drawable copy = copy(drawable);
        if (copy == null) {
            return null;
        }
        try {
            createBitmap = Bitmap.createBitmap(INK_SIDE, INK_SIDE, Bitmap.Config.ARGB_8888);
        } catch (Throwable th3) {
            th = th3;
            bitmap = null;
        }
        try {
            copy.setBounds(0, 0, INK_SIDE, INK_SIDE);
            copy.setTint(-1);
            copy.setAlpha(255);
            copy.draw(new Canvas(createBitmap));
            int[] iArr = new int[9216];
            createBitmap.getPixels(iArr, 0, INK_SIDE, 0, 0, INK_SIDE, INK_SIDE);
            int i = -1;
            int i2 = -1;
            int i3 = INK_SIDE;
            int i4 = INK_SIDE;
            for (int i5 = 0; i5 < INK_SIDE; i5++) {
                for (int i6 = 0; i6 < INK_SIDE; i6++) {
                    if ((iArr[(i5 * INK_SIDE) + i6] >>> 24) >= 48) {
                        if (i6 < i4) {
                            i4 = i6;
                        }
                        if (i6 > i2) {
                            i2 = i6;
                        }
                        if (i5 < i3) {
                            i3 = i5;
                        }
                        if (i5 > i) {
                            i = i5;
                        }
                    }
                }
            }
            if (i2 - i4 < 8 && i - i3 < 8) {
                if (createBitmap != null) {
                    createBitmap.recycle();
                }
                return null;
            }
            float f = 1.0f / INK_SIDE;
            float[] fArr = {i4 * f, i3 * f, (i2 + 1) * f, (i + 1) * f};
            if (createBitmap != null) {
                createBitmap.recycle();
            }
            return fArr;
        } catch (Throwable th4) {
            th2 = th4;
            bitmap2 = createBitmap;
            if (bitmap2 != null) {
            }
        }
    }

    private Drawable icon() {
        if (this.iconVersion != this.mirror.iconVersion) {
            this.iconVersion = this.mirror.iconVersion;
            this.icon = copy(this.mirror.iconDrawable);
            this.iconTint = 0;
        }
        return this.icon;
    }

    static Drawable copy(Drawable drawable) {
        if (drawable == null) {
            return null;
        }
        try {
            Drawable.ConstantState constantState = drawable.getConstantState();
            if (constantState != null) {
                return constantState.newDrawable().mutate();
            }
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    @Override // dev.flexy.controlcenter.Module
    void onTap(CCView cCView, String str) {
        EditTiles.click(cCView, this.mirror);
    }

    @Override // dev.flexy.controlcenter.Module
    boolean longPressable(String str) {
        return true;
    }

    @Override // dev.flexy.controlcenter.Module
    void onLongPress(CCView cCView, String str) {
        EditTiles.longPress(cCView, this, this.mirror);
    }
}
