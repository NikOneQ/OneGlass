package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$32 implements Fn.ModuleAction {
    private static final Modules$$Lambda$32 instance = new Modules$$Lambda$32();

    private Modules$$Lambda$32() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        FeatureDisplaySound.onLongPress(cCView, module, str);
    }
}
