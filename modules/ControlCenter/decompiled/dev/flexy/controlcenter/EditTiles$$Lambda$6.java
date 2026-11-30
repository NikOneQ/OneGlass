package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$$Lambda$6 implements Runnable {
    private final EditTiles.Mirror arg$1;

    private EditTiles$$Lambda$6(EditTiles.Mirror mirror) {
        this.arg$1 = mirror;
    }

    public static Runnable lambdaFactory$(EditTiles.Mirror mirror) {
        return new EditTiles$$Lambda$6(mirror);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditTiles.openSettings(this.arg$1);
    }
}
