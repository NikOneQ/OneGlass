package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Controls;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$5 implements Controls.Patch {
    private final float arg$1;

    private Controls$$Lambda$5(float f) {
        this.arg$1 = f;
    }

    public static Controls.Patch lambdaFactory$(float f) {
        return new Controls$$Lambda$5(f);
    }

    @Override // dev.flexy.controlcenter.Controls.Patch
    public void apply(Controls.State state) {
        state.volume = this.arg$1;
    }
}
