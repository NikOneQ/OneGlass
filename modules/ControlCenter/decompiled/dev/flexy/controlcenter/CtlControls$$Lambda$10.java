package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$10 implements Fn.Factory {
    private static final CtlControls$$Lambda$10 instance = new CtlControls$$Lambda$10();

    private CtlControls$$Lambda$10() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return CtlControls.lambda$kinds$16(info);
    }
}
