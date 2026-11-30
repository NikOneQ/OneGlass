package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$$Lambda$5 implements Runnable {
    private final CCView arg$1;
    private final EditTiles.Mirror arg$2;

    private EditTiles$$Lambda$5(CCView cCView, EditTiles.Mirror mirror) {
        this.arg$1 = cCView;
        this.arg$2 = mirror;
    }

    public static Runnable lambdaFactory$(CCView cCView, EditTiles.Mirror mirror) {
        return new EditTiles$$Lambda$5(cCView, mirror);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditTiles.click(this.arg$1, this.arg$2);
    }
}
