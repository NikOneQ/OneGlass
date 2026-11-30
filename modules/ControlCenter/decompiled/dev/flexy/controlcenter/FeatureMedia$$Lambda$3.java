package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureMedia$$Lambda$3 implements Fn.Factory {
    private static final FeatureMedia$$Lambda$3 instance = new FeatureMedia$$Lambda$3();

    private FeatureMedia$$Lambda$3() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return FeatureMedia.lambda$register$2(info);
    }
}
