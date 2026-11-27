package com.monotonnoe.oneglass.engine;

import android.graphics.Bitmap;

final /* synthetic */ class LiquidGlass$$Lambda$4 implements Runnable {
    private final Bitmap arg$1;
    private final float arg$2;
    private final int arg$3;
    private final float arg$4;
    private final int arg$5;
    private final String arg$6;

    private LiquidGlass$$Lambda$4(Bitmap bitmap, float f, int i, float f2, int i2, String str) {
        this.arg$1 = bitmap;
        this.arg$2 = f;
        this.arg$3 = i;
        this.arg$4 = f2;
        this.arg$5 = i2;
        this.arg$6 = str;
    }

    public static Runnable lambdaFactory$(Bitmap bitmap, float f, int i, float f2, int i2, String str) {
        return new LiquidGlass$$Lambda$4(bitmap, f, i, f2, i2, str);
    }

    @Override // java.lang.Runnable
    public void run() {
        LiquidGlass.lam$prepared$6(this.arg$1, this.arg$2, this.arg$3, this.arg$4, this.arg$5, this.arg$6);
    }
}
