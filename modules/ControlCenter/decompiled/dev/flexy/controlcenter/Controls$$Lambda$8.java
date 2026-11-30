package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Controls;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$8 implements Controls.Patch {
    private final int arg$1;
    private final int arg$2;
    private final boolean arg$3;

    private Controls$$Lambda$8(int i, int i2, boolean z) {
        this.arg$1 = i;
        this.arg$2 = i2;
        this.arg$3 = z;
    }

    public static Controls.Patch lambdaFactory$(int i, int i2, boolean z) {
        return new Controls$$Lambda$8(i, i2, z);
    }

    @Override // dev.flexy.controlcenter.Controls.Patch
    public void apply(Controls.State state) {
        Controls.lambda$simSignalChanged$9(this.arg$1, this.arg$2, this.arg$3, state);
    }
}
