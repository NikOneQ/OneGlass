package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$29 implements Fn.ModuleAction {
    private static final Modules$$Lambda$29 instance = new Modules$$Lambda$29();

    private Modules$$Lambda$29() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        FeatureDisplaySound.onLongPress(cCView, module, str);
    }
}
