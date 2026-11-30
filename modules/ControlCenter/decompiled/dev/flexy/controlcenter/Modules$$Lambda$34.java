package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$34 implements Fn.ModuleAction {
    private static final Modules$$Lambda$34 instance = new Modules$$Lambda$34();

    private Modules$$Lambda$34() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        Modules.lambda$registerBuiltIns$6(cCView, module, str);
    }
}
