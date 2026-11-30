package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$1 implements Fn.Factory {
    private static final FeatureDisplaySound$$Lambda$1 instance = new FeatureDisplaySound$$Lambda$1();

    private FeatureDisplaySound$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return FeatureDisplaySound.lambda$register$0(info);
    }
}
