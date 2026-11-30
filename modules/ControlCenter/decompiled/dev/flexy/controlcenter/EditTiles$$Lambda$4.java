package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;
import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$$Lambda$4 implements Fn.Str {
    private final EditTiles.Mirror arg$1;

    private EditTiles$$Lambda$4(EditTiles.Mirror mirror) {
        this.arg$1 = mirror;
    }

    public static Fn.Str lambdaFactory$(EditTiles.Mirror mirror) {
        return new EditTiles$$Lambda$4(mirror);
    }

    @Override // dev.flexy.controlcenter.Fn.Str
    public String get() {
        return this.arg$1.stateText();
    }
}
