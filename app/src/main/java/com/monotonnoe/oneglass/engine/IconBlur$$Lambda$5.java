package com.monotonnoe.oneglass.engine;

import android.graphics.Bitmap;
import com.monotonnoe.oneglass.engine.IconBlur;

final /* synthetic */ class IconBlur$$Lambda$5 implements Runnable {
    private final IconBlur.Peel arg$1;
    private final Bitmap arg$2;

    private IconBlur$$Lambda$5(IconBlur.Peel peel, Bitmap bitmap) {
        this.arg$1 = peel;
        this.arg$2 = bitmap;
    }

    public static Runnable lambdaFactory$(IconBlur.Peel peel, Bitmap bitmap) {
        return new IconBlur$$Lambda$5(peel, bitmap);
    }

    @Override // java.lang.Runnable
    public void run() {
        IconBlur.lam$iosGlyph$6(this.arg$1, this.arg$2);
    }
}
