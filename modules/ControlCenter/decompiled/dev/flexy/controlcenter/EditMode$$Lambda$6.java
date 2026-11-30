package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Layout;

/* loaded from: classes.dex */
final /* synthetic */ class EditMode$$Lambda$6 implements Runnable {
    private final Layout.Placement arg$1;
    private final int arg$2;
    private final int arg$3;

    private EditMode$$Lambda$6(Layout.Placement placement, int i, int i2) {
        this.arg$1 = placement;
        this.arg$2 = i;
        this.arg$3 = i2;
    }

    public static Runnable lambdaFactory$(Layout.Placement placement, int i, int i2) {
        return new EditMode$$Lambda$6(placement, i, i2);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditMode.lambda$resizeMove$8(this.arg$1, this.arg$2, this.arg$3);
    }
}
