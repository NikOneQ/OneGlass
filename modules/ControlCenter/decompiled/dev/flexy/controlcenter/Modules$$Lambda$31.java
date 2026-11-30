package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$31 implements Fn.ModuleAction {
    private static final Modules$$Lambda$31 instance = new Modules$$Lambda$31();

    private Modules$$Lambda$31() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        Modules.lambda$registerBuiltIns$11(cCView, module, str);
    }
}
