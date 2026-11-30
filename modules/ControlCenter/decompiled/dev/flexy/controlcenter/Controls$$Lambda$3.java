package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Controls;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$3 implements Controls.Patch {
    private final boolean arg$1;

    private Controls$$Lambda$3(boolean z) {
        this.arg$1 = z;
    }

    public static Controls.Patch lambdaFactory$(boolean z) {
        return new Controls$$Lambda$3(z);
    }

    @Override // dev.flexy.controlcenter.Controls.Patch
    public void apply(Controls.State state) {
        state.hotspot = this.arg$1;
    }
}
