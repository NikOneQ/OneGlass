package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$35 implements Fn.ModuleAction {
    private static final Modules$$Lambda$35 instance = new Modules$$Lambda$35();

    private Modules$$Lambda$35() {
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        FeatureDisplaySound.onLongPress(cCView, module, str);
    }
}
