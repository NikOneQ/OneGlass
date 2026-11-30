package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$17 implements Fn.ModuleAction {
    private static final CtlControls$$Lambda$17 instance = new CtlControls$$Lambda$17();

    private CtlControls$$Lambda$17() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        CtlControls.wallet();
    }
}
