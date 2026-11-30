package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$18 implements Fn.ModuleAction {
    private static final FeatureDisplaySound$$Lambda$18 instance = new FeatureDisplaySound$$Lambda$18();

    private FeatureDisplaySound$$Lambda$18() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        DSState.toggleDark();
    }
}
