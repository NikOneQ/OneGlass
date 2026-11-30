package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$3 implements Fn.Factory {
    private static final FeatureDisplaySound$$Lambda$3 instance = new FeatureDisplaySound$$Lambda$3();

    private FeatureDisplaySound$$Lambda$3() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return FeatureDisplaySound.lambda$register$5(info);
    }
}
