package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$1 implements Fn.ModuleAction {
    private static final CtlControls$$Lambda$1 instance = new CtlControls$$Lambda$1();

    private CtlControls$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        CtlControls.translate();
    }
}
