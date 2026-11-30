package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class DSTorchModule$$Lambda$3 implements Fn.ModuleAction {
    private static final DSTorchModule$$Lambda$3 instance = new DSTorchModule$$Lambda$3();

    private DSTorchModule$$Lambda$3() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        FeatureDisplaySound.onLongPress(cCView, module, str);
    }
}
