package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Controls;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$6 implements Controls.Patch {
    private final int arg$1;
    private final boolean arg$2;

    private Controls$$Lambda$6(int i, boolean z) {
        this.arg$1 = i;
        this.arg$2 = z;
    }

    public static Controls.Patch lambdaFactory$(int i, boolean z) {
        return new Controls$$Lambda$6(i, z);
    }

    @Override // dev.flexy.controlcenter.Controls.Patch
    public void apply(Controls.State state) {
        Controls.lambda$signalChanged$7(this.arg$1, this.arg$2, state);
    }
}
