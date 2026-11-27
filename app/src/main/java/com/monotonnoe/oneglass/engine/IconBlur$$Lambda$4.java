package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.engine.IconBlur;

final /* synthetic */ class IconBlur$$Lambda$4 implements Runnable {
    private final IconBlur.Peel arg$1;

    private IconBlur$$Lambda$4(IconBlur.Peel peel) {
        this.arg$1 = peel;
    }

    public static Runnable lambdaFactory$(IconBlur.Peel peel) {
        return new IconBlur$$Lambda$4(peel);
    }

    @Override // java.lang.Runnable
    public void run() {
        IconBlur.lam$iosGlyph$7(this.arg$1);
    }
}
