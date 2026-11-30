package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$2 implements Fn.ModuleAction {
    private static final CtlControls$$Lambda$2 instance = new CtlControls$$Lambda$2();

    private CtlControls$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        CtlControls.alarms();
    }
}
