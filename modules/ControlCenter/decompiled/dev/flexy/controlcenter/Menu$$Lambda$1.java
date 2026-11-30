package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class Menu$$Lambda$1 implements Fn.Bool {
    private final boolean arg$1;

    private Menu$$Lambda$1(boolean z) {
        this.arg$1 = z;
    }

    public static Fn.Bool lambdaFactory$(boolean z) {
        return new Menu$$Lambda$1(z);
    }

    @Override // dev.flexy.controlcenter.Fn.Bool
    public boolean get() {
        return Menu.lambda$check$0(this.arg$1);
    }
}
