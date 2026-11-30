package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;
import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$23 implements Fn.ModuleAction {
    private final EditTiles.Mirror arg$1;

    private CtlControls$$Lambda$23(EditTiles.Mirror mirror) {
        this.arg$1 = mirror;
    }

    public static Fn.ModuleAction lambdaFactory$(EditTiles.Mirror mirror) {
        return new CtlControls$$Lambda$23(mirror);
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        EditTiles.openSettings(this.arg$1);
    }
}
