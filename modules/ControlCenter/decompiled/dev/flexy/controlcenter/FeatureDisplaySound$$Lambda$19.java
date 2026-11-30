package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$19 implements Fn.ModuleAction {
    private static final FeatureDisplaySound$$Lambda$19 instance = new FeatureDisplaySound$$Lambda$19();

    private FeatureDisplaySound$$Lambda$19() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        FeatureDisplaySound.onLongPress(cCView, module, str);
    }
}
