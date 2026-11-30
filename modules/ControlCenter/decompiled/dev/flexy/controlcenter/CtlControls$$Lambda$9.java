package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$9 implements Fn.ModuleAction {
    private static final CtlControls$$Lambda$9 instance = new CtlControls$$Lambda$9();

    private CtlControls$$Lambda$9() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        CtlControls.quickNote();
    }
}
