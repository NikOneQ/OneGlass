package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$31 implements Fn.ModuleAction {
    private static final CtlControls$$Lambda$31 instance = new CtlControls$$Lambda$31();

    private CtlControls$$Lambda$31() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        CtlControls.home();
    }
}
