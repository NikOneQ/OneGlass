package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;
import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$21 implements Fn.Bool {
    private final EditTiles.Mirror arg$1;

    private CtlControls$$Lambda$21(EditTiles.Mirror mirror) {
        this.arg$1 = mirror;
    }

    public static Fn.Bool lambdaFactory$(EditTiles.Mirror mirror) {
        return new CtlControls$$Lambda$21(mirror);
    }

    @Override // dev.flexy.controlcenter.Fn.Bool
    public boolean get() {
        return CtlControls.lambda$screenRecording$31(this.arg$1);
    }
}
