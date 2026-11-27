package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.engine.IconBlur;

final /* synthetic */ class IconBlur$$Lambda$6 implements Runnable {
    private final IconBlur.Peel arg$1;
    private final int arg$2;
    private final IconBlur.Tinted arg$3;

    private IconBlur$$Lambda$6(IconBlur.Peel peel, int i, IconBlur.Tinted tinted) {
        this.arg$1 = peel;
        this.arg$2 = i;
        this.arg$3 = tinted;
    }

    public static Runnable lambdaFactory$(IconBlur.Peel peel, int i, IconBlur.Tinted tinted) {
        return new IconBlur$$Lambda$6(peel, i, tinted);
    }

    @Override // java.lang.Runnable
    public void run() {
        IconBlur.lam$glyphFor$4(this.arg$1, this.arg$2, this.arg$3);
    }
}
