package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$Mirror$$Lambda$1 implements Runnable {
    private final EditTiles.Mirror arg$1;

    private EditTiles$Mirror$$Lambda$1(EditTiles.Mirror mirror) {
        this.arg$1 = mirror;
    }

    public static Runnable lambdaFactory$(EditTiles.Mirror mirror) {
        return new EditTiles$Mirror$$Lambda$1(mirror);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditTiles.Mirror.lambda$new$0(this.arg$1);
    }
}
