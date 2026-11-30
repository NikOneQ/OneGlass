package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$5 implements Fn.ModuleAction {
    private static final CtlControls$$Lambda$5 instance = new CtlControls$$Lambda$5();

    private CtlControls$$Lambda$5() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        CtlControls.magnifier();
    }
}
