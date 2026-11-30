package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$$Lambda$1 implements Runnable {
    private final EditTiles.Mirror arg$1;
    private final int arg$2;

    private EditTiles$$Lambda$1(EditTiles.Mirror mirror, int i) {
        this.arg$1 = mirror;
        this.arg$2 = i;
    }

    public static Runnable lambdaFactory$(EditTiles.Mirror mirror, int i) {
        return new EditTiles$$Lambda$1(mirror, i);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditTiles.lambda$clickTile$0(this.arg$1, this.arg$2);
    }
}
