package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$4 implements Fn.Factory {
    private static final CtlControls$$Lambda$4 instance = new CtlControls$$Lambda$4();

    private CtlControls$$Lambda$4() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return CtlControls.lambda$kinds$6(info);
    }
}
