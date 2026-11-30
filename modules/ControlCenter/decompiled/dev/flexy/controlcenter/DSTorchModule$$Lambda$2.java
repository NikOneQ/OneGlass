package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class DSTorchModule$$Lambda$2 implements Fn.ModuleAction {
    private static final DSTorchModule$$Lambda$2 instance = new DSTorchModule$$Lambda$2();

    private DSTorchModule$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        DSState.toggleTorch();
    }
}
