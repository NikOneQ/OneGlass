package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Controls;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$4 implements Controls.Patch {
    private final int arg$1;

    private Controls$$Lambda$4(int i) {
        this.arg$1 = i;
    }

    public static Controls.Patch lambdaFactory$(int i) {
        return new Controls$$Lambda$4(i);
    }

    @Override // dev.flexy.controlcenter.Controls.Patch
    public void apply(Controls.State state) {
        Controls.lambda$receive$3(this.arg$1, state);
    }
}
