package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.engine.IconBlur;

final /* synthetic */ class IconBlur$$Lambda$3 implements Runnable {
    private final IconBlur.Peel arg$1;
    private final int arg$2;

    private IconBlur$$Lambda$3(IconBlur.Peel peel, int i) {
        this.arg$1 = peel;
        this.arg$2 = i;
    }

    public static Runnable lambdaFactory$(IconBlur.Peel peel, int i) {
        return new IconBlur$$Lambda$3(peel, i);
    }

    @Override // java.lang.Runnable
    public void run() {
        IconBlur.lam$glyphFor$5(this.arg$1, this.arg$2);
    }
}
