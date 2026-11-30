package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$16 implements Fn.ModuleAction {
    private static final CtlControls$$Lambda$16 instance = new CtlControls$$Lambda$16();

    private CtlControls$$Lambda$16() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        CtlControls.ambient(CtlControls.Q_WELLBEING);
    }
}
