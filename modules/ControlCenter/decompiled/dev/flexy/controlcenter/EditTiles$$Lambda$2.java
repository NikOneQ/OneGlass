package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$$Lambda$2 implements Runnable {
    private final Object arg$1;
    private final EditTiles.Mirror arg$2;
    private final String arg$3;
    private final EditTiles.Kind arg$4;

    private EditTiles$$Lambda$2(Object obj, EditTiles.Mirror mirror, String str, EditTiles.Kind kind) {
        this.arg$1 = obj;
        this.arg$2 = mirror;
        this.arg$3 = str;
        this.arg$4 = kind;
    }

    public static Runnable lambdaFactory$(Object obj, EditTiles.Mirror mirror, String str, EditTiles.Kind kind) {
        return new EditTiles$$Lambda$2(obj, mirror, str, kind);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditTiles.lambda$clickTile$1(this.arg$1, this.arg$2, this.arg$3, this.arg$4);
    }
}
