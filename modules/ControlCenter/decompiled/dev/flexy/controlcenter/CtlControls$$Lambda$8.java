package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$8 implements Fn.Factory {
    private static final CtlControls$$Lambda$8 instance = new CtlControls$$Lambda$8();

    private CtlControls$$Lambda$8() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return CtlControls.screenRecording(info);
    }
}
