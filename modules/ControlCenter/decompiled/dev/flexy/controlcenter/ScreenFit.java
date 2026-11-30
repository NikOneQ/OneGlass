package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final class ScreenFit {
    static final float ADD_BELOW_GRID = 49.0f;
    static final float CUTOUT_CLEAR = 6.0f;
    static final float FRAME_W = 393.0f;
    static final float GRID_H = 652.37f;
    static final float GRID_W = 318.69f;
    static final float PHONE_NEED_ABOVE_NAV = 805.0f;
    static final float PHONE_NEED_H = 845.0f;
    static final float SQUARE = 0.72f;
    static final float SQUARE_SW_DP = 520.0f;
    static final float TABLET_GRID_FRAC = 0.42f;
    static final float TABLET_MAX_DP_PER_PT = 1.25f;
    static final float TABLET_NEED_H = 806.0f;
    static final float TABLET_RIGHT = 14.9f;
    static final float TABLET_SW_DP = 600.0f;
    static final float T_PAGES_DX = 27.0f;
    static final float T_ROW1 = 112.2f;
    static final float T_STATUS_Y = 81.5f;
    static final float WIDE_MIN_PT = 50.0f;
    float columnX;
    float frameX;
    float frameY;
    boolean landscape;
    boolean tablet;
    boolean wide;
    float pt = 2.748f;
    float frameW = 1080.0f;
    float frameH = 2340.0f;

    ScreenFit() {
    }

    static boolean isTablet(int i, int i2, float f) {
        if (i <= 0 || i2 <= 0 || f <= 0.0f) {
            return false;
        }
        float min = Math.min(i, i2);
        float f2 = min / f;
        if (f2 < TABLET_SW_DP) {
            return min / ((float) Math.max(i, i2)) >= SQUARE && f2 >= SQUARE_SW_DP;
        }
        return true;
    }

    void fit(int i, int i2, float f, int i3, int i4, int i5, int i6, int i7) {
        if (i > 0 && i2 > 0) {
            this.tablet = isTablet(i, i2, f);
            this.wide = false;
            int min = Math.min(i, i2);
            if (!this.tablet) {
                this.frameY = 0.0f;
                this.frameH = i2;
                if (i > i2) {
                    this.landscape = true;
                    this.pt = min / FRAME_W;
                    this.frameX = 0.0f;
                    this.frameW = i;
                    return;
                }
                this.landscape = false;
                float f2 = i / FRAME_W;
                float min2 = Math.min(i2 / PHONE_NEED_H, (i2 - Math.max(0, i3)) / PHONE_NEED_ABOVE_NAV);
                if (min2 <= 0.0f || min2 >= f2) {
                    min2 = f2;
                }
                this.pt = min2;
                float f3 = FRAME_W * min2;
                if (i - f3 < 0.5f) {
                    this.frameX = 0.0f;
                    this.frameW = i;
                    return;
                }
                this.frameW = f3;
                this.frameX = (i - f3) / 2.0f;
                if ((i - f3) / min2 >= WIDE_MIN_PT) {
                    this.wide = true;
                    this.columnX = (i - Math.max(0, i4)) - (min2 * 18.769989f);
                    return;
                }
                return;
            }
            this.landscape = false;
            float f4 = (min * TABLET_GRID_FRAC) / GRID_W;
            if (f > 0.0f) {
                f4 = Math.min(f4, TABLET_MAX_DP_PER_PT * f);
            }
            float f5 = 0.0f;
            tabletFrame(i, i2, i3, i4, f4, 0.0f);
            float f6 = 22.340002f * this.pt;
            if (i7 > 0 && (under(i5, i6, 51.16f) || under(i5, i6, 341.84f))) {
                f5 = Math.max(0.0f, (i7 + (CUTOUT_CLEAR * this.pt)) - f6);
            }
            if (f5 > 0.0f) {
                tabletFrame(i, i2, i3, i4, f4, f5);
            }
            this.frameY = f5;
            this.frameH = i2 - f5;
        }
    }

    private boolean under(int i, int i2, float f) {
        float f2 = 20.15f * this.pt;
        float f3 = this.frameX + (this.pt * f);
        return ((float) i2) > f3 - f2 && ((float) i) < f2 + f3;
    }

    private void tabletFrame(int i, int i2, int i3, int i4, float f, float f2) {
        float min = Math.min(f, ((i2 - f2) - Math.max(0, i3)) / TABLET_NEED_H);
        if (min < f * 0.5f) {
            min = f * 0.5f;
        }
        this.pt = min;
        this.frameW = FRAME_W * min;
        this.frameX = Math.max(0.0f, ((i - Math.max(0, i4)) - (min * TABLET_RIGHT)) - this.frameW);
    }
}
