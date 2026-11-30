package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;
import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$$Lambda$3 implements Fn.Bool {
    private final EditTiles.Mirror arg$1;

    private EditTiles$$Lambda$3(EditTiles.Mirror mirror) {
        this.arg$1 = mirror;
    }

    public static Fn.Bool lambdaFactory$(EditTiles.Mirror mirror) {
        return new EditTiles$$Lambda$3(mirror);
    }

    @Override // dev.flexy.controlcenter.Fn.Bool
    public boolean get() {
        return EditTiles.lambda$longPress$2(this.arg$1);
    }
}
