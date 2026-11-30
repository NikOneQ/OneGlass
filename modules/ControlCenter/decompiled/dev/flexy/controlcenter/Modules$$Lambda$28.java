package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$28 implements Fn.ModuleAction {
    private static final Modules$$Lambda$28 instance = new Modules$$Lambda$28();

    private Modules$$Lambda$28() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        Modules.lambda$registerBuiltIns$22(cCView, module, str);
    }
}
