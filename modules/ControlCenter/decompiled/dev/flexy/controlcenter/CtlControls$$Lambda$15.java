package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$15 implements Fn.ModuleAction {
    private static final CtlControls$$Lambda$15 instance = new CtlControls$$Lambda$15();

    private CtlControls$$Lambda$15() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        CtlControls.ambient(CtlControls.Q_PRODUCTIVITY);
    }
}
