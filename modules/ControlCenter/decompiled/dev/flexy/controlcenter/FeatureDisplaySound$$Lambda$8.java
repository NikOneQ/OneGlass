package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$8 implements Fn.Bool {
    private final ToggleModule arg$1;

    private FeatureDisplaySound$$Lambda$8(ToggleModule toggleModule) {
        this.arg$1 = toggleModule;
    }

    public static Fn.Bool lambdaFactory$(ToggleModule toggleModule) {
        return new FeatureDisplaySound$$Lambda$8(toggleModule);
    }

    @Override // dev.flexy.controlcenter.Fn.Bool
    public boolean get() {
        return this.arg$1.active();
    }
}
