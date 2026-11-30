package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$Callback$$Lambda$1 implements Runnable {
    private final EditTiles.Callback arg$1;
    private final EditTiles.Snapshot arg$2;

    private EditTiles$Callback$$Lambda$1(EditTiles.Callback callback, EditTiles.Snapshot snapshot) {
        this.arg$1 = callback;
        this.arg$2 = snapshot;
    }

    public static Runnable lambdaFactory$(EditTiles.Callback callback, EditTiles.Snapshot snapshot) {
        return new EditTiles$Callback$$Lambda$1(callback, snapshot);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditTiles.Callback.lambda$invoke$0(this.arg$1, this.arg$2);
    }
}
