package com.monotonnoe.oneglass.engine;

import android.graphics.Bitmap;
import com.monotonnoe.oneglass.engine.LiquidGlass;

final /* synthetic */ class LiquidGlass$$Lambda$7 implements Runnable {
    private final int arg$1;
    private final Bitmap arg$2;
    private final String arg$3;
    private final LiquidGlass.Prepared arg$4;

    private LiquidGlass$$Lambda$7(int i, Bitmap bitmap, String str, LiquidGlass.Prepared prepared) {
        this.arg$1 = i;
        this.arg$2 = bitmap;
        this.arg$3 = str;
        this.arg$4 = prepared;
    }

    public static Runnable lambdaFactory$(int i, Bitmap bitmap, String str, LiquidGlass.Prepared prepared) {
        return new LiquidGlass$$Lambda$7(i, bitmap, str, prepared);
    }

    @Override // java.lang.Runnable
    public void run() {
        LiquidGlass.lam$prepared$5(this.arg$1, this.arg$2, this.arg$3, this.arg$4);
    }
}
