package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureConnectivity$$Lambda$2 implements Fn.Factory {
    private static final FeatureConnectivity$$Lambda$2 instance = new FeatureConnectivity$$Lambda$2();

    private FeatureConnectivity$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return FeatureConnectivity.lambda$register$1(info);
    }
}
