package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;
import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$22 implements Fn.ModuleAction {
    private final EditTiles.Mirror arg$1;
    private final String arg$2;

    private CtlControls$$Lambda$22(EditTiles.Mirror mirror, String str) {
        this.arg$1 = mirror;
        this.arg$2 = str;
    }

    public static Fn.ModuleAction lambdaFactory$(EditTiles.Mirror mirror, String str) {
        return new CtlControls$$Lambda$22(mirror, str);
    }

    @Override // dev.flexy.controlcenter.Fn.ModuleAction
    public void run(CCView cCView, Module module, String str) {
        CtlControls.lambda$screenRecording$32(this.arg$1, this.arg$2, cCView, module, str);
    }
}
