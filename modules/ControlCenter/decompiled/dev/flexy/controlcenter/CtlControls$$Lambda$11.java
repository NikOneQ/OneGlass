package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$11 implements Fn.Factory {
    private static final CtlControls$$Lambda$11 instance = new CtlControls$$Lambda$11();

    private CtlControls$$Lambda$11() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return CtlControls.lambda$kinds$18(info);
    }
}
