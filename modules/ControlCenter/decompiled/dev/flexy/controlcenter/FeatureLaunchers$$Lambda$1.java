package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureLaunchers$$Lambda$1 implements Fn.Factory {
    private static final FeatureLaunchers$$Lambda$1 instance = new FeatureLaunchers$$Lambda$1();

    private FeatureLaunchers$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return FeatureLaunchers.lambda$register$0(info);
    }
}
